package com.wifiadb.xp3;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.Service;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.database.ContentObserver;
import android.net.ConnectivityManager;
import android.net.LinkAddress;
import android.net.LinkProperties;
import android.net.Network;
import android.net.NetworkCapabilities;
import android.net.NetworkRequest;
import android.os.Build;
import android.os.Handler;
import android.os.IBinder;
import android.os.Looper;
import android.provider.Settings;

import java.io.BufferedReader;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.net.Inet4Address;
import java.net.InetAddress;
import java.net.InterfaceAddress;
import java.net.NetworkInterface;
import java.net.SocketException;
import java.nio.charset.StandardCharsets;
import java.util.List;

public final class DebugSession extends Service {
    static final String START = "start", STOP = "stop";
    private static final int PORT = 5555;
    private static final String CHANNEL = "wifi-adb";
    private static final String TETHER_CHANGED = "android.net.conn.TETHER_STATE_CHANGED";
    private static final String AP_CHANGED = "android.net.wifi.WIFI_AP_STATE_CHANGED";
    enum Phase {
        OFF(R.string.off, R.string.turn_on), STARTING(R.string.starting, R.string.cancel),
        ON(R.string.on, R.string.turn_off), STOPPING(R.string.stopping, R.string.turn_off);
        final int label, button;
        Phase(int label, int button) { this.label = label; this.button = button; }
    }
    // Service and activity share a process; these are only accessed on the main thread.
    static Phase phase = Phase.OFF;
    static String detail = "";
    static Runnable observer;
    private final Handler main = new Handler(Looper.getMainLooper());
    private ConnectivityManager connectivity;
    private ConnectivityManager.NetworkCallback wifiWatch;
    private BroadcastReceiver hotspotWatch;
    private ContentObserver adbWatch;
    private RootSession root;
    private String stopReason = "";

    @Override public IBinder onBind(Intent intent) { return null; }

    @Override public int onStartCommand(Intent intent, int flags, int startId) {
        NotificationManager notifications = getSystemService(NotificationManager.class);
        notifications.createNotificationChannel(new NotificationChannel(CHANNEL, getString(R.string.app_name),
                NotificationManager.IMPORTANCE_LOW));
        startForeground(1, notification());
        String action = intent == null ? null : intent.getAction();
        if (root == null) {
            if (START.equals(action)) start();
            else stopSelf();
        } else if (STOP.equals(action)) {
            stop("");
        }
        return START_NOT_STICKY;
    }

    private Notification notification() {
        PendingIntent open = PendingIntent.getActivity(this, 0, new Intent(this, MainActivity.class),
                PendingIntent.FLAG_IMMUTABLE);
        PendingIntent off = PendingIntent.getService(this, 0, new Intent(this, DebugSession.class).setAction(STOP),
                PendingIntent.FLAG_IMMUTABLE);
        return new Notification.Builder(this, CHANNEL).setSmallIcon(R.drawable.status)
                .setContentTitle(getString(R.string.app_name)).setContentText(detail.isEmpty() ? getString(phase.label) : detail)
                .setContentIntent(open).setOngoing(true)
                .addAction(new Notification.Action.Builder(null, getString(R.string.turn_off), off).build()).build();
    }

    private void start() {
        if (!usbDebugging()) {
            finish("Enable USB debugging in Developer options first.");
            return;
        }
        connectivity = getSystemService(ConnectivityManager.class);
        Wifi hotspot = currentHotspot();
        Wifi wifi = hotspot != null ? hotspot : currentWifi();
        if (wifi == null) {
            finish("Connect to Wi-Fi or turn on your Wi-Fi hotspot first.");
            return;
        }
        if (wifi.network == null) watchHotspot(wifi);
        else watchWifi(wifi);
        adbWatch = new ContentObserver(main) {
            @Override public void onChange(boolean selfChange) {
                if (adbWatch == this && !usbDebugging()) stop("USB debugging was turned off.");
            }
        };
        getContentResolver().registerContentObserver(Settings.Global.getUriFor(Settings.Global.ADB_ENABLED), false, adbWatch);
        // Close the gap between selecting a link and registering its callbacks.
        if (!linkIsCurrent(wifi) || !usbDebugging()) {
            finish("Wi-Fi or USB debugging changed. Try again.");
            return;
        }
        root = new RootSession(wifi);
        update(Phase.STARTING, "Allow Magisk access if asked.");
        new Thread(root, "Wi-Fi ADB").start();
    }

    private boolean usbDebugging() {
        return Settings.Global.getInt(getContentResolver(), Settings.Global.ADB_ENABLED, 0) == 1;
    }

    private void watchWifi(Wifi wifi) {
        wifiWatch = new ConnectivityManager.NetworkCallback() {
            @Override public void onLost(Network network) { check(network, null); }
            @Override public void onLinkPropertiesChanged(Network network, LinkProperties props) { check(network, props); }
            private void check(Network network, LinkProperties props) {
                if (wifi.network.equals(network) && !wifi.matches(props)) {
                    main.post(() -> { if (wifiWatch == this) stop("Wi-Fi changed."); });
                }
            }
        };
        connectivity.registerNetworkCallback(new NetworkRequest.Builder()
                .addTransportType(NetworkCapabilities.TRANSPORT_WIFI)
                .addCapability(NetworkCapabilities.NET_CAPABILITY_NOT_VPN).build(), wifiWatch);
    }

    private void watchHotspot(Wifi wifi) {
        // The downstream is not a ConnectivityManager Network. Watch Android's
        // protected SoftAP and tethering broadcasts, not the LTE upstream.
        hotspotWatch = new BroadcastReceiver() {
            @Override public void onReceive(Context context, Intent intent) {
                if (hotspotWatch != this || isInitialStickyBroadcast()) return;
                if (AP_CHANGED.equals(intent.getAction())) {
                    int state = intent.getIntExtra("wifi_state", -1);
                    if (state == 10 || state == 11 || state == 14) { // disabling, disabled, failed
                        stop("Wi-Fi hotspot changed.");
                        return;
                    }
                } else if (TETHER_CHANGED.equals(intent.getAction())) {
                    // Use the event as well as current state to catch a quick off/on.
                    List<String> tethered = intent.getStringArrayListExtra("tetherArray");
                    if (tethered != null && !tethered.contains(wifi.iface)) {
                        stop("Wi-Fi hotspot changed.");
                        return;
                    }
                }
                if (!linkIsCurrent(wifi)) stop("Wi-Fi hotspot changed.");
            }
        };
        IntentFilter filter = new IntentFilter(TETHER_CHANGED);
        filter.addAction(AP_CHANGED);
        registerReceiver(hotspotWatch, filter);
    }

    private Wifi currentHotspot() {
        // Hidden methods on the XP3800's Oreo firmware; do not rely on them on newer Android.
        if (Build.VERSION.SDK_INT != Build.VERSION_CODES.O_MR1) return null;
        for (String iface : HotspotInterfaces.activeWifi(connectivity)) {
            InterfaceAddress address = hotspotAddress(iface);
            if (address != null) return new Wifi(null, iface, address.getAddress(), address.getNetworkPrefixLength());
        }
        return null;
    }

    private static InterfaceAddress hotspotAddress(String iface) {
        try {
            NetworkInterface downstream = NetworkInterface.getByName(iface);
            if (downstream != null) {
                for (InterfaceAddress address : downstream.getInterfaceAddresses()) {
                    if (usableIpv4(address.getAddress(), address.getNetworkPrefixLength())) {
                        return address;
                    }
                }
            }
        } catch (SocketException ignored) { } // An interface can disappear at any time.
        return null;
    }

    private boolean linkIsCurrent(Wifi wifi) {
        if (wifi.network != null) return wifi.matches(connectivity.getLinkProperties(wifi.network));
        if (!HotspotInterfaces.activeWifi(connectivity).contains(wifi.iface)) return false;
        InterfaceAddress address = hotspotAddress(wifi.iface);
        return address != null && wifi.matches(address.getAddress(), address.getNetworkPrefixLength());
    }

    private static boolean usableIpv4(InetAddress address, int prefix) {
        return address instanceof Inet4Address && prefix > 0 && prefix <= 32
                && !address.isLoopbackAddress() && !address.isAnyLocalAddress();
    }

    private Wifi currentWifi() {
        for (Network network : connectivity.getAllNetworks()) {
            NetworkCapabilities caps = connectivity.getNetworkCapabilities(network);
            if (caps == null || !caps.hasTransport(NetworkCapabilities.TRANSPORT_WIFI)
                    || !caps.hasCapability(NetworkCapabilities.NET_CAPABILITY_NOT_VPN)) continue;
            LinkProperties props = connectivity.getLinkProperties(network);
            if (props == null || !HotspotInterfaces.validName(props.getInterfaceName())) continue;
            for (LinkAddress address : props.getLinkAddresses()) {
                if (usableIpv4(address.getAddress(), address.getPrefixLength())) {
                    return new Wifi(network, props.getInterfaceName(), address.getAddress(), address.getPrefixLength());
                }
            }
        }
        return null;
    }

    private void stop(String reason) {
        if (root == null || phase == Phase.STOPPING) return;
        stopReason = reason;
        update(Phase.STOPPING, reason);
        root.close();
    }

    private void finish(String message) {
        clearWatches();
        root = null;
        stopReason = "";
        update(Phase.OFF, message);
        stopForeground(true);
        stopSelf();
    }

    private static void state(Phase next, String message) {
        phase = next;
        detail = message;
        if (observer != null) observer.run();
    }

    private void update(Phase next, String message) {
        state(next, message);
        if (next != Phase.OFF) getSystemService(NotificationManager.class).notify(1, notification());
    }

    private void clearWatches() {
        if (wifiWatch != null) connectivity.unregisterNetworkCallback(wifiWatch);
        if (hotspotWatch != null) unregisterReceiver(hotspotWatch);
        if (adbWatch != null) getContentResolver().unregisterContentObserver(adbWatch);
        wifiWatch = null;
        hotspotWatch = null;
        adbWatch = null;
    }

    @Override public void onDestroy() {
        clearWatches();
        if (root != null) {
            root.close();
            root = null;
            state(Phase.OFF, "");
        }
        super.onDestroy();
    }

    private static final class Wifi {
        final Network network; // Null for an active hotspot downstream.
        final String iface;
        final InetAddress address;
        final int prefix;
        Wifi(Network network, String iface, InetAddress address, int prefix) {
            this.network = network;
            this.iface = iface;
            this.address = address;
            this.prefix = prefix;
        }
        boolean matches(LinkProperties props) {
            if (props != null && iface.equals(props.getInterfaceName())) {
                for (LinkAddress link : props.getLinkAddresses()) {
                    if (matches(link.getAddress(), link.getPrefixLength())) return true;
                }
            }
            return false;
        }
        boolean matches(InetAddress other, int otherPrefix) {
            return prefix == otherPrefix && address.equals(other);
        }
        String ip() { return address.getHostAddress(); }
        String endpoint() { return ip() + ":" + PORT; }
    }

    private final class RootSession implements Runnable {
        private final Wifi wifi;
        private Process process;
        private boolean cancelled;
        RootSession(Wifi wifi) { this.wifi = wifi; }

        // Magisk passes non-terminal stdin directly to the root shell. EOF ends the
        // session, including when Android abruptly kills this app or uninstalls it.
        synchronized void close() {
            cancelled = true;
            if (process != null) {
                try { process.getOutputStream().close(); } catch (IOException ignored) { }
            }
        }

        @Override public void run() {
            String error = "Magisk root access is required.";
            try {
                ByteArrayOutputStream script = new ByteArrayOutputStream();
                try (InputStream asset = getAssets().open("wifi-adb.sh")) {
                    byte[] buffer = new byte[4096];
                    for (int count; (count = asset.read(buffer)) != -1;) script.write(buffer, 0, count);
                }
                // iface is allowlisted; ip and prefix come from an Inet4Address/LinkAddress.
                String command = "iface='" + wifi.iface + "' ip='" + wifi.ip() + "' prefix="
                        + wifi.prefix + " port=" + PORT + "\n" + script.toString("UTF-8");
                synchronized (this) {
                    if (!cancelled) process = new ProcessBuilder("su", "-c", command).redirectErrorStream(true).start();
                }
                if (process != null) {
                    try (BufferedReader lines = new BufferedReader(new InputStreamReader(process.getInputStream(), StandardCharsets.UTF_8))) {
                        for (String line; (line = lines.readLine()) != null;) {
                            if (line.equals("WIFI_ADB:wait")) {
                                error = "ADB could not be started.";
                                synchronized (this) {
                                    if (!cancelled) {
                                        process.getOutputStream().write("enable\n".getBytes(StandardCharsets.UTF_8));
                                        process.getOutputStream().flush();
                                    }
                                }
                            } else if (line.equals("WIFI_ADB:ready")) {
                                error = "The ADB session ended. Reboot if port 5555 is still open.";
                                main.post(() -> {
                                    if (root == this && phase == Phase.STARTING) update(Phase.ON, "adb connect " + wifi.endpoint());
                                });
                            } else if (line.startsWith("WIFI_ADB:error:")) {
                                error = line.substring("WIFI_ADB:error:".length());
                            }
                        }
                    }
                    if (process.waitFor() == 0) error = "";
                }
            } catch (IOException | InterruptedException ignored) {
                // Leave the status set by the last recognized line.
            } finally {
                close();
            }
            String result = error;
            main.post(() -> { if (root == this) finish(result.isEmpty() ? stopReason : result); });
        }
    }
}
