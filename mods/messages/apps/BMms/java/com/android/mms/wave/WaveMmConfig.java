package com.android.mms.wave;

import android.content.Context;
import android.content.SharedPreferences;
import android.net.Uri;
import android.telephony.PhoneNumberUtils;
import android.telephony.TelephonyManager;
import android.text.TextUtils;

import com.android.mms.wave.mm.ClientState;

import java.io.File;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;

/**
 * Persistent configuration, URL/file parser, address normalization, capability cache,
 * conversation sender_guid store, and message deduplication for Apple (iMessage) support.
 */
public final class WaveMmConfig {
    private static final String PREFS = "wave_imessage";
    /** Per-contact iMessage reachability (legacy value 3 = RCS, from before the split). */
    private static final String PREFS_CAPS = "wave_imessage_caps";
    /** Per-contact RCS reachability, kept apart from iMessage's so a contact can have both. */
    private static final String PREFS_CAPS_RCS = "wave_imessage_caps_rcs";
    private static final String PREFS_GUIDS = "wave_imessage_guids";
    private static final String PREFS_DEDUPE = "wave_imessage_dedupe";

    private static final String K_ENABLED = "enabled";
    private static final String K_CONFIGURED = "configured";
    private static final String K_HOST = "host";
    private static final String K_PORT = "port";
    private static final String K_TOKEN = "token_hex";
    private static final String K_CLIENT_ID = "client_id";
    private static final String K_SMS_FALLBACK = "sms_fallback";
    private static final String K_SEND = "send_imessage";
    private static final String K_SEND_RCS = "send_rcs";
    private static final String K_NOTIFICATION = "connection_notification";
    private static final String K_HANDLES = "handles_csv";
    private static final String K_PREFERRED = "preferred_handle";
    private static final String K_IMESSAGE_MODE = "imsg_mode";
    private static final String K_IMESSAGE_SETUP_DIRECT = "imsg_setup_direct";
    private static final String K_IMESSAGE_SETUP_SERVER = "imsg_setup_server";
    private static final String K_RCS_MODE = "rcs_mode";
    private static final String K_DIRECT_RELAY_HOST = "direct_relay_host";
    private static final String K_DIRECT_RELAY_CODE = "direct_relay_code";
    private static final String K_RCS_SLEEP_POLL_SECS = "rcs_sleep_poll_secs";
    private static final String K_BOOTSTRAP_BASE_URL = "bootstrap_base_url";

    public static final int MODE_OFF = 0;
    public static final int MODE_DIRECT = 1;
    public static final int MODE_SERVER = 2;

    public static String modeLabel(int mode) {
        switch (mode) {
            case MODE_DIRECT: return "Direct (no bridge)";
            case MODE_SERVER: return "Via bridge server";
            default: return "Off";
        }
    }

    public static final int CAP_UNKNOWN = 0;
    public static final int CAP_REGISTERED = 1;
    public static final int CAP_UNREGISTERED = 2;
    public static final int CAP_RCS = 3;

    public static boolean isCapable(int cap) {
        return cap == CAP_REGISTERED || cap == CAP_RCS;
    }

    /** Matches Apple's 7-day IDS session token lifetime (refreshed on every iMessage). */
    static final long CAP_REGISTERED_TTL_MS = 7L * 24L * 60L * 60L * 1000L;
    /** Long negative cache for handles never seen on iMessage, avoiding daily re-queries. */
    static final long CAP_UNREGISTERED_TTL_MS = 14L * 24L * 60L * 60L * 1000L;
    /** Shorter retry window if a formerly-registered iMessage contact fails (e.g. Apple throttle). */
    static final long CAP_FORMERLY_REGISTERED_UNREG_TTL_MS = 12L * 60L * 60L * 1000L;
    /** RCS answers, either way, are kept for a day. */
    static final long CAP_RCS_TTL_MS = 24L * 60L * 60L * 1000L;
    private static final long PACK_EVER_REGISTERED = 0x4L;
    private static final int MAX_DEDUPE_IDS = 400;

    private final Context ctx;
    private final SharedPreferences sp;
    private final SharedPreferences capsSp;
    private final SharedPreferences capsRcsSp;
    private final SharedPreferences guidsSp;
    private final SharedPreferences dedupeSp;

    private volatile List<String> cachedHandles;
    private static volatile String sCachedCountryIso;
    private final java.util.concurrent.ConcurrentHashMap<String, Long> capCache =
            new java.util.concurrent.ConcurrentHashMap<String, Long>();
    private final java.util.concurrent.ConcurrentHashMap<String, Long> capRcsCache =
            new java.util.concurrent.ConcurrentHashMap<String, Long>();

    private final Object dedupeLock = new Object();
    private LinkedHashSet<String> recentIds;
    private final LinkedHashMap<String, String> appleIdToUri = new LinkedHashMap<String, String>(128, 0.75f, true) {
        @Override
        protected boolean removeEldestEntry(Map.Entry<String, String> eldest) {
            return size() > 200;
        }
    };

    public WaveMmConfig(Context c) {
        this.ctx = c.getApplicationContext();
        this.sp = ctx.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
        this.capsSp = ctx.getSharedPreferences(PREFS_CAPS, Context.MODE_PRIVATE);
        this.capsRcsSp = ctx.getSharedPreferences(PREFS_CAPS_RCS, Context.MODE_PRIVATE);
        this.guidsSp = ctx.getSharedPreferences(PREFS_GUIDS, Context.MODE_PRIVATE);
        this.dedupeSp = ctx.getSharedPreferences(PREFS_DEDUPE, Context.MODE_PRIVATE);
    }

    public boolean isEnabled() {
        return needsServerConnection() || needsLocalCore();
    }

    public boolean isEnabledRaw() {
        return sp.getBoolean(K_ENABLED, false) || needsLocalCore();
    }

    public void setEnabled(boolean on) {
        sp.edit().putBoolean(K_ENABLED, on).apply();
    }

    public boolean isConfigured() {
        return isServerPaired();
    }

    public boolean isServerPaired() {
        return sp.getBoolean(K_CONFIGURED, false)
                && !TextUtils.isEmpty(getHost())
                && !TextUtils.isEmpty(getTokenHex());
    }

    /** Per-service iMessage transport mode: MODE_OFF, MODE_DIRECT, or MODE_SERVER. */
    public int getIMessageMode() {
        if (sp.contains(K_IMESSAGE_MODE)) {
            int m = sp.getInt(K_IMESSAGE_MODE, MODE_OFF);
            if (m == MODE_DIRECT || m == MODE_SERVER) return m;
            return MODE_OFF;
        }
        // Migrate legacy single-switch paired configuration to Bridge Server mode.
        return (isServerPaired() && sp.getBoolean(K_ENABLED, false)) ? MODE_SERVER : MODE_OFF;
    }

    public void setIMessageMode(int mode) {
        int clamped = (mode == MODE_DIRECT || mode == MODE_SERVER) ? mode : MODE_OFF;
        SharedPreferences.Editor e = rememberLegacyIMessageSetup(sp.edit()).putInt(K_IMESSAGE_MODE, clamped);
        if (clamped == MODE_SERVER) e.putBoolean(K_ENABLED, true);
        e.apply();
    }

    /** Per-service RCS transport mode: MODE_OFF, MODE_DIRECT, or MODE_SERVER. */
    public int getRcsMode() {
        if (sp.contains(K_RCS_MODE)) {
            int m = sp.getInt(K_RCS_MODE, MODE_OFF);
            if (m == MODE_DIRECT || m == MODE_SERVER) return m;
            return MODE_OFF;
        }
        if (isServerPaired() && sp.getBoolean(K_ENABLED, false)) {
            return MODE_SERVER;
        }
        if (WaveRcsAcsClient.isConfigured(ctx) && WaveRcsAcsClient.isEnabled(ctx)) {
            return MODE_DIRECT;
        }
        return MODE_OFF;
    }

    public void setRcsMode(int mode) {
        int clamped = (mode == MODE_DIRECT || mode == MODE_SERVER) ? mode : MODE_OFF;
        SharedPreferences.Editor e = sp.edit().putInt(K_RCS_MODE, clamped);
        if (clamped == MODE_SERVER) e.putBoolean(K_ENABLED, true);
        e.apply();
    }

    public boolean isIMessageDirect() {
        return getIMessageMode() == MODE_DIRECT;
    }

    public boolean isIMessageServer() {
        return getIMessageMode() == MODE_SERVER && isServerPaired();
    }

    public boolean isIMessageActive() {
        return isIMessageDirect() || isIMessageServer();
    }

    public boolean isRcsDirect() {
        return getRcsMode() == MODE_DIRECT;
    }

    public boolean isRcsServer() {
        return getRcsMode() == MODE_SERVER && isServerPaired();
    }

    public boolean isRcsActive() {
        return isRcsDirect() || isRcsServer();
    }

    /** True when at least one service is configured to communicate via the paired bridge server. */
    public boolean needsServerConnection() {
        return isServerPaired() && (getIMessageMode() == MODE_SERVER || getRcsMode() == MODE_SERVER);
    }

    /** True when at least one service is configured to run natively on-device via libmm_core.so. */
    public boolean needsLocalCore() {
        return (isIMessageDirect() && isIMessageSetupRequested()) || isRcsDirect();
    }

    /** Initial registration is explicit, but existing registrations can still renew unattended. */
    public boolean isIMessageSetupRequested() {
        if (!isIMessageActive()) return false;
        return sp.getBoolean(isIMessageDirect() ? K_IMESSAGE_SETUP_DIRECT : K_IMESSAGE_SETUP_SERVER,
                !getHandles().isEmpty());
    }

    public void requestIMessageSetup() {
        if (!isIMessageActive()) return;
        rememberLegacyIMessageSetup(sp.edit())
                .putBoolean(isIMessageDirect() ? K_IMESSAGE_SETUP_DIRECT : K_IMESSAGE_SETUP_SERVER, true)
                .apply();
    }

    // Scope the one legacy handle list to the route it belonged to before a mode change or pairing.
    private SharedPreferences.Editor rememberLegacyIMessageSetup(SharedPreferences.Editor e) {
        if (!sp.contains(K_IMESSAGE_SETUP_DIRECT)) {
            e.putBoolean(K_IMESSAGE_SETUP_DIRECT, isIMessageDirect() && !getHandles().isEmpty());
        }
        if (!sp.contains(K_IMESSAGE_SETUP_SERVER)) {
            e.putBoolean(K_IMESSAGE_SETUP_SERVER, isIMessageServer() && !getHandles().isEmpty());
        }
        return e;
    }

    public String getDirectRelayHost() {
        return sp.getString(K_DIRECT_RELAY_HOST, "");
    }

    public void setDirectRelayHost(String host) {
        sp.edit().putString(K_DIRECT_RELAY_HOST, host == null ? "" : host.trim()).apply();
    }

    public String getDirectRelayCode() {
        return sp.getString(K_DIRECT_RELAY_CODE, "");
    }

    public void setDirectRelayCode(String code) {
        sp.edit().putString(K_DIRECT_RELAY_CODE, code == null ? "" : code.trim()).apply();
    }

    public int getRcsSleepPollSecs() {
        int s = sp.getInt(K_RCS_SLEEP_POLL_SECS, 120);
        return Math.max(30, Math.min(1800, s));
    }

    public void setRcsSleepPollSecs(int secs) {
        int clamped = Math.max(30, Math.min(1800, secs));
        sp.edit().putInt(K_RCS_SLEEP_POLL_SECS, clamped).apply();
    }

    public String getBootstrapBaseUrl() {
        return sp.getString(K_BOOTSTRAP_BASE_URL, "");
    }

    public void setBootstrapBaseUrl(String url) {
        String clean = url == null ? "" : url.trim();
        while (clean.endsWith("/")) clean = clean.substring(0, clean.length() - 1);
        sp.edit().putString(K_BOOTSTRAP_BASE_URL, clean).apply();
    }

    public String getServerUrl() {
        String h = getHost();
        if (TextUtils.isEmpty(h)) return "";
        int p = getPort();
        return p == 443 ? h : (h + ":" + p);
    }

    public String getHost() {
        return sp.getString(K_HOST, "");
    }

    public int getPort() {
        return sp.getInt(K_PORT, 443);
    }

    public String getTokenHex() {
        return sp.getString(K_TOKEN, "");
    }

    public String getClientId() {
        return sp.getString(K_CLIENT_ID, "");
    }

    public boolean isSmsFallbackEnabled() {
        return sp.getBoolean(K_SMS_FALLBACK, true);
    }

    public void setSmsFallbackEnabled(boolean on) {
        sp.edit().putBoolean(K_SMS_FALLBACK, on).apply();
    }

    /**
     * Whether outgoing messages may go over iMessage or RCS at all ("Send with iMessage" or "Send
     * with RCS" on). When both are off, everything is sent as SMS/MMS and the phone never asks
     * whether a contact is on iMessage or RCS; receiving is unaffected.
     */
    public boolean isSendEnabled() {
        return isIMessageSendEnabled() || isRcsSendEnabled();
    }

    /** "Send with iMessage". */
    public boolean isIMessageSendEnabled() {
        return sp.getBoolean(K_SEND, true);
    }

    public void setIMessageSendEnabled(boolean on) {
        SharedPreferences.Editor e = sp.edit();
        // An unset "Send with RCS" follows the legacy shared switch (K_SEND). Pin it to its
        // current value first, or turning iMessage off would silently turn RCS off too.
        if (!sp.contains(K_SEND_RCS)) e.putBoolean(K_SEND_RCS, isRcsSendEnabled());
        e.putBoolean(K_SEND, on).apply();
    }

    /**
     * "Send with RCS". Before the two were split, one switch ("send_imessage") covered both, so an
     * unset value follows it.
     */
    public boolean isRcsSendEnabled() {
        return sp.contains(K_SEND_RCS) ? sp.getBoolean(K_SEND_RCS, true) : sp.getBoolean(K_SEND, true);
    }

    public void setRcsSendEnabled(boolean on) {
        sp.edit().putBoolean(K_SEND_RCS, on).apply();
    }

    /**
     * Whether the connection runs as a foreground service with its ongoing notification. Off by
     * default: the module's service.sh puts Messages on the Doze whitelist instead.
     */
    public boolean isConnectionNotificationShown() {
        return sp.getBoolean(K_NOTIFICATION, false);
    }

    public void setConnectionNotificationShown(boolean on) {
        sp.edit().putBoolean(K_NOTIFICATION, on).apply();
    }

    /**
     * Saves a successful bridge server pairing. Clears only the previous server's push state,
     * preserving any Direct on-device mode settings (e.g. Direct RCS alongside Server iMessage).
     */
    public void savePairing(String host, int port, String clientId, String tokenHex) {
        int imMode = getIMessageMode();
        int rcsMode = getRcsMode();
        boolean sameBridge = isServerPaired() && host.equalsIgnoreCase(getHost()) && port == getPort();
        clearServerStateOnly();

        SharedPreferences.Editor e = rememberLegacyIMessageSetup(sp.edit());
        if (!sameBridge) e.putBoolean(K_IMESSAGE_SETUP_SERVER, false);
        e.putBoolean(K_CONFIGURED, true)
                .putBoolean(K_ENABLED, true)
                .putString(K_HOST, host.trim())
                .putInt(K_PORT, port)
                .putString(K_CLIENT_ID, clientId)
                .putString(K_TOKEN, tokenHex)
                .putInt(K_IMESSAGE_MODE, imMode)
                .putInt(K_RCS_MODE, rcsMode)
                .commit();
    }

    /** Disconnects and forgets only the bridge server while preserving Direct mode preferences. */
    public void clearServerPairing() {
        SharedPreferences.Editor e = rememberLegacyIMessageSetup(sp.edit())
                .putBoolean(K_IMESSAGE_SETUP_SERVER, false)
                .putBoolean(K_CONFIGURED, false)
                .putBoolean(K_ENABLED, false)
                .remove(K_HOST)
                .remove(K_PORT)
                .remove(K_CLIENT_ID)
                .remove(K_TOKEN);
        if (getIMessageMode() == MODE_SERVER) {
            e.putInt(K_IMESSAGE_MODE, MODE_OFF);
        }
        if (getRcsMode() == MODE_SERVER) {
            e.putInt(K_RCS_MODE, MODE_OFF);
        }
        e.commit();
        clearServerStateOnly();
    }

    private void clearServerStateOnly() {
        capCache.clear();
        capRcsCache.clear();
        capsSp.edit().clear().commit();
        capsRcsSp.edit().clear().commit();
        guidsSp.edit().clear().commit();
        dedupeSp.edit().clear().commit();
        synchronized (dedupeLock) {
            if (recentIds != null) recentIds.clear();
            appleIdToUri.clear();
        }
        File st = stateFile();
        if (st.exists()) st.delete();
    }

    public void clearAll() {
        sp.edit().clear().commit();
        clearServerStateOnly();
    }

    public File stateFile() {
        return WaveMmFiles.get(ctx.getFilesDir(), "mm.state", "imsg.state");
    }

    // -----------------------------------------------------------------------------------------
    // Handles

    public void setHandles(List<String> handles, String preferred) {
        StringBuilder sb = new StringBuilder();
        if (handles != null) {
            for (String h : handles) {
                if (TextUtils.isEmpty(h)) continue;
                if (sb.length() > 0) sb.append('\n');
                sb.append(h.trim());
            }
        }
        sp.edit()
                .putString(K_HANDLES, sb.toString())
                .putString(K_PREFERRED, preferred == null ? "" : preferred.trim())
                .apply();
        cachedHandles = null;
    }

    public List<String> getHandles() {
        List<String> cached = cachedHandles;
        if (cached != null) return cached;
        String raw = sp.getString(K_HANDLES, "");
        if (TextUtils.isEmpty(raw)) {
            cachedHandles = Collections.emptyList();
            return cachedHandles;
        }
        String[] parts = raw.split("\n");
        List<String> out = new ArrayList<String>(parts.length);
        for (String p : parts) {
            String t = p.trim();
            if (!t.isEmpty()) out.add(t);
        }
        List<String> result = Collections.unmodifiableList(out);
        cachedHandles = result;
        return result;
    }

    public String getPreferredHandle() {
        String pref = sp.getString(K_PREFERRED, "");
        if (!TextUtils.isEmpty(pref)) return pref;
        List<String> list = getHandles();
        return list.isEmpty() ? null : list.get(0);
    }

    public String formatHandlesSummary() {
        List<String> list = getHandles();
        if (list.isEmpty()) return "None reported yet";
        StringBuilder sb = new StringBuilder();
        for (String h : list) {
            if (sb.length() > 0) sb.append(", ");
            sb.append(stripHandlePrefix(h));
        }
        return sb.toString();
    }

    // -----------------------------------------------------------------------------------------
    // Capability cache
    //
    // FEAT(rcs): a contact's iMessage and RCS reachability are kept apart, since a contact can be
    // on both. getCapability() turns them into the route a send takes now, with "Send with
    // iMessage" and "Send with RCS": iMessage first, RCS when iMessage can't take it, else SMS/MMS.

    /** What the host knows about the live connections, to prefer RCS while iMessage's is down. */
    public interface Availability {
        boolean isIMessageUp();

        boolean isRcsUp();
    }

    private static volatile Availability sAvailability;

    public static void setAvailability(Availability a) {
        sAvailability = a;
    }

    static final int ROUTE_NONE = 0;
    static final int ROUTE_IMESSAGE = 1;
    static final int ROUTE_IMESSAGE_TRY = 2;
    static final int ROUTE_RCS = 3;
    static final int ROUTE_RCS_TRY = 4;

    /** Whether sends may use iMessage ({@code rcs} false) or RCS now: its switch is on and it is set up. */
    public boolean isServiceSendEnabled(boolean rcs) {
        if (!rcs) return isIMessageSendEnabled() && isIMessageActive();
        return isRcsSendEnabled() && isRcsActive() && (isRcsServer() || WaveRcsAcsClient.isConfigured(ctx));
    }

    /** Whether a send to {@code target} could still be tried over RCS (not known to be off RCS). */
    public boolean canTryRcs(String target) {
        return !TextUtils.isEmpty(target) && !target.startsWith("mailto:") && isServiceSendEnabled(true)
                && getRcsCapability(target) != CAP_UNREGISTERED;
    }

    private int route(String target) {
        if (TextUtils.isEmpty(target)) return ROUTE_NONE;
        boolean imOn = isServiceSendEnabled(false);
        boolean rcsOn = !target.startsWith("mailto:") && isServiceSendEnabled(true);
        int im = imOn ? getIMessageCapability(target) : CAP_UNREGISTERED;
        int rcs = rcsOn ? getRcsCapability(target) : CAP_UNREGISTERED;
        Availability a = sAvailability;
        boolean imDownRcsUp = a != null && !a.isIMessageUp() && a.isRcsUp();
        return decideRoute(im, rcs, imDownRcsUp);
    }

    /**
     * The route for a contact whose iMessage capability is {@code im} and RCS capability {@code rcs}
     * (CAP_UNREGISTERED for a service whose send switch is off): iMessage when the contact has it,
     * unless iMessage is down while RCS is up; then RCS; then a try of whichever isn't ruled out
     * (iMessage first); else SMS/MMS. Pure, for tests.
     */
    static int decideRoute(int im, int rcs, boolean imDownRcsUp) {
        if (im == CAP_REGISTERED) {
            return (rcs == CAP_RCS && imDownRcsUp) ? ROUTE_RCS : ROUTE_IMESSAGE;
        }
        if (rcs == CAP_RCS) return ROUTE_RCS;
        if (im == CAP_UNKNOWN) {
            return (rcs == CAP_UNKNOWN && imDownRcsUp) ? ROUTE_RCS_TRY : ROUTE_IMESSAGE_TRY;
        }
        if (rcs == CAP_UNKNOWN) return ROUTE_RCS_TRY;
        return ROUTE_NONE;
    }

    /**
     * The route a send to {@code normalizedTarget} takes now: CAP_REGISTERED (iMessage), CAP_RCS,
     * CAP_UNKNOWN (not known yet: try the bridge, see {@link #routesOverRcs}) or CAP_UNREGISTERED
     * (SMS/MMS).
     */
    public int getCapability(String normalizedTarget) {
        switch (route(normalizedTarget)) {
            case ROUTE_IMESSAGE:
                return CAP_REGISTERED;
            case ROUTE_RCS:
                return CAP_RCS;
            case ROUTE_NONE:
                return CAP_UNREGISTERED;
            default:
                return CAP_UNKNOWN;
        }
    }

    /** True when a send to {@code normalizedTarget} goes (or is tried) over RCS rather than iMessage. */
    public boolean routesOverRcs(String normalizedTarget) {
        int r = route(normalizedTarget);
        return r == ROUTE_RCS || r == ROUTE_RCS_TRY;
    }

    /** Whether the contact is on iMessage: CAP_UNKNOWN, CAP_REGISTERED or CAP_UNREGISTERED. */
    public int getIMessageCapability(String normalizedTarget) {
        int v = readCap(capCache, capsSp, normalizedTarget, false);
        return v == CAP_RCS ? CAP_UNKNOWN : v; // a value from before the split: RCS, iMessage unknown
    }

    /** Whether the contact is on RCS: CAP_UNKNOWN, CAP_RCS or CAP_UNREGISTERED. */
    public int getRcsCapability(String normalizedTarget) {
        int v = readCap(capRcsCache, capsRcsSp, normalizedTarget, true);
        if (v == CAP_UNKNOWN && readCap(capCache, capsSp, normalizedTarget, false) == CAP_RCS) return CAP_RCS;
        return v == CAP_RCS || v == CAP_UNREGISTERED ? v : CAP_UNKNOWN;
    }

    public static boolean isRcsId(String id) {
        return id != null && id.startsWith("rcs:");
    }

    static long capabilityTtlMs(int val, boolean everRegistered) {
        if (val == CAP_REGISTERED) return CAP_REGISTERED_TTL_MS;
        return everRegistered ? CAP_FORMERLY_REGISTERED_UNREG_TTL_MS : CAP_UNREGISTERED_TTL_MS;
    }

    /**
     * The entry for {@code key}, packed as (timestamp << 3) | PACK_EVER_REGISTERED | value, or 0 if
     * none. Stored as "val:ts", or "val:ts:1" once the contact has been seen on iMessage.
     */
    private static long loadCapabilityPacked(java.util.concurrent.ConcurrentHashMap<String, Long> cache,
                                             SharedPreferences store, String key) {
        Long packed = cache.get(key);
        if (packed != null) return packed;
        String raw = store.getString(key, null);
        if (raw == null) {
            cache.put(key, 0L);
            return 0L;
        }
        int colon = raw.indexOf(':');
        if (colon <= 0) return 0L;
        try {
            int val = Integer.parseInt(raw.substring(0, colon));
            int second = raw.indexOf(':', colon + 1);
            long ts = Long.parseLong(second > 0 ? raw.substring(colon + 1, second) : raw.substring(colon + 1));
            boolean everReg = val == CAP_REGISTERED
                    || (second > 0 && "1".equals(raw.substring(second + 1)));
            long p = (ts << 3) | (everReg ? PACK_EVER_REGISTERED : 0L) | (val & 0x3L);
            cache.put(key, p);
            return p;
        } catch (NumberFormatException e) {
            return 0L;
        }
    }

    private static int readCap(java.util.concurrent.ConcurrentHashMap<String, Long> cache, SharedPreferences store,
                               String normalizedTarget, boolean rcsStore) {
        if (TextUtils.isEmpty(normalizedTarget)) return CAP_UNKNOWN;
        String key = normalizedTarget.toLowerCase(Locale.ROOT);
        long p = loadCapabilityPacked(cache, store, key);
        int val = (int) (p & 0x3L);
        if (val == CAP_UNKNOWN) return CAP_UNKNOWN;
        boolean everReg = (p & PACK_EVER_REGISTERED) != 0L;
        long ts = p >>> 3;
        long now = System.currentTimeMillis();
        // RCS answers (either way) keep the one-day lifetime; iMessage's follow capabilityTtlMs.
        long ttl = (rcsStore || val == CAP_RCS) ? CAP_RCS_TTL_MS : capabilityTtlMs(val, everReg);
        // Handle 1970 clock safely: only expire if now >= ts and elapsed > TTL.
        if (now >= ts && (now - ts) > ttl) {
            cache.put(key, everReg ? PACK_EVER_REGISTERED : 0L);
            return CAP_UNKNOWN;
        }
        return val;
    }

    /** True if this handle has ever been confirmed as registered on iMessage. */
    public boolean wasEverRegistered(String normalizedTarget) {
        if (TextUtils.isEmpty(normalizedTarget)) return false;
        long p = loadCapabilityPacked(capCache, capsSp, normalizedTarget.toLowerCase(Locale.ROOT));
        return (p & PACK_EVER_REGISTERED) != 0L;
    }

    private static void writeCap(java.util.concurrent.ConcurrentHashMap<String, Long> cache, SharedPreferences store,
                                 String normalizedTarget, int val) {
        if (TextUtils.isEmpty(normalizedTarget)) return;
        String key = normalizedTarget.toLowerCase(Locale.ROOT);
        boolean everReg = val == CAP_REGISTERED
                || (loadCapabilityPacked(cache, store, key) & PACK_EVER_REGISTERED) != 0L;
        long now = System.currentTimeMillis();
        cache.put(key, (now << 3) | (everReg ? PACK_EVER_REGISTERED : 0L) | (val & 0x3L));
        store.edit().putString(key, everReg ? (val + ":" + now + ":1") : (val + ":" + now)).apply();
    }

    /** Records whether the contact is on iMessage. */
    public void setCapability(String normalizedTarget, boolean registered) {
        setIMessageCapability(normalizedTarget, registered ? CAP_REGISTERED : CAP_UNREGISTERED);
    }

    /** CAP_RCS records the contact as on RCS; CAP_REGISTERED/CAP_UNREGISTERED, on iMessage or not. */
    public void setCapabilityValue(String normalizedTarget, int val) {
        if (val == CAP_RCS) {
            setRcsCapability(normalizedTarget, true);
        } else {
            setIMessageCapability(normalizedTarget, val);
        }
    }

    private void setIMessageCapability(String normalizedTarget, int val) {
        // Keep an RCS value from before the split before overwriting it with iMessage's.
        if (readCap(capCache, capsSp, normalizedTarget, false) == CAP_RCS
                && readCap(capRcsCache, capsRcsSp, normalizedTarget, true) == CAP_UNKNOWN) {
            writeCap(capRcsCache, capsRcsSp, normalizedTarget, CAP_RCS);
        }
        writeCap(capCache, capsSp, normalizedTarget, val);
    }

    /** Records whether the contact is on RCS. */
    public void setRcsCapability(String normalizedTarget, boolean onRcs) {
        writeCap(capRcsCache, capsRcsSp, normalizedTarget, onRcs ? CAP_RCS : CAP_UNREGISTERED);
    }

    /** Forgets a cached RCS answer when the bridge cannot determine reachability. */
    public void clearRcsCapability(String normalizedTarget) {
        if (TextUtils.isEmpty(normalizedTarget)) return;
        String key = normalizedTarget.toLowerCase(Locale.ROOT);
        capRcsCache.remove(key);
        capsRcsSp.edit().remove(key).apply();
    }

    /** A message with id (or send GUID) {@code id} went to or came from the contact: mark that service. */
    public void markReachable(String normalizedTarget, String id) {
        if (isRcsId(id)) {
            setRcsCapability(normalizedTarget, true);
        } else {
            setCapability(normalizedTarget, true);
        }
    }

    /** A send over iMessage ({@code viaRcs} false) or RCS said the contact isn't on it. */
    public void markNotRegistered(String normalizedTarget, boolean viaRcs) {
        if (viaRcs) {
            setRcsCapability(normalizedTarget, false);
        } else {
            setCapability(normalizedTarget, false);
        }
    }

    /** Forgets cached RCS answers so contacts are rechecked after RCS setup/reconnect. */
    public void clearRcsCapabilities() {
        capRcsCache.clear();
        capsRcsSp.edit().clear().apply();
    }

    /** Forgets all iMessage and RCS capability answers. */
    public void clearCapabilities() {
        capCache.clear();
        capRcsCache.clear();
        capsSp.edit().clear().apply();
        capsRcsSp.edit().clear().apply();
    }

    // -----------------------------------------------------------------------------------------
    // Conversation sender_guid tracking

    public String getSenderGuid(String conversationKey) {
        if (TextUtils.isEmpty(conversationKey)) return null;
        String g = guidsSp.getString(conversationKey.toLowerCase(Locale.ROOT), null);
        return TextUtils.isEmpty(g) ? null : g;
    }

    public void setSenderGuid(String conversationKey, String senderGuid) {
        if (TextUtils.isEmpty(conversationKey) || TextUtils.isEmpty(senderGuid)) return;
        guidsSp.edit().putString(conversationKey.toLowerCase(Locale.ROOT), senderGuid).apply();
    }

    public static String conversationKeyForTargets(List<String> normalizedTargets) {
        if (normalizedTargets == null || normalizedTargets.isEmpty()) return "";
        List<String> sorted = new ArrayList<String>(normalizedTargets.size());
        for (String t : normalizedTargets) {
            if (!TextUtils.isEmpty(t)) sorted.add(t.toLowerCase(Locale.ROOT));
        }
        Collections.sort(sorted);
        StringBuilder sb = new StringBuilder();
        for (String s : sorted) {
            if (sb.length() > 0) sb.append(',');
            sb.append(s);
        }
        return sb.toString();
    }

    // -----------------------------------------------------------------------------------------
    // Deduplication and sent message tracking

    public boolean markAppleMsgIdSeen(String appleMsgId) {
        if (TextUtils.isEmpty(appleMsgId)) return true;
        synchronized (dedupeLock) {
            ensureDedupeLoadedLocked();
            if (recentIds.contains(appleMsgId)) {
                return false;
            }
            recentIds.add(appleMsgId);
            while (recentIds.size() > MAX_DEDUPE_IDS) {
                String first = recentIds.iterator().next();
                recentIds.remove(first);
            }
            persistDedupeLocked();
            return true;
        }
    }

    /** True if this id was already stored or sent (doesn't mark it). */
    public boolean isAppleMsgIdSeen(String appleMsgId) {
        if (TextUtils.isEmpty(appleMsgId)) return false;
        synchronized (dedupeLock) {
            ensureDedupeLoadedLocked();
            return recentIds.contains(appleMsgId);
        }
    }

    public void recordSentAppleMsgId(String appleMsgId, Uri uri) {
        if (TextUtils.isEmpty(appleMsgId)) return;
        markAppleMsgIdSeen(appleMsgId);
        if (uri != null) {
            synchronized (dedupeLock) {
                appleIdToUri.put(appleMsgId, uri.toString());
            }
        }
    }

    public Uri getSentUriForAppleMsgId(String appleMsgId) {
        if (TextUtils.isEmpty(appleMsgId)) return null;
        synchronized (dedupeLock) {
            String u = appleIdToUri.get(appleMsgId);
            return u == null ? null : Uri.parse(u);
        }
    }

    private void ensureDedupeLoadedLocked() {
        if (recentIds != null) return;
        recentIds = new LinkedHashSet<String>();
        String raw = dedupeSp.getString("ids", "");
        if (!TextUtils.isEmpty(raw)) {
            for (String line : raw.split("\n")) {
                if (!line.isEmpty()) recentIds.add(line);
            }
        }
    }

    private void persistDedupeLocked() {
        StringBuilder sb = new StringBuilder();
        for (String id : recentIds) {
            if (sb.length() > 0) sb.append('\n');
            sb.append(id);
        }
        dedupeSp.edit().putString("ids", sb.toString()).apply();
    }

    // -----------------------------------------------------------------------------------------
    // Address & handle normalization

    public static String stripHandlePrefix(String handle) {
        if (handle == null) return "";
        String s = handle.trim();
        if (s.regionMatches(true, 0, "tel:", 0, 4)) {
            return s.substring(4).trim();
        }
        if (s.regionMatches(true, 0, "mailto:", 0, 7)) {
            return s.substring(7).trim();
        }
        return s;
    }

    public static String toIMessageTarget(Context c, String rawAddress) {
        if (rawAddress == null) return null;
        String s = rawAddress.trim();
        if (s.isEmpty()) return null;
        int slash = s.indexOf("/TYPE=");
        if (slash >= 0) s = s.substring(0, slash).trim();
        String target;
        if (s.regionMatches(true, 0, "tel:", 0, 4)) {
            String num = toE164(c, s.substring(4));
            target = num == null ? null : ("tel:" + num);
        } else if (s.regionMatches(true, 0, "mailto:", 0, 7)) {
            String em = s.substring(7).trim().toLowerCase(Locale.ROOT);
            target = em.contains("@") ? ("mailto:" + em) : null;
        } else if (s.indexOf('@') > 0) {
            target = "mailto:" + s.toLowerCase(Locale.ROOT);
        } else {
            String num = toE164(c, s);
            target = num == null ? null : ("tel:" + num);
        }
        return isQueryableIMessageTarget(target) ? target : null;
    }

    /**
     * Rejects handles that can never be personal iMessage accounts (short codes, NANP toll-free
     * prefixes, invalid NANP area codes starting with 0/1, malformed emails) so we never waste
     * Apple IDS lookups on them.
     */
    public static boolean isQueryableIMessageTarget(String target) {
        if (target == null || target.isEmpty()) return false;
        if (target.startsWith("mailto:")) {
            int at = target.indexOf('@', 7);
            if (at <= 7 || target.indexOf('@', at + 1) >= 0) return false;
            int dot = target.indexOf('.', at + 1);
            return dot > at + 1 && dot < target.length() - 1;
        }
        if (!target.startsWith("tel:+")) return false;
        String digits = target.substring(5);
        int len = digits.length();
        if (len < 7 || len > 15) return false;
        for (int i = 0; i < len; i++) {
            char ch = digits.charAt(i);
            if (ch < '0' || ch > '9') return false;
        }
        if (len == 11 && digits.charAt(0) == '1') {
            char npa0 = digits.charAt(1);
            if (npa0 == '0' || npa0 == '1') return false;
            String npa = digits.substring(1, 4);
            if ("800".equals(npa) || "833".equals(npa) || "844".equals(npa) || "855".equals(npa)
                    || "866".equals(npa) || "877".equals(npa) || "888".equals(npa)) {
                return false;
            }
        }
        return true;
    }

    public static String toE164(Context c, String n) {
        if (n == null) return null;
        String s = PhoneNumberUtils.stripSeparators(n.trim());
        if (TextUtils.isEmpty(s)) return null;
        if (s.startsWith("+")) {
            return s.length() > 4 && TextUtils.isDigitsOnly(s.substring(1)) ? s : null;
        }
        if (!TextUtils.isDigitsOnly(s)) return null;
        // Short codes (<= 6 digits) are never iMessage targets.
        if (s.length() <= 6) return null;
        String iso = countryIso(c);
        if ("US".equals(iso) || "CA".equals(iso)) {
            if (s.length() == 10) return "+1" + s;
            if (s.length() == 11 && s.charAt(0) == '1') return "+" + s;
        }
        String formatted = PhoneNumberUtils.formatNumberToE164(s, iso);
        if (!TextUtils.isEmpty(formatted)) return formatted;
        if (s.length() >= 10) return "+" + s;
        return null;
    }

    private static String countryIso(Context c) {
        String cached = sCachedCountryIso;
        if (cached != null) return cached;
        try {
            TelephonyManager tm = (TelephonyManager) c.getSystemService(Context.TELEPHONY_SERVICE);
            if (tm != null) {
                String iso = tm.getSimCountryIso();
                if (TextUtils.isEmpty(iso)) iso = tm.getNetworkCountryIso();
                if (!TextUtils.isEmpty(iso)) {
                    String up = iso.toUpperCase(Locale.ROOT);
                    sCachedCountryIso = up;
                    return up;
                }
            }
        } catch (Throwable ignored) {
        }
        String l = Locale.getDefault().getCountry();
        String fallback = TextUtils.isEmpty(l) ? "US" : l.toUpperCase(Locale.ROOT);
        sCachedCountryIso = fallback;
        return fallback;
    }

    public static boolean isOwnHandle(String handle, List<String> myHandles) {
        if (TextUtils.isEmpty(handle) || myHandles == null || myHandles.isEmpty()) return false;
        String stripped = stripHandlePrefix(handle);
        for (String mine : myHandles) {
            if (TextUtils.isEmpty(mine)) continue;
            if (handle.equalsIgnoreCase(mine)) return true;
            String mineStripped = stripHandlePrefix(mine);
            if (stripped.equalsIgnoreCase(mineStripped)) return true;
            if (stripped.indexOf('@') < 0 && mineStripped.indexOf('@') < 0
                    && PhoneNumberUtils.compare(stripped, mineStripped)) {
                return true;
            }
        }
        return false;
    }

    // -----------------------------------------------------------------------------------------
    // Server address parser (used by the pairing screen)

    public static final class ServerAddress {
        public final String host;
        public final int port;

        ServerAddress(String host, int port) {
            this.host = host;
            this.port = port;
        }
    }

    /**
     * Parses a typed server address: {@code mm.example.com}, {@code mm.example.com:8443} or
     * {@code https://mm.example.com}. Returns null if invalid.
     */
    public static ServerAddress parseServerInput(String rawInput) {
        if (rawInput == null) return null;
        String rest = rawInput.trim();
        int schemeIdx = rest.indexOf("://");
        if (schemeIdx > 0) rest = rest.substring(schemeIdx + 3);
        int slashIdx = rest.indexOf('/');
        if (slashIdx >= 0) rest = rest.substring(0, slashIdx);
        rest = rest.trim();
        if (rest.isEmpty()) return null;

        String host = rest;
        int port = 443;
        int colon = rest.lastIndexOf(':');
        if (colon > 0 && rest.indexOf(':') == colon) {
            host = rest.substring(0, colon).trim();
            try {
                port = Integer.parseInt(rest.substring(colon + 1).trim());
            } catch (NumberFormatException e) {
                return null;
            }
            if (port < 1 || port > 65535) return null;
        }
        if (host.isEmpty() || host.contains(" ") || host.indexOf(':') >= 0) return null;
        return new ServerAddress(host.toLowerCase(Locale.ROOT), port);
    }

    // -----------------------------------------------------------------------------------------
    // Sends whose result we're still waiting for, kept across process restarts

    private static final String PREFS_PENDING = "wave_imessage_pending";
    private static final int MAX_PENDING = 64;

    /**
     * A message handed to the server whose SEND_RESULT we haven't handled yet. Its waiter lives in
     * memory only, so after the process dies this record is what lets a result that comes later
     * still mark the SMS sent (or failed), and lets stock MMS's retry wait for the earlier send
     * instead of sending it a second time.
     */
    public static final class PendingSend {
        public final String id;
        /** "sms" or "mms". */
        public final String kind;
        /** Process that sent it (see WaveMmSend.SESSION). */
        public final String session;
        public final Uri uri;
        public final long createdMs;
        /** Result that came with no waiter: "ok:&lt;apple id&gt;", "err:&lt;message&gt;", or null. */
        public final String result;

        PendingSend(String id, String kind, String session, Uri uri, long createdMs, String result) {
            this.id = id;
            this.kind = kind;
            this.session = session;
            this.uri = uri;
            this.createdMs = createdMs;
            this.result = result;
        }

        String encode() {
            return kind + "\t" + session + "\t" + uri + "\t" + createdMs + "\t" + (result == null ? "" : result);
        }

        static PendingSend decode(String id, String raw) {
            if (raw == null) return null;
            String[] f = raw.split("\t", 5);
            if (f.length < 4) return null;
            try {
                return new PendingSend(id, f[0], f[1], Uri.parse(f[2]), Long.parseLong(f[3]),
                        f.length > 4 && !f[4].isEmpty() ? f[4] : null);
            } catch (NumberFormatException e) {
                return null;
            }
        }
    }

    private SharedPreferences pendingSp() {
        return ctx.getSharedPreferences(PREFS_PENDING, Context.MODE_PRIVATE);
    }

    /** Records a send (synchronously: it must survive the process dying right after). */
    public synchronized void putPendingSend(String id, String kind, String session, Uri uri) {
        if (TextUtils.isEmpty(id) || uri == null) return;
        SharedPreferences p = pendingSp();
        SharedPreferences.Editor e = p.edit();
        Map<String, ?> all = p.getAll();
        if (all.size() >= MAX_PENDING) {
            // Drop the oldest; a result that old isn't coming.
            String oldest = null;
            long oldestMs = Long.MAX_VALUE;
            for (Map.Entry<String, ?> en : all.entrySet()) {
                PendingSend ps = PendingSend.decode(en.getKey(), String.valueOf(en.getValue()));
                long ms = ps == null ? 0L : ps.createdMs;
                if (ms < oldestMs) {
                    oldestMs = ms;
                    oldest = en.getKey();
                }
            }
            if (oldest != null) e.remove(oldest);
        }
        e.putString(id, new PendingSend(id, kind, session, uri, System.currentTimeMillis(), null).encode());
        e.commit();
    }

    public synchronized PendingSend getPendingSend(String id) {
        if (TextUtils.isEmpty(id)) return null;
        return PendingSend.decode(id, pendingSp().getString(id, null));
    }

    /** The newest pending send of {@code uri}, or null. */
    public synchronized PendingSend pendingSendForUri(Uri uri) {
        if (uri == null) return null;
        PendingSend best = null;
        for (Map.Entry<String, ?> en : pendingSp().getAll().entrySet()) {
            PendingSend ps = PendingSend.decode(en.getKey(), String.valueOf(en.getValue()));
            if (ps != null && sameRow(uri, ps.uri) && (best == null || ps.createdMs > best.createdMs)) best = ps;
        }
        return best;
    }

    /** content://mms/5 and content://mms/outbox/5 are the same message. */
    static boolean sameRow(Uri a, Uri b) {
        if (a == null || b == null) return false;
        return a.equals(b) || (TextUtils.equals(a.getAuthority(), b.getAuthority())
                && TextUtils.equals(a.getLastPathSegment(), b.getLastPathSegment()));
    }

    public synchronized List<PendingSend> pendingSends() {
        List<PendingSend> out = new ArrayList<PendingSend>();
        for (Map.Entry<String, ?> en : pendingSp().getAll().entrySet()) {
            PendingSend ps = PendingSend.decode(en.getKey(), String.valueOf(en.getValue()));
            if (ps != null) out.add(ps);
        }
        return out;
    }

    public synchronized void setPendingSendResult(String id, String result) {
        PendingSend ps = getPendingSend(id);
        if (ps == null) return;
        pendingSp().edit().putString(id,
                new PendingSend(id, ps.kind, ps.session, ps.uri, ps.createdMs, result).encode()).commit();
    }

    public synchronized void removePendingSend(String id) {
        if (TextUtils.isEmpty(id)) return;
        SharedPreferences p = pendingSp();
        if (p.contains(id)) p.edit().remove(id).apply();
    }
}
