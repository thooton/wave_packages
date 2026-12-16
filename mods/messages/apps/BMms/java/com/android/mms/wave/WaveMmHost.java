package com.android.mms.wave;

import android.app.AlarmManager;
import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.Service;
import android.content.BroadcastReceiver;
import android.content.ContentValues;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.net.ConnectivityManager;
import android.net.LinkAddress;
import android.net.LinkProperties;
import android.net.Network;
import android.net.NetworkInfo;
import android.net.Uri;
import android.os.Build;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.PowerManager;
import android.os.SystemClock;
import android.provider.Telephony;
import android.telephony.SmsManager;
import android.telephony.SmsMessage;
import android.telephony.TelephonyManager;
import android.text.TextUtils;
import android.util.Log;

import com.android.mms.transaction.WaveMmSend;
import com.android.mms.ui.WaveMmUi;
import com.android.mms.wave.mm.Body;
import com.android.mms.wave.mm.NetworkInfoProvider;
import com.android.mms.wave.mm.PushClient;
import com.android.mms.wave.mm.WakeupClock;

import java.io.File;
import java.io.FileOutputStream;
import java.net.Inet4Address;
import java.net.Inet6Address;
import java.net.InetAddress;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * FEAT(imessage): Hosts the persistent, low-power PushClient inside the Messages process.
 *
 * The stock manifest cannot change, so we reuse the dormant, already-declared
 * com.android.mms.rcs.RcsMessageStatusService as a sticky foreground service with a silent
 * IMPORTANCE_MIN notification channel on Android 8.1 (API 27).
 *
 * Keepalive timers use AlarmManager.setExactAndAllowWhileIdle(ELAPSED_REALTIME_WAKEUP) with a
 * brief partial WakeLock only during active socket I/O so the flip phone sleeps completely
 * between dynamic keepalives for minimal power consumption.
 */
public final class WaveMmHost implements PushClient.Listener, WaveLocalCore.Callback {
    public static final String TAG = "WaveMm";
    public static final String ACTION_HOST = "com.android.mms.wave.IMESSAGE_HOST";
    private static final String ACTION_ALARM_WAKEUP = "com.android.mms.wave.IMESSAGE_ALARM_WAKEUP";
    private static final String HOST_SERVICE = "com.android.mms.rcs.RcsMessageStatusService";
    private static final String NOTIF_CHANNEL_ID = "wave_imessage_conn";
    private static final int NOTIF_ID = 48120;
    private static final int START_STICKY = 1;

    private static WaveMmHost sInstance;

    private final Context ctx;
    private final WaveMmConfig config;
    private final Handler handler;
    private final AndroidWakeupClock wakeupClock;
    private final AndroidNetworkInfoProvider networkInfoProvider;

    private Service activeService;
    private PushClient client;
    private WaveLocalCore localCore;
    /** SERVER_FEATURES bits from the bridge server's current connection (0 until it sends them). */
    private volatile int serverFeatures = 0;
    /** SERVER_FEATURES bits from the running on-device core (0 until it sends them). */
    private volatile int localFeatures = 0;
    private boolean netCallbackRegistered;
    private boolean alarmReceiverRegistered;
    private boolean dataSmsReceiverRegistered;
    private boolean screenReceiverRegistered;
    private final Set<String> localAccepted = java.util.Collections.synchronizedSet(new HashSet<String>());

    // Phone-number setup, driven by the server (Body.SETUP_*; -1 = not heard yet).
    private volatile int setupState = -1;
    private volatile String setupDetail = "";
    private volatile long lastSimInfoElapsedMs = -1L;
    private final WaveSetupLog imessageSetupLog = new WaveSetupLog();
    private final WaveSetupLog rcsSetupLog = new WaveSetupLog();

    // Registration / renewal status pushed by the server via REG_INFO.
    private volatile boolean hasRegInfo = false;
    private volatile long authExpiresAtMs = 0L;
    private volatile long nextReregAtMs = 0L;
    private volatile long renewAtMs = 0L;
    private volatile boolean providerConnected = false;
    private volatile int regState = -1;
    private volatile String regDetail = "";

    // Google RCS status pushed by the server via RCS_STATUS.
    private volatile boolean hasRcsStatus = false;
    private volatile boolean rcsConnected = false;
    private volatile String rcsMsisdn = "";
    private volatile long rcsExpiresAtMs = 0L;
    private volatile int rcsState = -1;
    private volatile String rcsDetail = "";

    // Owned by handler; only advance after the selected transport queues the exact payload.
    private final WaveRcsUploadState rcsUpload = new WaveRcsUploadState();

    private volatile PushClient.Status status = PushClient.Status.OFFLINE;
    private volatile String statusDetail = "Off";
    private volatile int currentIntervalS = 60;
    private volatile int localApnsIntervalS;
    private volatile String activeNetworkKey = "";

    private final Map<String, Object> sendWaiters = new HashMap<String, Object>();
    private final Map<String, Long> pendingTargetChecks = new HashMap<String, Long>();
    private final Map<String, List<String>> pendingRcsChecks = new LinkedHashMap<String, List<String>>();

    private final BroadcastReceiver alarmReceiver = new BroadcastReceiver() {
        @Override
        public void onReceive(Context context, Intent intent) {
            // Held until the loop this tick wakes has handled it (it releases HOLD_ALARM).
            wakeupClock.acquireBriefWakeLock(WakeupClock.HOLD_ALARM, 15_000L);
            java.util.Set<String> due = wakeupClock.onAlarm();
            if (due.contains(WakeupClock.WAKE_INBOX)) {
                // kick() takes the inbox's own wakelock before we drop the alarm's.
                com.android.mms.transaction.WaveMmInbox.get(ctx).onRetryAlarm();
                wakeupClock.releaseWakeLock(WakeupClock.WAKE_INBOX);
            }
            if (due.contains(WakeupClock.WAKE_RCS)) {
                onRcsRefreshAlarm();
            }
            WaveLocalCore lc = localCore;
            for (String key : due) {
                if (key.startsWith("local:")) {
                    if (lc != null) {
                        lc.onWakeupTick(key.substring("local:".length()));
                    }
                    wakeupClock.releaseWakeLock(key);
                }
            }
            PushClient c = client;
            if (c != null) {
                c.onWakeupTick();
                refreshServicePriority();
            } else {
                if (lc != null) refreshServicePriority();
                wakeupClock.releaseWakeLock(WakeupClock.HOLD_ALARM);
            }
        }
    };

    private WaveMmHost(Context c) {
        this.ctx = c.getApplicationContext();
        this.config = new WaveMmConfig(this.ctx);
        WaveMmConfig.setAvailability(new WaveMmConfig.Availability() {
            @Override
            public boolean isIMessageUp() {
                return WaveMmHost.this.isIMessageUp();
            }

            @Override
            public boolean isRcsUp() {
                return WaveMmHost.this.isRcsUp();
            }
        });
        HandlerThread t = new HandlerThread("wave-mm-host");
        t.start();
        this.handler = new Handler(t.getLooper());
        this.wakeupClock = new AndroidWakeupClock();
        this.networkInfoProvider = new AndroidNetworkInfoProvider();
        try {
            com.android.mms.transaction.WaveMmEdit.registerDebugReceiver(this.ctx);
        } catch (Throwable e) {
            Log.w(TAG, "debug receiver", e);
        }
    }

    public static synchronized WaveMmHost get(Context c) {
        if (sInstance == null) {
            sInstance = new WaveMmHost(c);
        }
        return sInstance;
    }

    /** Returns the host if either Bridge server or Direct local core is active and connected. */
    public static WaveMmHost connected() {
        WaveMmHost h;
        synchronized (WaveMmHost.class) {
            h = sInstance;
        }
        if (h == null || !h.config.isEnabled()) return null;
        PushClient c = h.client;
        if (c != null && c.isConnected() && h.config.needsServerConnection()) return h;
        WaveLocalCore lc = h.localCore;
        if (lc != null && lc.isRunning() && h.config.needsLocalCore()) return h;
        return null;
    }

    public boolean isLocalCoreRunning() {
        WaveLocalCore lc = localCore;
        return lc != null && lc.isRunning();
    }

    /**
     * Like {@link #connected()}, but null while both "Send with iMessage" and "Send with RCS" are
     * off, so every send path leaves the message to stock SMS/MMS. With one of them on, the
     * per-contact route (WaveMmConfig.getCapability) leaves out the service that is off.
     */
    public static WaveMmHost sending() {
        WaveMmHost h = connected();
        return (h != null && h.config.isSendEnabled()) ? h : null;
    }

    public WaveMmConfig config() {
        return config;
    }

    // -----------------------------------------------------------------------------------------
    // Lifecycle hooks

    /** Called from WaveInit.onAppCreate (main thread): never blocks or touches disk on UI thread. */
    public static void onAppCreate(Context app) {
        final Context appCtx = app.getApplicationContext();
        // Immediately warm UI read caches (infoKeys + infoCache + tapbacks) off-main before frame #1.
        WaveMmDb.warmUiCachesAsync(appCtx);
        // PERF: defer foreground service startup (RcsMessageStatusService.onStartCommand +
        // enterForeground NotificationManager IPCs + TLS/DNS handshake) 900ms past initial launch
        // so cold frame #1 renders with zero main-thread service/notification/CPU contention.
        new Handler(android.os.Looper.getMainLooper()).postDelayed(new Runnable() {
            @Override
            public void run() {
                if (WaveColdOpen.hold(this)) return;
                com.android.mms.util.WaveLaunch.mark("defer_imessage_host");
                Thread t = new Thread(new Runnable() {
                    @Override
                    public void run() {
                        try {
                            final WaveMmHost h = get(appCtx);
                            h.handler.post(new Runnable() {
                                @Override
                                public void run() {
                                    if (h.config.isEnabled()) {
                                        h.startHostService(null);
                                    }
                                }
                            });
                        } catch (Throwable ignored) {}
                    }
                }, "wave-mm-init");
                t.setDaemon(true);
                t.start();
            }
        }, 900L);
    }

    /** Called from MmsSystemEventReceiver.onReceive on BOOT_COMPLETED. */
    public static void onSystemEvent(Context c, Intent intent) {
        if (intent == null) return;
        String action = intent.getAction();
        if (Intent.ACTION_BOOT_COMPLETED.equals(action)) {
            final WaveMmHost h = get(c);
            h.handler.post(new Runnable() {
                @Override
                public void run() {
                    if (h.config.isEnabled()) {
                        h.startHostService(null);
                    }
                }
            });
        }
    }

    /**
     * Hook for RcsMessageStatusService.onStartCommand.
     * Returns -1 to let stock code handle unrelated intents; otherwise returns START_STICKY.
     */
    public static int onStartCommand(final Service s, Intent intent) {
        try {
            if (intent != null && !ACTION_HOST.equals(intent.getAction())) {
                return -1;
            }
            final WaveMmHost h = get(s);
            final String cmd = intent != null ? intent.getStringExtra("cmd") : null;
            synchronized (h) {
                h.activeService = s;
            }
            if (h.config.isEnabled()) {
                h.enterForeground(s);
            }
            h.handler.post(new Runnable() {
                @Override
                public void run() {
                    h.handleCommand(s, cmd);
                }
            });
            return START_STICKY;
        } catch (Throwable t) {
            Log.w(TAG, "onStartCommand", t);
            return START_STICKY;
        }
    }

    /**
     * MessageUtils.getActivatedIccCardCount hook: allows composing/sending iMessages over Wi-Fi
     * even when no SIM card is inserted.
     */
    public static int activatedIccCardCount(int stock) {
        if (stock > 0) return stock;
        try {
            return connected() != null ? 1 : stock;
        } catch (Throwable t) {
            return stock;
        }
    }

    public void startOrRestart() {
        startHostService("restart");
    }

    public void stopAll() {
        handler.post(new Runnable() {
            @Override
            public void run() {
                stopClient();
                leaveForegroundAndStop();
                writeStatusFile();
            }
        });
    }

    public void reconnectNow() {
        handler.post(new Runnable() {
            @Override
            public void run() {
                if (!config.isEnabled()) return;
                if (config.needsServerConnection()) {
                    if (client == null) {
                        startHostService(null);
                    } else {
                        client.reconnectNow();
                    }
                }
                if (config.needsLocalCore()) {
                    if (localCore == null || !localCore.isRunning()) {
                        startHostService(null);
                    } else {
                        if (localCore.isRcsEnabled()) {
                            localCore.onWakeupTick("rcs_poll");
                            syncRcsInBackground(false);
                        }
                        if (localCore.isAppleEnabled()) {
                            localCore.onWakeupTick("apns");
                        }
                    }
                }
            }
        });
    }

    /** Wakes the phone in {@code delayMs} to retry the incoming-message queue. */
    public void scheduleInboxRetry(long delayMs) {
        wakeupClock.scheduleWakeup(WakeupClock.WAKE_INBOX, delayMs);
    }

    public void cancelInboxRetry() {
        wakeupClock.cancelWakeup(WakeupClock.WAKE_INBOX);
    }

    public void triggerProbeNow() {
        handler.post(new Runnable() {
            @Override
            public void run() {
                if (client != null && client.isConnected()) {
                    client.triggerProbeNow();
                }
            }
        });
    }

    public void refreshHandles() {
        handler.post(new Runnable() {
            @Override
            public void run() {
                if (!config.isIMessageSetupRequested()) return;
                if (config.isIMessageDirect()) {
                    WaveLocalCore lc = localCore;
                    if (lc != null && lc.isAppleEnabled()) {
                        lc.sendBody(Body.getHandles());
                    }
                    return;
                }
                PushClient c = client;
                if (c != null && c.isConnected()) {
                    try {
                        c.requestHandles();
                    } catch (Throwable t) {
                        Log.w(TAG, "requestHandles failed", t);
                    }
                }
            }
        });
    }

    public void refreshRegInfo() {
        handler.post(new Runnable() {
            @Override
            public void run() {
                if (!config.isIMessageSetupRequested()) return;
                if (config.isIMessageDirect()) {
                    WaveLocalCore lc = localCore;
                    if (lc != null && lc.isAppleEnabled()) {
                        lc.sendBody(Body.regInfoReq());
                    }
                    return;
                }
                PushClient c = client;
                if (c != null && c.isConnected()) {
                    try {
                        c.requestRegInfo();
                    } catch (Throwable t) {
                        Log.w(TAG, "requestRegInfo failed", t);
                    }
                }
            }
        });
    }

    private void startHostService(String cmd) {
        try {
            Intent i = new Intent(ACTION_HOST).setClassName(ctx.getPackageName(), HOST_SERVICE);
            if (cmd != null) i.putExtra("cmd", cmd);
            ctx.startService(i);
        } catch (Throwable t) {
            Log.w(TAG, "startHostService failed, starting client directly", t);
            handler.post(new Runnable() {
                @Override
                public void run() {
                    ensureClientStarted();
                }
            });
        }
    }

    private void handleCommand(Service s, String cmd) {
        if ("restart".equals(cmd)) {
            stopClient();
        }
        if (config.isEnabled()) {
            enterForeground(s);
            ensureClientStarted();
        } else {
            stopClient();
            leaveForegroundAndStop();
        }
        writeStatusFile();
    }

    private void ensureClientStarted() {
        if (!config.isEnabled()) {
            stopClient();
            return;
        }
        ensureAlarmReceiverRegistered();
        ensureNetworkCallbackRegistered();
        ensureDataSmsReceiverRegistered();

        // 1. Optional Bridge server PushClient (when iMessage and/or RCS is set to Via bridge server)
        if (config.needsServerConnection()) {
            if (client == null) {
                PushClient.Config pc = new PushClient.Config();
                pc.mainHost = config.getHost();
                pc.mainPort = config.getPort();
                pc.tokenHex = config.getTokenHex();
                pc.stateFile = config.stateFile();
                pc.autoProbe = true;
                String probeScaleProp = Wave.prop("debug.wave.mm.probe_scale");
                if (!TextUtils.isEmpty(probeScaleProp)) {
                    try {
                        double sc = Double.parseDouble(probeScaleProp);
                        if (sc > 0.0) pc.probeScale = sc;
                    } catch (NumberFormatException ignored) {
                    }
                }
                pc.networkInfoProvider = networkInfoProvider;
                pc.wakeupClock = wakeupClock;

                try {
                    PushClient c = new PushClient(pc, this);
                    client = c;
                    c.start();
                    Log.i(TAG, "PushClient started for " + pc.mainHost + ":" + pc.mainPort);
                } catch (Throwable t) {
                    Log.e(TAG, "Failed to create PushClient", t);
                    status = PushClient.Status.ERROR;
                    statusDetail = t.getMessage() != null ? t.getMessage() : t.getClass().getSimpleName();
                    writeStatusFile();
                }
            }
        } else if (client != null) {
            PushClient old = client;
            client = null;
            try { old.stop(); } catch (Throwable ignored) {}
            status = PushClient.Status.OFFLINE;
            statusDetail = "Not using bridge server";
        }

        // 2. Optional on-device Direct core (`libmm_core.so`) when iMessage and/or RCS is Direct
        if (config.needsLocalCore()) {
            boolean wantApple = config.isIMessageDirect() && config.isIMessageSetupRequested();
            boolean wantRcs = config.isRcsDirect();
            WaveLocalCore lc = localCore;
            if (lc == null || !lc.isRunning()
                    || lc.isAppleEnabled() != wantApple
                    || lc.isRcsEnabled() != wantRcs) {
                if (lc == null) {
                    lc = new WaveLocalCore(ctx, this);
                    localCore = lc;
                }
                ensureScreenReceiverRegistered();
                localFeatures = 0;
                boolean started = lc.start(
                        wantApple,
                        wantRcs,
                        config.getDirectRelayHost(),
                        config.getDirectRelayCode(),
                        config.getRcsSleepPollSecs());
                if (started) {
                    lc.setScreenInteractive(isScreenInteractiveNow());
                    if (wantApple) {
                        lc.sendBody(Body.getHandles());
                        lc.sendBody(Body.regInfoReq());
                    }
                    if (wantRcs) {
                        lc.sendBody(Body.rcsStatusReq());
                        rcsUpload.reset();
                        syncRcsInBackground(false);
                        scheduleRcsAutoRefresh();
                    }
                    com.android.mms.transaction.WaveMmInbox.get(ctx).kick();
                    WaveMmSend.drainQueuedAsync(ctx);
                    WaveMmUi.refreshActiveComposeHint();
                } else {
                    Log.w(TAG, "WaveLocalCore failed to start: " + WaveLocalCore.getLoadError());
                }
            }
        } else if (localCore != null) {
            localCore.stop();
            localCore = null;
            unregisterScreenReceiver();
        }
        writeStatusFile();
    }

    private void stopClient() {
        PushClient c = client;
        client = null;
        if (c != null) {
            try {
                c.stop();
            } catch (Throwable t) {
                Log.w(TAG, "stopClient", t);
            }
        }
        WaveLocalCore lc = localCore;
        localCore = null;
        if (lc != null) {
            try {
                lc.stop();
            } catch (Throwable t) {
                Log.w(TAG, "stopLocalCore", t);
            }
        }
        unregisterScreenReceiver();
        localAccepted.clear();
        wakeupClock.cancelWakeup();
        wakeupClock.releaseAllWakeLocks();
        status = PushClient.Status.OFFLINE;
        statusDetail = config.isConfigured() ? "Off" : "Not set up";
        setupState = -1;
        setupDetail = "";
        hasRegInfo = false;
        authExpiresAtMs = 0L;
        nextReregAtMs = 0L;
        renewAtMs = 0L;
        providerConnected = false;
        regState = -1;
        regDetail = "";
        localApnsIntervalS = 0;
        hasRcsStatus = false;
        rcsConnected = false;
        rcsMsisdn = "";
        rcsExpiresAtMs = 0L;
        rcsState = -1;
        rcsDetail = "";
        WaveMmUi.refreshActiveComposeHint();
    }

    // -----------------------------------------------------------------------------------------
    // Foreground notification (Android 8.1 API 27)

    private static volatile boolean sChannelCreated;

    private void enterForeground(Service s) {
        if (s == null) return;
        if (!config.isConnectionNotificationShown()) {
            try {
                s.stopForeground(true);
            } catch (Throwable ignored) {
            }
            synchronized (this) {
                lastNotifText = null;
            }
            return;
        }
        try {
            if (!sChannelCreated) {
                ensureNotificationChannel();
                sChannelCreated = true;
            }
            synchronized (this) {
                lastNotifText = formatModernMessagingSummary();
            }
            s.startForeground(NOTIF_ID, buildForegroundNotification());
        } catch (Throwable t) {
            Log.w(TAG, "enterForeground", t);
        }
    }

    private void updateForegroundNotification() {
        Service s;
        synchronized (this) {
            s = activeService;
        }
        if (s == null || !config.isEnabled() || !config.isConnectionNotificationShown()) return;
        // Status, interval and network changes all land here, often with the same text (a
        // reconnect goes Connecting, Connected): posting it again costs a binder call and a
        // SystemUI update for nothing. Compare the text the notification shows.
        String text = formatModernMessagingSummary();
        synchronized (this) {
            if (text.equals(lastNotifText)) return;
            lastNotifText = text;
        }
        try {
            NotificationManager nm = (NotificationManager) ctx.getSystemService(Context.NOTIFICATION_SERVICE);
            if (nm != null) {
                ensureNotificationChannel();
                nm.notify(NOTIF_ID, buildForegroundNotification());
            }
        } catch (Throwable ignored) {
        }
    }

    /** Text of the connection notification as last posted (guarded by this). */
    private String lastNotifText;

    /** Applies a change of the "Connection notification" setting to the running service. */
    public void applyNotificationSetting() {
        handler.post(new Runnable() {
            @Override
            public void run() {
                Service s;
                synchronized (WaveMmHost.this) {
                    s = activeService;
                }
                if (s != null && config.isEnabled()) enterForeground(s);
            }
        });
    }

    /**
     * Without the notification the host service is a plain started service. Starting it again on
     * each keepalive tick resets its last-activity time, so Android keeps ranking the process as an
     * active service instead of letting it age into the easily killed background services.
     */
    private void refreshServicePriority() {
        if (config.isConnectionNotificationShown() || !config.isEnabled()) return;
        synchronized (this) {
            if (activeService == null) return;
        }
        startHostService(null);
    }

    private void leaveForegroundAndStop() {
        Service s;
        synchronized (this) {
            s = activeService;
            activeService = null;
        }
        if (s != null) {
            try {
                s.stopForeground(true);
            } catch (Throwable ignored) {
            }
            try {
                s.stopSelf();
            } catch (Throwable ignored) {
            }
        }
    }

    private void ensureNotificationChannel() {
        if (Build.VERSION.SDK_INT >= 26) {
            NotificationManager nm = (NotificationManager) ctx.getSystemService(Context.NOTIFICATION_SERVICE);
            if (nm != null && nm.getNotificationChannel(NOTIF_CHANNEL_ID) == null) {
                NotificationChannel ch = new NotificationChannel(
                        NOTIF_CHANNEL_ID, "iMessage connection", NotificationManager.IMPORTANCE_MIN);
                ch.setShowBadge(false);
                ch.enableLights(false);
                ch.enableVibration(false);
                ch.setSound(null, null);
                nm.createNotificationChannel(ch);
            }
        }
    }

    private Notification buildForegroundNotification() {
        int icon = android.R.drawable.stat_notify_chat;
        int appIcon = ctx.getResources().getIdentifier("ic_notification", "drawable", ctx.getPackageName());
        if (appIcon != 0) icon = appIcon;

        Intent openSettings = new Intent().setClassName(ctx.getPackageName(),
                "com.android.mms.ui.MessagingReportsPreferenceActivity");
        openSettings.putExtra("msg_type", "wave_modern_messaging");
        PendingIntent pi = PendingIntent.getActivity(ctx, NOTIF_ID, openSettings, PendingIntent.FLAG_UPDATE_CURRENT);

        Notification.Builder b = Build.VERSION.SDK_INT >= 26
                ? new Notification.Builder(ctx, NOTIF_CHANNEL_ID)
                : new Notification.Builder(ctx);
        b.setSmallIcon(icon)
                .setContentTitle("Modern messaging")
                .setContentText(formatModernMessagingSummary())
                .setOngoing(true)
                .setContentIntent(pi);
        if (Build.VERSION.SDK_INT < 26) {
            b.setPriority(Notification.PRIORITY_MIN);
        }
        return b.build();
    }

    // -----------------------------------------------------------------------------------------
    // Status introspection for Settings UI

    public PushClient.Status getStatus() {
        return status;
    }

    public String getStatusDetail() {
        return statusDetail;
    }

    public int getCurrentIntervalSeconds() {
        PushClient c = client;
        return c != null ? c.getCurrentIntervalSeconds() : currentIntervalS;
    }

    public boolean isProbeRunning() {
        PushClient c = client;
        return c != null && c.isProbeRunning();
    }

    public String getActiveNetworkKey() {
        PushClient c = client;
        return c != null ? c.getActiveNetworkKey() : activeNetworkKey;
    }

    public int getOutboxSize() {
        PushClient c = client;
        return c != null ? c.getOutboxSize() : 0;
    }

    public String formatStatusSummary() {
        if (!config.isServerPaired()) {
            if (config.needsLocalCore()) {
                return isLocalCoreRunning() ? "Direct (no bridge)" : "Starting on-device core...";
            }
            return "Not set up";
        }
        if (!config.needsServerConnection()) {
            return config.needsLocalCore() ? "Direct (bridge paused)" : "Off";
        }
        switch (status) {
            case CONNECTED: {
                int st = setupState;
                boolean initialSetup = config.isIMessageServer() && config.getHandles().isEmpty();
                if (initialSetup) {
                    if (st == Body.SETUP_FAILED) {
                        return "Setup failed: " + setupDetail;
                    }
                    if (st == Body.SETUP_NEED_SIM || st == Body.SETUP_WORKING || st == Body.SETUP_WAITING_SMS) {
                        return "Setting up: " + setupDetail;
                    }
                }
                int iv = getCurrentIntervalSeconds();
                String ivStr = formatInterval(iv);
                if (isProbeRunning()) {
                    return "Connected (optimizing keepalive...)";
                }
                return "Connected (keepalive " + ivStr + ")";
            }
            case CONNECTING:
                return "Connecting...";
            case AUTH_FAILED:
                return "Authentication failed";
            case ERROR:
                return TextUtils.isEmpty(statusDetail) ? "Connection error" : ("Error: " + statusDetail);
            default:
                return TextUtils.isEmpty(statusDetail) ? "Offline" : statusDetail;
        }
    }

    public boolean hasRegInfo() {
        return hasRegInfo;
    }

    public boolean isProviderConnected() {
        return providerConnected;
    }

    public long getAuthExpiresAtMs() {
        return authExpiresAtMs;
    }

    public long getRenewAtMs() {
        return renewAtMs;
    }

    /** Whether a number has been registered, so the setup row can go away. */
    public boolean isIMessageConfigured() {
        return !config.getHandles().isEmpty() || providerConnected || setupState == Body.SETUP_READY;
    }

    public String formatRenewalSummary() {
        if (!config.isIMessageActive()) {
            return config.getIMessageMode() == WaveMmConfig.MODE_SERVER ? "Pair server" : "Off";
        }
        if (!hasRegInfo) {
            if (config.isIMessageDirect()) {
                return isLocalCoreRunning() ? "Checking (Direct)..." : "Starting...";
            }
            return status == PushClient.Status.CONNECTED ? "Checking..." : "Offline";
        }
        if (regState == Body.REG_STATE_RENEWING) {
            return "Renewing...";
        }
        if (regState == Body.REG_STATE_FAILED) {
            return TextUtils.isEmpty(regDetail) ? "Renewal failed" : ("Failed: " + regDetail);
        }
        if (regState == Body.REG_STATE_NEEDS_PHONE) {
            return config.getHandles().isEmpty() ? "Waiting for setup" : "Renewal needed";
        }
        String daysText = formatDaysUntil(renewAtMs);
        if (!providerConnected) {
            return daysText != null ? ("Relay offline (renews in " + daysText + ")") : "Relay offline";
        }
        if (renewAtMs > 0L) {
            long diff = renewAtMs - System.currentTimeMillis();
            if (diff <= 0L) {
                return "Renewal due soon";
            }
            return "Renews automatically in " + formatDaysCount(diff);
        }
        if (authExpiresAtMs > 0L) {
            long diff = authExpiresAtMs - System.currentTimeMillis();
            if (diff <= 0L) {
                return "Expired";
            }
            return "Expires in " + formatDaysCount(diff);
        }
        return "Active";
    }

    private static String formatDaysUntil(long targetMs) {
        if (targetMs <= 0L) return null;
        long diff = targetMs - System.currentTimeMillis();
        if (diff <= 0L) return "< 1 day";
        return formatDaysCount(diff);
    }

    private static String formatDaysCount(long diffMs) {
        final long dayMs = 86_400_000L;
        if (diffMs < dayMs) return "< 1 day";
        long days = (diffMs + dayMs - 1L) / dayMs;
        return days == 1L ? "1 day" : (days + " days");
    }

    public static String formatInterval(int seconds) {
        if (seconds < 120) return seconds + "s";
        int mins = seconds / 60;
        int rem = seconds % 60;
        return rem == 0 ? (mins + "m") : (mins + "m " + rem + "s");
    }

    // -----------------------------------------------------------------------------------------
    // Messaging send + capability check APIs

    public static final class SendOutcome {
        public final boolean ok;
        public final String appleMsgId;
        public final String error;
        /**
         * A timeout on a message the server already has (it ACKed it): it may still go out, so
         * the caller must not send it another way (SMS/MMS fallback, re-queueing): that would
         * deliver it twice. Mark it failed instead.
         */
        public final boolean serverHasIt;

        public SendOutcome(boolean ok, String appleMsgId, String error) {
            this(ok, appleMsgId, error, false);
        }

        public SendOutcome(boolean ok, String appleMsgId, String error, boolean serverHasIt) {
            this.ok = ok;
            this.appleMsgId = appleMsgId;
            this.error = error;
            this.serverHasIt = serverHasIt;
        }

        /** Whether the caller may send the message another way after this failure. */
        public boolean mayFallBack() {
            return !ok && !serverHasIt;
        }

        public boolean isNotRegisteredError() {
            if (ok || error == null) return false;
            String low = error.toLowerCase(java.util.Locale.ROOT);
            return low.contains("not registered on imessage")
                    || low.contains("not registered on rcs")
                    || low.contains("not registered");
        }

        @Override
        public String toString() {
            return ok ? ("ok:" + appleMsgId) : ("err:" + error);
        }
    }

    public interface SendCallback {
        void onResult(SendOutcome outcome);
    }

    public String sendText(String normalizedTarget, String text, String senderGuid) throws Exception {
        return sendMessage(java.util.Collections.singletonList(normalizedTarget), text, senderGuid, null);
    }

    public String sendGroupText(List<String> normalizedTargets, String text, String senderGuid) throws Exception {
        return sendMessage(normalizedTargets, text, senderGuid, null);
    }

    /**
     * Decides whether outgoing messages/actions for {@code normalizedTargets} should go to the
     * on-device {@link WaveLocalCore} (Direct mode) or the bridge {@link PushClient} (Server mode).
     */
    private boolean shouldRouteTargetsLocal(List<String> normalizedTargets) {
        return shouldRouteTargetsLocal(normalizedTargets, null);
    }

    /** As above; a sender GUID starting "rcs:" says the send is over RCS (the core routes by it too). */
    private boolean shouldRouteTargetsLocal(List<String> normalizedTargets, String senderGuid) {
        boolean hasLocal = config.needsLocalCore() && localCore != null && localCore.isRunning();
        boolean hasServer = config.needsServerConnection() && client != null && client.isConnected();
        if (hasLocal && !hasServer) return true;
        if (!hasLocal) return false;
        // Hybrid mode: both Direct and Server backends are active; route by service.
        if (senderGuid != null) {
            return WaveMmConfig.isRcsId(senderGuid) ? config.isRcsDirect() : config.isIMessageDirect();
        }
        if (normalizedTargets != null && !normalizedTargets.isEmpty()) {
            boolean anyRcs = false;
            boolean anyIm = false;
            for (String t : normalizedTargets) {
                if (TextUtils.isEmpty(t)) continue;
                int cap = config.getCapability(t);
                if (cap == WaveMmConfig.CAP_REGISTERED || t.startsWith("mailto:")) {
                    anyIm = true;
                } else if (cap == WaveMmConfig.CAP_RCS) {
                    anyRcs = true;
                }
            }
            if (anyIm && !anyRcs) return config.isIMessageDirect();
            if (anyRcs && !anyIm) return config.isRcsDirect();
        }
        return config.isIMessageActive() ? config.isIMessageDirect() : config.isRcsDirect();
    }

    private String sendLocal(Body body) throws Exception {
        WaveLocalCore lc = localCore;
        if (lc == null || !lc.isRunning()) {
            throw new IllegalStateException("On-device messaging core not running");
        }
        if (!lc.sendBody(body)) {
            throw new IllegalStateException("On-device messaging core rejected message");
        }
        if (body.clientMsgId != null) {
            localAccepted.add(body.clientMsgId);
        }
        return body.clientMsgId;
    }

    /** Sends text and already-uploaded attachments to {@code normalizedTargets}. */
    public String sendMessage(List<String> normalizedTargets, String text, String senderGuid,
                              List<Body.OutAttachment> attachments) throws Exception {
        if (shouldRouteTargetsLocal(normalizedTargets, senderGuid)) {
            String id = java.util.UUID.randomUUID().toString();
            return sendLocal(Body.sendMessage(id, normalizedTargets, text, senderGuid, attachments));
        }
        PushClient c = client;
        if (c == null || !c.isConnected()) throw new IllegalStateException("Messaging not connected");
        return c.sendMessage(normalizedTargets, text, senderGuid, attachments);
    }

    /** Adds or removes a tapback on {@code targetId} in the conversation with {@code normalizedTargets}. */
    public String sendReaction(List<String> normalizedTargets, String senderGuid, String targetId, int reaction,
                               String emoji, boolean enable, String targetText) throws Exception {
        if (shouldRouteTargetsLocal(normalizedTargets, senderGuid)) {
            String id = java.util.UUID.randomUUID().toString();
            return sendLocal(Body.sendReaction(id, normalizedTargets, senderGuid, targetId, reaction, emoji, enable, targetText));
        }
        PushClient c = client;
        if (c == null || !c.isConnected()) throw new IllegalStateException("Messaging not connected");
        return c.sendReaction(normalizedTargets, senderGuid, targetId, reaction, emoji, enable, targetText);
    }

    /** Edits our own message {@code targetId}; the result comes as a SEND_RESULT. */
    public String sendEdit(List<String> normalizedTargets, String senderGuid, String targetId, int part, String text)
            throws Exception {
        if (shouldRouteTargetsLocal(normalizedTargets)) {
            String id = java.util.UUID.randomUUID().toString();
            return sendLocal(Body.sendEdit(id, normalizedTargets, senderGuid, targetId, part, text));
        }
        PushClient c = client;
        if (c == null || !c.isConnected()) throw new IllegalStateException("Messaging not connected");
        return c.sendEdit(normalizedTargets, senderGuid, targetId, part, text);
    }

    /** Unsends our own message {@code targetId}; the result comes as a SEND_RESULT. */
    public String sendUnsend(List<String> normalizedTargets, String senderGuid, String targetId, int parts)
            throws Exception {
        if (shouldRouteTargetsLocal(normalizedTargets)) {
            String id = java.util.UUID.randomUUID().toString();
            return sendLocal(Body.sendUnsend(id, normalizedTargets, senderGuid, targetId, parts));
        }
        PushClient c = client;
        if (c == null || !c.isConnected()) throw new IllegalStateException("Messaging not connected");
        return c.sendUnsend(normalizedTargets, senderGuid, targetId, parts);
    }

    /** A client for attachment downloads and uploads (Direct, Server, or Hybrid). */
    public com.android.mms.wave.mm.MediaClient mediaClient() {
        return mediaClientForTargets(null);
    }

    /** Like {@link #mediaClient()}, choosing the upload backend matching {@code targets} in Hybrid mode. */
    public com.android.mms.wave.mm.MediaClient mediaClientForTargets(List<String> targets) {
        WaveLocalCore lc = localCore;
        PushClient c = client;
        boolean hasLocal = lc != null && lc.isRunning();
        boolean hasServer = c != null && config.isServerPaired();
        if (hasLocal && hasServer) {
            return com.android.mms.wave.mm.MediaClient.hybrid(
                    lc, shouldRouteTargetsLocal(targets),
                    config.getHost(), config.getPort(), config.getTokenHex());
        }
        if (hasLocal) {
            return com.android.mms.wave.mm.MediaClient.localOnly(lc);
        }
        if (hasServer) {
            return c.mediaClient();
        }
        return null;
    }

    public void expectSendResult(final String clientMsgId, final SendCallback cb, long timeoutMs) {
        Object already;
        synchronized (sendWaiters) {
            already = sendWaiters.remove(clientMsgId);
            if (already == null) {
                sendWaiters.put(clientMsgId, cb);
            }
        }
        if (already instanceof SendOutcome) {
            cb.onResult((SendOutcome) already);
            return;
        }
        final long giveUpAt = SystemClock.elapsedRealtime() + Math.max(timeoutMs, ACCEPTED_WAIT_MS);
        handler.postDelayed(new Runnable() {
            @Override
            public void run() {
                synchronized (sendWaiters) {
                    if (sendWaiters.get(clientMsgId) != cb) return; // answered meanwhile
                }
                PushClient c = client;
                boolean accepted = (c != null && c.isAccepted(clientMsgId))
                        || localAccepted.contains(clientMsgId)
                        || (isResumed(clientMsgId) && !isQueued(clientMsgId));
                // The server has it: its SEND_RESULT will come (it's queued for us across
                // reconnects), so keep waiting rather than sending the message a second way.
                if (accepted && SystemClock.elapsedRealtime() < giveUpAt) {
                    handler.postDelayed(this, 15_000L);
                    return;
                }
                // Not accepted: take it back so it isn't delivered later behind the fallback.
                if (!accepted && c != null) c.cancelIfPending(clientMsgId);
                Object w;
                synchronized (sendWaiters) {
                    w = sendWaiters.get(clientMsgId);
                    if (w == cb) sendWaiters.remove(clientMsgId);
                }
                if (w == cb) {
                    cb.onResult(new SendOutcome(false, null, accepted
                            ? "No answer from iMessage server" : "Timed out waiting for iMessage server", accepted));
                }
            }
        }, timeoutMs);
    }

    /** How long to wait for the result of a message the server has accepted. */
    private static final long ACCEPTED_WAIT_MS = 5L * 60L * 1000L;

    public SendOutcome awaitSendResult(String clientMsgId, long timeoutMs) {
        final SendOutcome[] result = new SendOutcome[1];
        final Object lock = new Object();
        expectSendResult(clientMsgId, new SendCallback() {
            @Override
            public void onResult(SendOutcome outcome) {
                synchronized (lock) {
                    if (result[0] == null) result[0] = outcome;
                    lock.notifyAll();
                }
            }
        }, timeoutMs);
        synchronized (lock) {
            while (result[0] == null) {
                try {
                    lock.wait();
                } catch (InterruptedException ie) {
                    return new SendOutcome(false, null, "Interrupted");
                }
            }
            return result[0];
        }
    }

    private static final long TARGET_CHECK_COOLDOWN_MS = 10L * 60L * 1000L;

    /**
     * Asks (async, debounced) whether the given normalized targets are on iMessage and/or RCS.
     * Results update the capability cache and trigger ComposeMessageActivity hint refresh.
     *
     * <p>Only the services a send could use are asked, each where it runs: the bridge server for
     * those in Server mode, the on-device core for those in Direct mode. A side that advertised
     * FEATURE_CHECK_SERVICES gets CHECK_TARGETS_FOR with just those services, so with "Send with
     * iMessage" off nobody's number goes to Apple; an older server only knows CHECK_TARGETS, which
     * asks every service it has.
     */
    public void requestTargetCheckAsync(List<String> normalizedTargets) {
        final PushClient c = client;
        final WaveLocalCore lc = localCore;
        boolean serverReady = c != null && c.isConnected();
        boolean localReady = lc != null && lc.isRunning();
        final int serverServices = checkServices(true);
        final int localServices = checkServices(false);
        if (!(serverReady && serverServices != 0) && !(localReady && localServices != 0)) return;
        if (normalizedTargets == null || normalizedTargets.isEmpty()) return;
        final List<String> toCheck = new ArrayList<String>();
        long now = SystemClock.elapsedRealtime();
        synchronized (pendingTargetChecks) {
            for (String t : normalizedTargets) {
                if (TextUtils.isEmpty(t)) continue;
                String key = t.toLowerCase(java.util.Locale.ROOT);
                Long last = pendingTargetChecks.get(key);
                if (last == null || (now - last) > TARGET_CHECK_COOLDOWN_MS) {
                    pendingTargetChecks.put(key, now);
                    toCheck.add(t);
                }
            }
        }
        if (toCheck.isEmpty()) return;
        final String serverReqId = serverServices != 0
                ? "q-" + java.util.UUID.randomUUID() : null;
        final String localReqId = localServices != 0
                ? "q-" + java.util.UUID.randomUUID() : null;
        if (serverReqId != null && (serverServices & Body.SERVICE_RCS) != 0) {
            rememberPendingRcsCheck(serverReqId, toCheck);
        }
        if (localReqId != null && (localServices & Body.SERVICE_RCS) != 0) {
            rememberPendingRcsCheck(localReqId, toCheck);
        }
        handler.post(new Runnable() {
            @Override
            public void run() {
                try {
                    PushClient cur = client;
                    if (serverServices != 0 && cur != null && cur.isConnected()) {
                        cur.sendBody(Body.targetCheck(serverReqId, toCheck,
                                serverServices, serverFeatures));
                    }
                } catch (Throwable t) {
                    Log.w(TAG, "checkTargets (server) failed", t);
                }
                try {
                    WaveLocalCore curLocal = localCore;
                    if (localServices != 0 && curLocal != null && curLocal.isRunning()) {
                        curLocal.sendBody(Body.targetCheck(localReqId, toCheck,
                                localServices, localFeatures));
                    }
                } catch (Throwable t) {
                    Log.w(TAG, "checkTargets (local) failed", t);
                }
            }
        });
    }

    private void rememberPendingRcsCheck(String reqId, List<String> targets) {
        synchronized (pendingRcsChecks) {
            while (pendingRcsChecks.size() >= 64) {
                java.util.Iterator<String> it = pendingRcsChecks.keySet().iterator();
                if (!it.hasNext()) break;
                it.next();
                it.remove();
            }
            pendingRcsChecks.put(reqId, new ArrayList<String>(targets));
        }
    }

    /**
     * The SERVICE_* bits a target check should ask the bridge server ({@code server}) or the
     * on-device core about: the services that run there and that a send may use now.
     */
    int checkServices(boolean server) {
        int services = 0;
        if ((server ? config.isIMessageServer() : config.isIMessageDirect()) && config.isServiceSendEnabled(false)) {
            services |= Body.SERVICE_IMESSAGE;
        }
        if ((server ? config.isRcsServer() : config.isRcsDirect()) && config.isServiceSendEnabled(true)) {
            services |= Body.SERVICE_RCS;
        }
        return services;
    }

    // -----------------------------------------------------------------------------------------
    // WaveLocalCore.Callback (native on-device mm-core -> Host)

    @Override
    public void onLocalBody(Body body) {
        if (body != null && body.kind == Body.KIND_SERVER_FEATURES) {
            localFeatures = body.features;
            Log.i(TAG, "local core " + body);
            return;
        }
        onTransportBody(0L, body, true);
    }

    @Override
    public void onLocalScheduleWakeup(String key, long delayMs) {
        String k = TextUtils.isEmpty(key) ? "local:tick" : ("local:" + key);
        wakeupClock.scheduleWakeup(k, delayMs);
        if ("apns".equals(key)) {
            localApnsIntervalS = (int) (delayMs / 1000L);
            updateForegroundNotification();
        }
    }

    @Override
    public void onLocalCancelWakeup(String key) {
        String k = TextUtils.isEmpty(key) ? "local:tick" : ("local:" + key);
        wakeupClock.cancelWakeup(k);
        if ("apns".equals(key)) {
            localApnsIntervalS = 0;
            updateForegroundNotification();
        }
    }

    @Override
    public void onLocalAcquireWakeLock(String holder, long maxMs) {
        String h = TextUtils.isEmpty(holder) ? "local" : ("local:" + holder);
        wakeupClock.acquireBriefWakeLock(h, maxMs);
    }

    @Override
    public void onLocalReleaseWakeLock(String holder) {
        String h = TextUtils.isEmpty(holder) ? "local" : ("local:" + holder);
        wakeupClock.releaseWakeLock(h);
    }

    // -----------------------------------------------------------------------------------------
    // PushClient.Listener

    @Override
    public void onStatusChanged(PushClient.Status s, String detail) {
        this.status = s;
        this.statusDetail = detail == null ? "" : detail;
        Log.i(TAG, "status=" + s + " detail=" + this.statusDetail);
        if (config.isIMessageActive() && config.isIMessageSetupRequested()
                && setupState != Body.SETUP_READY) {
            imessageSetupLog.add("Connection " + s + (this.statusDetail.isEmpty() ? "" : ": " + this.statusDetail));
        }
        updateForegroundNotification();
        writeStatusFile();
        WaveMmUi.refreshActiveComposeHint();
    }

    @Override
    public void onConnected(int intervalS, String networkKey) {
        this.currentIntervalS = intervalS;
        this.activeNetworkKey = networkKey == null ? "" : networkKey;
        updateForegroundNotification();
        writeStatusFile();
        // The server sends REG_INFO itself on every connect, so no request for it. Handles
        // (which also tell us setup is done) once per process and then at most every 6 h:
        // a reconnect after each network change needn't fetch what hasn't changed.
        long now = SystemClock.elapsedRealtime();
        if (config.isIMessageServer() && config.isIMessageSetupRequested()
                && (lastHandlesRequestElapsed == 0L || now - lastHandlesRequestElapsed > HANDLES_REFRESH_MS
                    || setupState != Body.SETUP_READY)) {
            lastHandlesRequestElapsed = now;
            refreshHandles();
        }
        com.android.mms.transaction.WaveMmInbox.get(ctx).kick();
        WaveMmSend.drainQueuedAsync(ctx);
        WaveMmUi.refreshActiveComposeHint();
        // Results the server kept for us come right after the WELCOME; then settle sends from
        // before a restart that got none (a row stuck in "Sending" since).
        handler.removeCallbacks(pendingSweep);
        handler.postDelayed(pendingSweep, 60_000L);
        handler.post(new Runnable() {
            @Override
            public void run() {
                if (config.isRcsServer()) rcsUpload.reset();
                syncRcsInBackground(false);
                scheduleRcsAutoRefresh();
            }
        });
    }

    private static final long HANDLES_REFRESH_MS = 6L * 60L * 60L * 1000L;
    private volatile long lastHandlesRequestElapsed = 0L;

    private final Runnable pendingSweep = new Runnable() {
        @Override
        public void run() {
            try {
                WaveMmSend.sweepPendingSends(ctx);
            } catch (Throwable t) {
                Log.w(TAG, "pending send sweep", t);
            }
        }
    };

    @Override
    public void onDisconnected(String reason) {
        Log.i(TAG, "disconnected: " + reason);
        if (config.isIMessageActive() && config.isIMessageSetupRequested()
                && setupState != Body.SETUP_READY) {
            imessageSetupLog.add("Disconnected: " + (reason == null ? "" : reason));
        }
        // The next connection may be to another server build; it says again what it supports.
        serverFeatures = 0;
        updateForegroundNotification();
        writeStatusFile();
        WaveMmUi.refreshActiveComposeHint();
    }

    @Override
    public void onIntervalUpdated(int intervalS, String networkKey) {
        this.currentIntervalS = intervalS;
        this.activeNetworkKey = networkKey == null ? "" : networkKey;
        Log.i(TAG, "keepalive updated: " + intervalS + "s (" + networkKey + ")");
        updateForegroundNotification();
        writeStatusFile();
    }

    @Override
    public void onLog(String message) {
        Log.d(TAG, message);
    }

    @Override
    public void onBody(long seq, Body body) {
        onTransportBody(seq, body, false);
    }

    private void onTransportBody(long seq, Body body, boolean local) {
        if (body == null) return;
        switch (body.kind) {
            case Body.KIND_HANDLES:
            case Body.KIND_SETUP_STATUS:
            case Body.KIND_SEND_REG_SMS:
            case Body.KIND_REG_INFO:
                if (!(local ? config.isIMessageDirect() : config.isIMessageServer())
                        || !config.isIMessageSetupRequested()) return;
                break;
            case Body.KIND_RCS_STATUS:
                if (!(local ? config.isRcsDirect() : config.isRcsServer())) return;
                break;
            default:
                break;
        }
        Log.i(TAG, "rx seq=" + seq + " " + body);
        if (com.android.mms.transaction.WaveMmInbox.handles(body.kind)) {
            // Stored in order by the inbox worker (attachments can take a while to download).
            try {
                com.android.mms.transaction.WaveMmInbox.get(ctx).enqueue(body);
            } catch (Throwable t) {
                Log.e(TAG, "Failed to queue incoming " + body, t);
            }
            WaveMmUi.refreshActiveComposeHint();
            return;
        }
        switch (body.kind) {
            case Body.KIND_HANDLES:
                config.setHandles(body.handles, body.preferredHandle);
                if (body.handles != null && !body.handles.isEmpty()) {
                    setupState = Body.SETUP_READY;
                    setupDetail = WaveMmConfig.stripHandlePrefix(body.handles.get(0));
                    imessageSetupLog.add("Apple handles confirmed (" + body.handles.size()
                            + "; preferred " + (TextUtils.isEmpty(body.preferredHandle) ? "not given" : "present") + ")");
                } else {
                    imessageSetupLog.add("Apple handles response was empty");
                }
                updateForegroundNotification();
                writeStatusFile();
                break;
            case Body.KIND_SEND_RESULT:
                handleSendResult(body);
                break;
            case Body.KIND_RECEIPT:
                handleReceipt(body);
                break;
            case Body.KIND_TARGET_STATUS:
                handleTargetStatus(body);
                break;
            case Body.KIND_SETUP_STATUS:
                handleSetupStatus(body.receiptKind, body.text);
                break;
            case Body.KIND_SEND_REG_SMS:
                sendRegistrationSms(body.target, body.text);
                break;
            case Body.KIND_REG_INFO:
                handleRegInfo(body);
                break;
            case Body.KIND_RCS_STATUS:
                handleRcsStatus(body);
                break;
            case Body.KIND_TARGET_CAPS:
                handleTargetCaps(body);
                break;
            case Body.KIND_SERVER_FEATURES:
                serverFeatures = body.features;
                break;
            default:
                break;
        }
    }

    // -----------------------------------------------------------------------------------------
    // Phone-number setup: the server asks for SIM info, has us text Apple's gateway, and gets
    // Apple's REG-RESP reply back from us.

    public int getSetupState() {
        return setupState;
    }

    public String getSetupDetail() {
        return setupDetail;
    }

    /** Complete diagnostic trail for the latest iMessage setup attempt. */
    public String getIMessageSetupLog() {
        return imessageSetupLog.text();
    }

    public void noteIMessageSetup(String message) {
        imessageSetupLog.add(message);
    }

    /** Complete diagnostic trail for the latest RCS setup attempt. */
    public String getRcsSetupLog() {
        return rcsSetupLog.text();
    }

    public void noteRcsSetup(String message) {
        rcsSetupLog.add(message);
    }

    public WaveSetupLog rcsSetupLog() {
        return rcsSetupLog;
    }

    private static String setupStateName(int state) {
        switch (state) {
            case Body.SETUP_READY: return "ready";
            case Body.SETUP_NEED_SIM: return "needs SIM";
            case Body.SETUP_WORKING: return "working";
            case Body.SETUP_WAITING_SMS: return "waiting for Apple SMS";
            case Body.SETUP_FAILED: return "failed";
            default: return "unknown (" + state + ")";
        }
    }

    private static String regStateName(int state) {
        switch (state) {
            case Body.REG_STATE_OK: return "ok";
            case Body.REG_STATE_RENEWING: return "renewing";
            case Body.REG_STATE_NEEDS_PHONE: return "needs phone";
            case Body.REG_STATE_FAILED: return "failed";
            default: return "unknown (" + state + ")";
        }
    }

    public boolean isIMessageSetupTransportReady() {
        if (config.isIMessageDirect()) {
            WaveLocalCore lc = localCore;
            return lc != null && lc.isRunning() && lc.isAppleEnabled();
        }
        return config.isIMessageServer() && isBridgeConnected();
    }

    public boolean hasIMessageSetupConnectionError() {
        return config.isIMessageDirect() ? !WaveLocalCore.isAvailable()
                : status == PushClient.Status.AUTH_FAILED || status == PushClient.Status.ERROR;
    }

    public void startIMessageSetup(boolean retry) {
        imessageSetupLog.begin(WaveSetupLog.deviceHeader(ctx, "iMessage setup")
                + "\nMode: " + WaveMmConfig.modeLabel(config.getIMessageMode()));
        if (!config.isIMessageActive()) {
            imessageSetupLog.add("Setup was not started: iMessage is not active.");
            return;
        }
        config.requestIMessageSetup();
        imessageSetupLog.add("Setup requested (retry=" + retry + ", mode="
                + WaveMmConfig.modeLabel(config.getIMessageMode())
                + ", server paired=" + config.isServerPaired() + ")");
        if (config.isIMessageDirect() && !WaveLocalCore.isAvailable()) {
            imessageSetupLog.add("On-device core unavailable: " + WaveLocalCore.getLoadError());
        }
        if (config.isIMessageServer() && !config.isServerPaired()) {
            imessageSetupLog.add("Bridge server is not paired.");
        }
        handler.post(() -> {
            imessageSetupLog.add("Transport ready=" + isIMessageSetupTransportReady()
                    + ", last setup state=" + setupStateName(setupState));
            if (!isIMessageSetupTransportReady()) {
                if (retry) reconnectNow();
                imessageSetupLog.add("Starting host connection...");
                startHostService(null);
            } else if (setupState == Body.SETUP_NEED_SIM || setupState == Body.SETUP_FAILED || retry) {
                sendSimInfo();
            } else {
                imessageSetupLog.add("Checking existing registration state...");
                refreshHandles();
                refreshRegInfo();
            }
        });
    }

    private void handleRegInfo(Body body) {
        hasRegInfo = true;
        authExpiresAtMs = body.authExpiresAtMs;
        nextReregAtMs = body.nextReregAtMs;
        renewAtMs = body.renewAtMs;
        providerConnected = body.providerConnected;
        regState = body.regState;
        regDetail = body.text == null ? "" : body.text;
        if (config.isIMessageActive() && config.isIMessageSetupRequested()) {
            imessageSetupLog.add("Apple registration: connected=" + providerConnected
                    + ", state=" + regStateName(regState)
                    + (regDetail.isEmpty() ? "" : ", detail=" + regDetail));
        }
        updateForegroundNotification();
        writeStatusFile();
    }

    private void handleSetupStatus(int state, String detail) {
        setupState = state;
        setupDetail = detail == null ? "" : detail;
        imessageSetupLog.add("Setup status: " + setupStateName(state)
                + (setupDetail.isEmpty() ? "" : " — " + setupDetail));
        if (state == Body.SETUP_NEED_SIM) {
            // A requested setup or an existing registration may proceed. Throttle reconnects.
            if (lastSimInfoElapsedMs < 0 || SystemClock.elapsedRealtime() - lastSimInfoElapsedMs > 5L * 60L * 1000L) {
                sendSimInfo();
            }
        } else if (state == Body.SETUP_READY) {
            refreshHandles();
            refreshRegInfo();
        }
        writeStatusFile();
    }

    /** Sends this phone's SIM details so the server can start (or retry) registration. */
    private void sendSimInfo() {
        handler.post(new Runnable() {
            @Override
            public void run() {
                if (!config.isIMessageSetupRequested() || !isIMessageSetupTransportReady()) return;
                String mccmnc = "";
                String number = null;
                try {
                    TelephonyManager tm = (TelephonyManager) ctx.getSystemService(Context.TELEPHONY_SERVICE);
                    if (tm != null) {
                        mccmnc = tm.getSimOperator();
                        String raw = tm.getLine1Number();
                        if (!TextUtils.isEmpty(raw)) number = WaveMmConfig.toE164(ctx, raw);
                    }
                } catch (Throwable t) {
                    Log.w(TAG, "SIM info unavailable", t);
                    imessageSetupLog.add("SIM info unavailable", t);
                }
                if (mccmnc == null) mccmnc = "";
                lastSimInfoElapsedMs = SystemClock.elapsedRealtime();
                setupState = Body.SETUP_WORKING;
                setupDetail = "Checking SIM...";
                imessageSetupLog.add("Sending SIM info to " + (config.isIMessageDirect() ? "on-device core" : "bridge server")
                        + " (MCC/MNC " + (mccmnc.isEmpty() ? "unavailable" : "present")
                        + ", phone number " + (TextUtils.isEmpty(number) ? "unavailable" : "available") + ")");
                if (config.isIMessageDirect()) {
                    WaveLocalCore lc = localCore;
                    if (lc != null && lc.isAppleEnabled()) {
                        lc.sendBody(Body.simInfo(mccmnc, number));
                    } else {
                        imessageSetupLog.add("Could not send SIM info: on-device core is not ready.");
                    }
                    return;
                }
                PushClient c = client;
                try {
                    if (c != null) c.sendBody(Body.simInfo(mccmnc, number));
                    else imessageSetupLog.add("Could not send SIM info: bridge client is not connected.");
                } catch (Throwable t) {
                    Log.w(TAG, "send SIM_INFO failed", t);
                    imessageSetupLog.add("Could not send SIM info to bridge server", t);
                }
            }
        });
    }

    private void sendRegistrationSms(String gateway, String text) {
        setupState = Body.SETUP_WAITING_SMS;
        setupDetail = "Texting Apple...";
        imessageSetupLog.add("Sending Apple registration SMS to " + gateway + "...");
        try {
            SmsManager.getDefault().sendTextMessage(gateway, null, text, null, null);
            Log.i(TAG, "sent registration SMS to " + gateway);
            imessageSetupLog.add("Registration SMS handed to the phone's SMS service; waiting for Apple's reply.");
        } catch (Throwable t) {
            Log.w(TAG, "registration SMS to " + gateway + " failed", t);
            setupState = Body.SETUP_FAILED;
            setupDetail = "Couldn't send the registration text: " + t.getMessage();
            imessageSetupLog.add("Could not send the registration SMS", t);
        }
    }

    /**
     * SmsReceiverService.handleSmsReceived hook. Returns true if the SMS is Apple's REG-RESP, which
     * goes to the server instead of the inbox.
     */
    public static boolean onIncomingSms(Context c, SmsMessage[] msgs) {
        WaveMmHost h = sInstance;
        if (h == null || msgs == null) return false;
        StringBuilder sb = new StringBuilder();
        for (SmsMessage m : msgs) {
            if (m == null) continue;
            String part = m.getDisplayMessageBody();
            if (part != null) sb.append(part);
        }
        return h.captureRegResp(sb.toString());
    }

    private boolean captureRegResp(String text) {
        if (text == null || !config.isIMessageSetupRequested()) return false;
        int i = text.indexOf("REG-RESP?");
        if (i < 0) return false;
        final String resp = text.substring(i).trim();
        Log.i(TAG, "captured Apple's REG-RESP (" + resp.length() + " chars)");
        imessageSetupLog.add("Captured Apple's REG-RESP (" + resp.length() + " chars)");
        setupState = Body.SETUP_WORKING;
        setupDetail = "Registering your number...";
        handler.post(new Runnable() {
            @Override
            public void run() {
                if (config.isIMessageDirect()) {
                    WaveLocalCore lc = localCore;
                    if (lc != null && lc.isAppleEnabled()) {
                        lc.sendBody(Body.regResp(resp));
                    } else {
                        imessageSetupLog.add("Could not send REG-RESP: on-device core is not ready.");
                    }
                    return;
                }
                PushClient c = client;
                try {
                    if (c != null) c.sendBody(Body.regResp(resp));
                    else imessageSetupLog.add("Could not send REG-RESP: bridge client is not connected.");
                } catch (Throwable t) {
                    Log.w(TAG, "send REG_RESP failed", t);
                    imessageSetupLog.add("Could not send REG-RESP to bridge server", t);
                }
            }
        });
        return true;
    }

    // Some carriers (e.g. AT&T) deliver REG-RESP as a data SMS to an application port.
    private final BroadcastReceiver dataSmsReceiver = new BroadcastReceiver() {
        @Override
        public void onReceive(Context context, Intent intent) {
            try {
                SmsMessage[] msgs = Telephony.Sms.Intents.getMessagesFromIntent(intent);
                if (msgs == null) return;
                for (SmsMessage m : msgs) {
                    if (m == null) continue;
                    byte[] data = m.getUserData();
                    if (data != null && captureRegResp(new String(data, StandardCharsets.ISO_8859_1))) return;
                    if (captureRegResp(m.getMessageBody())) return;
                }
            } catch (Throwable t) {
                Log.w(TAG, "data SMS parse failed", t);
            }
        }
    };

    private void ensureDataSmsReceiverRegistered() {
        if (dataSmsReceiverRegistered) return;
        try {
            IntentFilter f = new IntentFilter("android.intent.action.DATA_SMS_RECEIVED");
            f.addDataScheme("sms");
            ctx.registerReceiver(dataSmsReceiver, f);
            dataSmsReceiverRegistered = true;
        } catch (Throwable t) {
            Log.w(TAG, "registerReceiver data SMS", t);
        }
    }

    /** Callbacks for results that come after their sender gave up (see {@link #onLateResult}). */
    private final Map<String, SendCallback> lateWaiters = new HashMap<String, SendCallback>();

    /**
     * After a send timed out and the caller fell back (SMS), the server may still have sent it
     * (it got the MSG but its ACK was lost with the connection) and answer later. {@code cb} gets
     * that late result, so the caller can drop a fallback that hasn't gone out yet.
     */
    public void onLateResult(String clientMsgId, SendCallback cb) {
        synchronized (sendWaiters) {
            if (lateWaiters.size() > 100) lateWaiters.clear();
            lateWaiters.put(clientMsgId, cb);
        }
    }

    /** Sends of an earlier process this one waits for (see {@link #markResumed}). */
    private final java.util.Set<String> resumed = java.util.Collections.synchronizedSet(new java.util.HashSet<String>());

    /**
     * {@code clientMsgId} was given to the server by an earlier process. If it isn't in the outbox
     * any more, the server ACKed it (the outbox drops a send only on its ACK, or when its sender
     * gave up, which also drops its record): treat it as accepted, so a missing result isn't
     * taken as permission to send it again as SMS/MMS.
     */
    public void markResumed(String clientMsgId) {
        if (clientMsgId != null) resumed.add(clientMsgId);
    }

    private boolean isResumed(String clientMsgId) {
        return resumed.contains(clientMsgId);
    }

    /** Whether the server or local core has the send {@code clientMsgId}. */
    public boolean isAccepted(String clientMsgId) {
        PushClient c = client;
        return (c != null && c.isAccepted(clientMsgId))
                || localAccepted.contains(clientMsgId)
                || (isResumed(clientMsgId) && !isQueued(clientMsgId));
    }

    /** Whether {@code clientMsgId} is still in the outbox, to be (re)sent on the next connection. */
    public boolean isQueued(String clientMsgId) {
        PushClient c = client;
        return c != null && c.isQueued(clientMsgId);
    }

    private void handleSendResult(Body body) {
        if (body.clientMsgId != null) {
            localAccepted.remove(body.clientMsgId);
        }
        final SendOutcome outcome = new SendOutcome(body.ok, body.appleMsgId, body.error);
        final String id = body.clientMsgId;
        Object waiter;
        SendCallback late;
        boolean unclaimed = false;
        synchronized (sendWaiters) {
            waiter = sendWaiters.remove(body.clientMsgId);
            late = lateWaiters.remove(body.clientMsgId);
            if (waiter == null && late == null) {
                if (sendWaiters.size() > 200) sendWaiters.clear();
                sendWaiters.put(body.clientMsgId, outcome);
                unclaimed = true;
            }
        }
        if (unclaimed && id != null) {
            // Maybe a send from before the process restarted (its waiter is gone).
            handler.post(new Runnable() {
                @Override
                public void run() {
                    try {
                        WaveMmSend.onUnclaimedResult(ctx, id, outcome);
                    } catch (Throwable t) {
                        Log.w(TAG, "unclaimed send result " + id, t);
                    }
                }
            });
        }
        if (late != null) {
            try {
                late.onResult(outcome);
            } catch (Throwable t) {
                Log.e(TAG, "late SendCallback error", t);
            }
        }
        if (waiter instanceof SendCallback) {
            try {
                ((SendCallback) waiter).onResult(outcome);
            } catch (Throwable t) {
                Log.e(TAG, "SendCallback error", t);
            }
        }
    }

    private void handleReceipt(Body body) {
        if (body.receiptKind != Body.RECEIPT_DELIVERED && body.receiptKind != Body.RECEIPT_READ) {
            return;
        }
        Uri sentUri = config.getSentUriForAppleMsgId(body.appleMsgId);
        if (sentUri == null) {
            // Sent before the process restarted (that map is in memory only): the message
            // database has every message we sent.
            try {
                WaveMmDb.Msg m = WaveMmDb.get(ctx).byAppleId(body.appleMsgId);
                if (m != null && WaveMmDb.ME.equals(m.sender)) sentUri = m.uri;
            } catch (Throwable t) {
                Log.w(TAG, "receipt lookup " + body.appleMsgId, t);
            }
        }
        if (sentUri != null && "sms".equals(sentUri.getAuthority())) {
            try {
                ContentValues cv = new ContentValues(1);
                cv.put("status", 0 /* Telephony.Sms.STATUS_COMPLETE */);
                ctx.getContentResolver().update(sentUri, cv, null, null);
            } catch (Throwable ignored) {
            }
        }
    }

    /** Apple's answer: who is on iMessage. RCS reachability is kept apart (see WaveMmConfig). */
    private void handleTargetStatus(Body body) {
        synchronized (pendingTargetChecks) {
            for (String r : body.registered) {
                if (!TextUtils.isEmpty(r)) pendingTargetChecks.remove(r.toLowerCase(java.util.Locale.ROOT));
            }
            for (String u : body.unregistered) {
                if (!TextUtils.isEmpty(u)) pendingTargetChecks.remove(u.toLowerCase(java.util.Locale.ROOT));
            }
        }
        for (String r : body.registered) {
            config.setCapability(r, true);
        }
        for (String u : body.unregistered) {
            config.setCapability(u, false);
        }
        WaveMmUi.refreshActiveComposeHint();
    }

    /**
     * The RCS answer (the core sends it with an empty iMessage list): its unregistered targets are
     * not on RCS, which says nothing about iMessage. Which one a send uses is decided per send.
     */
    private void handleTargetCaps(Body body) {
        List<String> checked = null;
        synchronized (pendingRcsChecks) {
            if (!TextUtils.isEmpty(body.reqId)) checked = pendingRcsChecks.remove(body.reqId);
        }
        for (String im : body.registered) {
            config.setCapability(im, true);
        }
        for (String rcs : body.rcsRegistered) {
            config.setRcsCapability(rcs, true);
        }
        for (String u : body.unregistered) {
            if (!containsIgnoreCase(body.rcsRegistered, u)) config.setRcsCapability(u, false);
        }
        if (checked != null) {
            for (String t : checked) {
                if (!containsIgnoreCase(body.rcsRegistered, t)
                        && !containsIgnoreCase(body.unregistered, t)) {
                    config.clearRcsCapability(t);
                }
            }
        }
        WaveMmUi.refreshActiveComposeHint();
    }

    private static boolean containsIgnoreCase(List<String> list, String item) {
        for (String s : list) {
            if (s != null && s.equalsIgnoreCase(item)) return true;
        }
        return false;
    }

    /**
     * Whether iMessage can take a send now: its transport (bridge server or on-device core) is
     * connected and, once Apple's state is known, Apple is connected too.
     */
    public boolean isIMessageUp() {
        if (!config.isIMessageSetupRequested() || !isIMessageSetupTransportReady()) return false;
        return !hasRegInfo || providerConnected;
    }

    /** Whether RCS can take a send now: its transport is connected and RCS hasn't said it's down. */
    public boolean isRcsUp() {
        if (config.isRcsDirect()) {
            if (!isLocalCoreRunning()) return false;
        } else if (config.isRcsServer()) {
            PushClient c = client;
            if (c == null || !c.isConnected()) return false;
        } else {
            return false;
        }
        return !hasRcsStatus || rcsConnected;
    }

    private void handleRcsStatus(Body body) {
        hasRcsStatus = true;
        rcsConnected = body.providerConnected;
        rcsMsisdn = body.sender == null ? "" : body.sender;
        rcsExpiresAtMs = body.authExpiresAtMs;
        rcsState = body.regState;
        rcsDetail = body.text == null ? "" : body.text;
        updateForegroundNotification();
        writeStatusFile();
        if (rcsState == Body.REG_STATE_NEEDS_PHONE
                && WaveRcsAcsClient.isConfigured(ctx)
                && WaveRcsAcsClient.isEnabled(ctx)) {
            Thread t = new Thread(new Runnable() {
                @Override
                public void run() {
                    WaveRcsCredSync.recoverRejectedToken(ctx, WaveMmHost.this);
                }
            }, "wave-rcs-recover");
            t.setDaemon(true);
            t.start();
        }
        scheduleRcsAutoRefresh();
    }

    public boolean hasRcsStatus() {
        return hasRcsStatus;
    }

    public boolean isRcsConnected() {
        return rcsConnected;
    }

    public String getRcsMsisdn() {
        if (!TextUtils.isEmpty(rcsMsisdn)) return rcsMsisdn;
        return WaveRcsAcsClient.getMsisdn(ctx);
    }

    public long getRcsExpiresAtMs() {
        if (rcsExpiresAtMs > 0L) return rcsExpiresAtMs;
        return WaveRcsAcsClient.getValidUntilMs(ctx);
    }

    public int getRcsState() {
        return rcsState;
    }

    public String getRcsDetail() {
        return rcsDetail;
    }

    public String formatRcsStatusSummary() {
        int rcsMode = config.getRcsMode();
        String modeTag = rcsMode == WaveMmConfig.MODE_DIRECT ? " (Direct)"
                : (rcsMode == WaveMmConfig.MODE_SERVER ? " (Server)" : "");
        boolean localConfigured = WaveRcsAcsClient.isConfigured(ctx) && WaveRcsAcsClient.isEnabled(ctx);
        if (rcsMode == WaveMmConfig.MODE_OFF) {
            return localConfigured ? "Off (token saved)" : "Off";
        }
        if (rcsConnected && isRcsTransportReady()) {
            String exp = formatDaysUntil(getRcsExpiresAtMs());
            String num = TextUtils.isEmpty(getRcsMsisdn()) ? "" : (" " + getRcsMsisdn());
            return "Connected" + num + modeTag + (exp != null ? (" \u00b7 " + exp) : "");
        }
        if (localConfigured) {
            String num = WaveRcsAcsClient.getMsisdn(ctx);
            if (rcsMode == WaveMmConfig.MODE_SERVER) {
                if (!config.isServerPaired()) {
                    return "Ready (" + num + ") \u00b7 pair server to connect";
                }
                if (status != PushClient.Status.CONNECTED) {
                    return "Ready (" + num + ") \u00b7 server offline";
                }
            } else if (rcsMode == WaveMmConfig.MODE_DIRECT) {
                if (!WaveLocalCore.isAvailable()) {
                    return "Direct core missing (" + WaveLocalCore.getLoadError() + ")";
                }
                if (!TextUtils.isEmpty(rcsDetail)) return rcsDetail + " (Direct)";
                return "Connecting (" + num + ", Direct)...";
            }
            if (!TextUtils.isEmpty(rcsDetail)) return rcsDetail;
            return "Connecting (" + num + ")...";
        }
        if (hasRcsStatus && !TextUtils.isEmpty(rcsDetail) && !"Waiting for RCS credentials".equals(rcsDetail)) {
            return rcsDetail + modeTag;
        }
        return "Not set up" + modeTag;
    }

    static final String STATE_NOT_CONFIGURED = "Not configured";
    static final String STATE_DISABLED = "Disabled";
    static final String STATE_OFFLINE = "Offline";
    static final String STATE_CONNECTED = "Connected";
    static final String STATE_ERROR = "Error";

    /** Settings and the connection notification share this service-by-service summary. */
    public String formatModernMessagingSummary() {
        int bridgeInterval = isBridgeConnected() ? getCurrentIntervalSeconds() : 0;
        int imInterval = config.isIMessageServer() ? bridgeInterval : localApnsIntervalS;
        // Direct RCS uses sleep polling, not a known keepalive. Both services on the bridge
        // share its one phone-to-server connection and therefore its keepalive interval.
        int rcsInterval = config.isRcsServer() ? bridgeInterval : 0;
        return "iMessage: " + withKeepalive(formatIMessageState(), imInterval)
                + "; RCS: " + withKeepalive(formatRcsState(), rcsInterval);
    }

    static String withKeepalive(String state, int seconds) {
        return STATE_CONNECTED.equals(state) && seconds > 0
                ? state + " (keepalive " + formatInterval(seconds) + ")" : state;
    }

    private boolean isBridgeConnected() {
        PushClient c = client;
        return c != null && c.isConnected();
    }

    private boolean isRcsTransportReady() {
        if (config.isRcsDirect()) {
            WaveLocalCore lc = localCore;
            return lc != null && lc.isRunning() && lc.isRcsEnabled();
        }
        return config.isRcsServer() && isBridgeConnected();
    }

    /** iMessage's state, as in {@link #formatModernMessagingSummary()}. */
    public String formatIMessageState() {
        int mode = config.getIMessageMode();
        boolean configured = !config.getHandles().isEmpty() || providerConnected;
        if (mode == WaveMmConfig.MODE_OFF) return configured ? STATE_DISABLED : STATE_NOT_CONFIGURED;
        if (mode == WaveMmConfig.MODE_DIRECT && !WaveLocalCore.isAvailable()) return STATE_ERROR;
        if (!config.isIMessageSetupRequested()) return STATE_NOT_CONFIGURED;
        if (setupState == Body.SETUP_FAILED || regState == Body.REG_STATE_FAILED) return STATE_ERROR;
        boolean transportUp;
        if (mode == WaveMmConfig.MODE_DIRECT) {
            transportUp = isIMessageSetupTransportReady();
        } else {
            if (config.isServerPaired()
                    && (status == PushClient.Status.AUTH_FAILED || status == PushClient.Status.ERROR)) {
                return STATE_ERROR;
            }
            transportUp = config.isServerPaired() && isBridgeConnected();
        }
        if (!configured) return STATE_NOT_CONFIGURED;
        if (!transportUp || (hasRegInfo && !providerConnected)) return STATE_OFFLINE;
        return STATE_CONNECTED;
    }

    /** RCS's state, as in {@link #formatModernMessagingSummary()}. */
    public String formatRcsState() {
        int mode = config.getRcsMode();
        boolean configured = WaveRcsAcsClient.isConfigured(ctx) || rcsConnected;
        if (mode == WaveMmConfig.MODE_OFF) return configured ? STATE_DISABLED : STATE_NOT_CONFIGURED;
        if (rcsConnected && isRcsTransportReady()) return STATE_CONNECTED;
        if (mode == WaveMmConfig.MODE_DIRECT && !WaveLocalCore.isAvailable()) return STATE_ERROR;
        if (hasRcsStatus && rcsState == Body.REG_STATE_FAILED) return STATE_ERROR;
        if (!configured) return STATE_NOT_CONFIGURED;
        if (mode == WaveMmConfig.MODE_SERVER && config.isServerPaired()
                && (status == PushClient.Status.AUTH_FAILED || status == PushClient.Status.ERROR)) {
            return STATE_ERROR;
        }
        return STATE_OFFLINE;
    }

    public void refreshRcsStatus() {
        handler.post(new Runnable() {
            @Override
            public void run() {
                if (config.isRcsDirect()) {
                    WaveLocalCore lc = localCore;
                    if (lc != null && lc.isRcsEnabled()) {
                        lc.sendBody(Body.rcsStatusReq());
                    }
                    return;
                }
                PushClient c = client;
                if (c != null && c.isConnected()) {
                    try {
                        c.sendBody(Body.rcsStatusReq());
                    } catch (Throwable t) {
                        Log.w(TAG, "refreshRcsStatus failed", t);
                    }
                }
            }
        });
    }

    public void clearRcsOnServer() {
        rcsConnected = false;
        rcsMsisdn = "";
        rcsExpiresAtMs = 0L;
        rcsState = Body.REG_STATE_NEEDS_PHONE;
        rcsDetail = "Not set up";
        wakeupClock.cancelWakeup(WakeupClock.WAKE_RCS);
        writeStatusFile();
        handler.post(new Runnable() {
            @Override
            public void run() {
                rcsUpload.reset();
                WaveLocalCore lc = localCore;
                if (lc != null && lc.isRcsEnabled()) {
                    lc.sendBody(Body.rcsCreds("{\"clear\":true}"));
                    Log.i(TAG, "sent RCS clear/deregister to local core");
                }
                PushClient c = client;
                try {
                    if (c != null) {
                        c.sendBody(Body.rcsCreds("{\"clear\":true}"));
                        Log.i(TAG, "sent RCS clear/deregister to server");
                    }
                } catch (Throwable t) {
                    Log.w(TAG, "clearRcsOnServer failed", t);
                }
            }
        });
    }

    private void onRcsRefreshAlarm() {
        Thread t = new Thread(new Runnable() {
            @Override
            public void run() {
                try {
                    if (WaveRcsAcsClient.isConfigured(ctx) && WaveRcsAcsClient.isEnabled(ctx)) {
                        WaveRcsCredSync.syncIfNewer(ctx, WaveMmHost.this, false);
                    }
                } catch (Throwable e) {
                    Log.w(TAG, "RCS refresh alarm error", e);
                } finally {
                    scheduleRcsAutoRefresh();
                    wakeupClock.releaseWakeLock(WakeupClock.WAKE_RCS);
                }
            }
        }, "wave-rcs-alarm");
        t.setDaemon(true);
        t.start();
    }

    public void syncRcsInBackground(final boolean force) {
        Thread t = new Thread(new Runnable() {
            @Override
            public void run() {
                WaveRcsCredSync.syncIfNewer(ctx, WaveMmHost.this, force);
            }
        }, "wave-rcs-sync");
        t.setDaemon(true);
        t.start();
    }

    public void scheduleRcsAutoRefresh() {
        if (!WaveRcsAcsClient.isConfigured(ctx) || !WaveRcsAcsClient.isEnabled(ctx)) {
            wakeupClock.cancelWakeup(WakeupClock.WAKE_RCS);
            return;
        }
        long validUntil = WaveRcsAcsClient.getValidUntilMs(ctx);
        long now = System.currentTimeMillis();
        long target = validUntil - WaveRcsAcsClient.REFRESH_LEAD_MS;
        long delayMs;
        if (validUntil <= 0L || target <= now) {
            // Check again in 1 hour if refresh is already due (avoids tight retry loops offline).
            delayMs = 60L * 60L * 1000L;
        } else {
            delayMs = Math.min(12L * 3600L * 1000L, Math.max(60_000L, target - now));
        }
        wakeupClock.scheduleWakeup(WakeupClock.WAKE_RCS, delayMs);
    }

    /** Pushes refreshed transport credentials without resurrecting a cleared configuration. */
    public void pushRcsCredentials(String rcsJson) {
        pushRcsCredentials(rcsJson, false, true);
    }

    void pushRcsCredentials(final String rcsJson, final boolean legacy, final boolean force) {
        if (TextUtils.isEmpty(rcsJson)) return;
        handler.post(new Runnable() {
            @Override
            public void run() {
                try {
                    boolean configured = WaveRcsAcsClient.isConfigured(ctx);
                    // Read the store on the host handler, not on the worker that posted the task.
                    // A user disconnect or a newer renewal may have happened in between.
                    String current = configured
                            ? (WaveRcsAcsClient.isEnabled(ctx)
                                    ? WaveRcsAcsClient.buildScrubbedJsonForServer(ctx) : null)
                            : (legacy ? WaveRcsCredSync.readLegacyCredentials(ctx) : null);
                    boolean direct = config.isRcsDirect();
                    WaveLocalCore lc = localCore;
                    PushClient c = client;
                    Object transport = direct ? (lc != null && lc.isRcsEnabled() ? lc : null)
                            : (config.isRcsServer() ? c : null);
                    if (!rcsUpload.shouldSend(transport, rcsJson, current, force)) return;
                    if (direct) {
                        if (!lc.sendBody(Body.rcsCreds(rcsJson))) return;
                    } else {
                        // PushClient persists to its outbox even before the socket reconnects.
                        c.sendBody(Body.rcsCreds(rcsJson));
                    }
                    rcsUpload.recordQueued(transport, rcsJson);
                    Log.i(TAG, direct ? "queued RCS credentials for local core"
                            : "queued RCS credentials for bridge server");
                } catch (Throwable t) {
                    Log.w(TAG, "pushRcsCredentials failed", t);
                }
            }
        });
    }

    // -----------------------------------------------------------------------------------------
    // Screen on/off power-aware listener for Direct on-device core

    private final BroadcastReceiver screenReceiver = new BroadcastReceiver() {
        @Override
        public void onReceive(Context context, Intent intent) {
            if (intent == null) return;
            String action = intent.getAction();
            boolean interactive;
            if (Intent.ACTION_SCREEN_ON.equals(action)) {
                interactive = true;
            } else if (Intent.ACTION_SCREEN_OFF.equals(action)) {
                interactive = false;
            } else {
                return;
            }
            WaveLocalCore lc = localCore;
            if (lc != null && lc.isRunning()) {
                lc.setScreenInteractive(interactive);
            }
        }
    };

    private boolean isScreenInteractiveNow() {
        try {
            PowerManager pm = (PowerManager) ctx.getSystemService(Context.POWER_SERVICE);
            if (pm != null) return pm.isInteractive();
        } catch (Throwable ignored) {}
        return true;
    }

    private void ensureScreenReceiverRegistered() {
        if (screenReceiverRegistered) return;
        try {
            IntentFilter f = new IntentFilter();
            f.addAction(Intent.ACTION_SCREEN_ON);
            f.addAction(Intent.ACTION_SCREEN_OFF);
            ctx.registerReceiver(screenReceiver, f);
            screenReceiverRegistered = true;
        } catch (Throwable t) {
            Log.w(TAG, "registerReceiver screen", t);
        }
    }

    private void unregisterScreenReceiver() {
        if (!screenReceiverRegistered) return;
        try {
            ctx.unregisterReceiver(screenReceiver);
        } catch (Throwable ignored) {}
        screenReceiverRegistered = false;
    }

    // -----------------------------------------------------------------------------------------
    // Network callback & AlarmManager receiver

    private void ensureAlarmReceiverRegistered() {
        if (alarmReceiverRegistered) return;
        try {
            ctx.registerReceiver(alarmReceiver, new IntentFilter(ACTION_ALARM_WAKEUP));
            alarmReceiverRegistered = true;
        } catch (Throwable t) {
            Log.w(TAG, "registerReceiver alarm", t);
        }
    }

    private final Runnable debouncedNetChange = new Runnable() {
        @Override
        public void run() {
            PushClient c = client;
            if (c != null) {
                c.notifyNetworkChanged();
            } else {
                wakeupClock.releaseWakeLock(WakeupClock.HOLD_ALARM);
            }
        }
    };

    private void ensureNetworkCallbackRegistered() {
        if (netCallbackRegistered) return;
        try {
            ConnectivityManager cm = (ConnectivityManager) ctx.getSystemService(Context.CONNECTIVITY_SERVICE);
            if (cm != null) {
                cm.registerDefaultNetworkCallback(new ConnectivityManager.NetworkCallback() {
                    @Override
                    public void onAvailable(Network n) {
                        scheduleNetChange();
                    }

                    @Override
                    public void onLost(Network n) {
                        scheduleNetChange();
                    }

                    @Override
                    public void onLinkPropertiesChanged(Network n, LinkProperties lp) {
                        scheduleNetChange();
                    }
                });
                netCallbackRegistered = true;
            }
        } catch (Throwable t) {
            Log.w(TAG, "registerDefaultNetworkCallback", t);
        }
    }

    private void scheduleNetChange() {
        // Keep the CPU up through the debounce: with the screen off it could otherwise sleep before
        // the reconnect starts. The push loop that the change wakes releases HOLD_ALARM.
        wakeupClock.acquireBriefWakeLock(WakeupClock.HOLD_ALARM, 5_000L);
        handler.removeCallbacks(debouncedNetChange);
        handler.postDelayed(debouncedNetChange, 1500L);
    }

    private void writeStatusFile() {
        try {
            StringBuilder sb = new StringBuilder();
            sb.append("configured=").append(config.isConfigured()).append('\n');
            sb.append("enabled=").append(config.isEnabled()).append('\n');
            sb.append("imessage_mode=").append(WaveMmConfig.modeLabel(config.getIMessageMode())).append('\n');
            sb.append("rcs_mode=").append(WaveMmConfig.modeLabel(config.getRcsMode())).append('\n');
            sb.append("local_core_available=").append(WaveLocalCore.isAvailable()).append('\n');
            sb.append("local_core_running=").append(isLocalCoreRunning()).append('\n');
            sb.append("server=").append(config.getHost()).append(':').append(config.getPort()).append('\n');
            sb.append("status=").append(status).append('\n');
            sb.append("detail=").append(statusDetail).append('\n');
            sb.append("interval_s=").append(getCurrentIntervalSeconds()).append('\n');
            sb.append("network=").append(getActiveNetworkKey()).append('\n');
            sb.append("handles=").append(config.formatHandlesSummary()).append('\n');
            sb.append("reg_state=").append(regState).append('\n');
            sb.append("provider_connected=").append(providerConnected).append('\n');
            sb.append("renew_at_ms=").append(renewAtMs).append('\n');
            sb.append("auth_expires_at_ms=").append(authExpiresAtMs).append('\n');
            sb.append("rcs_connected=").append(rcsConnected).append('\n');
            sb.append("rcs_msisdn=").append(getRcsMsisdn()).append('\n');
            sb.append("rcs_expires_at_ms=").append(getRcsExpiresAtMs()).append('\n');
            sb.append("rcs_state=").append(rcsState).append('\n');
            sb.append("rcs_detail=").append(rcsDetail).append('\n');
            sb.append("rcs_local_configured=").append(WaveRcsAcsClient.isConfigured(ctx)).append('\n');
            File f = new File(ctx.getFilesDir(), "imessage_status.txt");
            FileOutputStream fos = new FileOutputStream(f);
            try {
                fos.write(sb.toString().getBytes(StandardCharsets.UTF_8));
            } finally {
                fos.close();
            }
        } catch (Throwable ignored) {
        }
    }

    // -----------------------------------------------------------------------------------------
    // Android WakeupClock (AlarmManager + brief partial WakeLock)

    private final class AndroidWakeupClock implements WakeupClock {
        /** One non-reference-counted wakelock per holder (see WakeupClock). */
        private final Map<String, PowerManager.WakeLock> wakeLocks = new HashMap<String, PowerManager.WakeLock>();

        @Override
        public long elapsedRealtimeMs() {
            return SystemClock.elapsedRealtime();
        }

        /** Wakeup key to its elapsedRealtime deadline; the one alarm is armed for the earliest. */
        private final Map<String, Long> deadlines = new HashMap<String, Long>();
        private long armedAt = 0L;

        @Override
        public void scheduleWakeup(long delayMs) {
            scheduleWakeup(WAKE_MAIN, delayMs);
        }

        @Override
        public synchronized void scheduleWakeup(String key, long delayMs) {
            deadlines.put(key, SystemClock.elapsedRealtime() + Math.max(1000L, delayMs));
            rearm();
        }

        @Override
        public synchronized void cancelWakeup(String key) {
            if (deadlines.remove(key) != null) rearm();
        }

        @Override
        public synchronized void cancelWakeup() {
            deadlines.clear();
            rearm();
        }

        /**
         * The alarm fired (alarm receiver, before it wakes the loops): drops the due wakeups,
         * takes a wakelock for each due non-main key (its owner releases it) and re-arms.
         */
        synchronized java.util.Set<String> onAlarm() {
            java.util.Set<String> due = new java.util.HashSet<String>();
            long now = SystemClock.elapsedRealtime();
            armedAt = 0L;
            java.util.Iterator<Map.Entry<String, Long>> it = deadlines.entrySet().iterator();
            while (it.hasNext()) {
                Map.Entry<String, Long> e = it.next();
                // 1 s slack: allow-while-idle alarms may fire a little early in batches.
                if (e.getValue() <= now + 1000L) {
                    if (!WAKE_MAIN.equals(e.getKey())) acquireBriefWakeLock(e.getKey(), 15_000L);
                    due.add(e.getKey());
                    it.remove();
                }
            }
            rearm();
            return due;
        }

        private void rearm() {
            try {
                AlarmManager am = (AlarmManager) ctx.getSystemService(Context.ALARM_SERVICE);
                if (am == null) return;
                long next = Long.MAX_VALUE;
                for (long d : deadlines.values()) next = Math.min(next, d);
                if (next == Long.MAX_VALUE) {
                    if (armedAt != 0L) am.cancel(wakeupPendingIntent());
                    armedAt = 0L;
                    return;
                }
                if (next == armedAt) return;
                armedAt = next;
                PendingIntent pi = wakeupPendingIntent();
                if (Build.VERSION.SDK_INT >= 23) {
                    am.setExactAndAllowWhileIdle(AlarmManager.ELAPSED_REALTIME_WAKEUP, next, pi);
                } else {
                    am.setExact(AlarmManager.ELAPSED_REALTIME_WAKEUP, next, pi);
                }
            } catch (Throwable t) {
                Log.w(TAG, "scheduleWakeup", t);
            }
        }

        private PendingIntent wakeupPendingIntent() {
            Intent i = new Intent(ACTION_ALARM_WAKEUP);
            i.setPackage(ctx.getPackageName());
            return PendingIntent.getBroadcast(ctx, 48121, i, PendingIntent.FLAG_UPDATE_CURRENT);
        }

        @Override
        public synchronized void acquireBriefWakeLock(String holder, long maxMs) {
            try {
                PowerManager.WakeLock wl = wakeLocks.get(holder);
                if (wl == null) {
                    PowerManager pm = (PowerManager) ctx.getSystemService(Context.POWER_SERVICE);
                    if (pm == null) return;
                    // Shows in dumpsys power / batterystats as WaveMm:<holder>.
                    wl = pm.newWakeLock(PowerManager.PARTIAL_WAKE_LOCK, "WaveMm:" + holder);
                    wl.setReferenceCounted(false);
                    wakeLocks.put(holder, wl);
                }
                wl.acquire(Math.max(1000L, Math.min(30_000L, maxMs)));
            } catch (Throwable t) {
                Log.w(TAG, "acquireBriefWakeLock", t);
            }
        }

        @Override
        public synchronized void releaseWakeLock(String holder) {
            release(wakeLocks.get(holder));
        }

        @Override
        public synchronized void releaseAllWakeLocks() {
            for (PowerManager.WakeLock wl : wakeLocks.values()) {
                release(wl);
            }
        }

        private void release(PowerManager.WakeLock wl) {
            try {
                if (wl != null && wl.isHeld()) {
                    wl.release();
                }
            } catch (Throwable ignored) {
            }
        }
    }

    // -----------------------------------------------------------------------------------------
    // Android NetworkInfoProvider (ConnectivityManager + TelephonyManager)

    private final class AndroidNetworkInfoProvider implements NetworkInfoProvider {
        @Override
        public boolean isNetworkAvailable() {
            if ("1".equals(Wave.prop("debug.wave.mm.testnet"))) return true;
            try {
                ConnectivityManager cm = (ConnectivityManager) ctx.getSystemService(Context.CONNECTIVITY_SERVICE);
                if (cm == null) return true;
                NetworkInfo ni = cm.getActiveNetworkInfo();
                if (ni != null && ni.isConnected()) return true;
                // Also allow loopback dev testing when server host is 127.0.0.1 / localhost
                String h = config.getHost();
                if ("127.0.0.1".equals(h) || "localhost".equalsIgnoreCase(h)) return true;
                return false;
            } catch (Throwable t) {
                return true;
            }
        }

        @Override
        public String getNetworkKey() {
            try {
                ConnectivityManager cm = (ConnectivityManager) ctx.getSystemService(Context.CONNECTIVITY_SERVICE);
                if (cm == null) return "android:unknown";
                NetworkInfo ni = cm.getActiveNetworkInfo();
                if (ni == null || !ni.isConnected()) {
                    String h = config.getHost();
                    if ("127.0.0.1".equals(h) || "localhost".equalsIgnoreCase(h)) {
                        return "loopback:ipv4";
                    }
                    return "offline";
                }
                String ipType = detectActiveIpType(cm);
                int type = ni.getType();
                if (type == ConnectivityManager.TYPE_WIFI) {
                    return "wifi:" + ipType;
                }
                if (type == ConnectivityManager.TYPE_MOBILE) {
                    String carrier = readCarrier();
                    return "mobile:" + (TextUtils.isEmpty(carrier) ? "unknown" : carrier) + ":" + ipType;
                }
                return "net" + type + ":" + ipType;
            } catch (Throwable t) {
                return "android:unknown";
            }
        }

        private String detectActiveIpType(ConnectivityManager cm) {
            boolean v4 = false;
            boolean v6 = false;
            try {
                Network active = cm.getActiveNetwork();
                if (active != null) {
                    LinkProperties lp = cm.getLinkProperties(active);
                    if (lp != null) {
                        for (LinkAddress la : lp.getLinkAddresses()) {
                            InetAddress a = la.getAddress();
                            if (a == null || a.isLoopbackAddress() || a.isLinkLocalAddress()) continue;
                            if (a instanceof Inet4Address) v4 = true;
                            else if (a instanceof Inet6Address) v6 = true;
                        }
                    }
                }
            } catch (Throwable ignored) {
            }
            if (v4 && v6) return "dual";
            if (v4) return "ipv4";
            if (v6) return "ipv6";
            return "unknown";
        }

        private String readCarrier() {
            try {
                TelephonyManager tm = (TelephonyManager) ctx.getSystemService(Context.TELEPHONY_SERVICE);
                if (tm == null) return "";
                String op = tm.getNetworkOperator();
                if (TextUtils.isEmpty(op)) op = tm.getSimOperator();
                return op == null ? "" : op.trim();
            } catch (Throwable t) {
                return "";
            }
        }
    }
}
