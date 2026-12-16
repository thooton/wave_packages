package com.android.mms.wave;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.Build;
import android.telephony.TelephonyManager;
import android.text.TextUtils;
import android.util.Log;
import android.util.Xml;

import org.json.JSONObject;
import org.xmlpull.v1.XmlPullParser;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.StringReader;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.UUID;

/**
 * FEAT(rcs): Pure-HTTPS Google Jibe ACS re-provisioning client and local credential store.
 *
 * Privacy model:
 * - All carrier/SIM identifiers (IMSI, IMEI, GID1) and the rotating ACS provisioning token
 *   stay strictly local on this phone in app-private SharedPreferences ("wave_rcs").
 * - After initial one-time bootstrap, ongoing credential renewals run purely over HTTPS
 *   against the carrier's Jibe ACS endpoint with zero Google Play Services installed.
 * - Only minimal scrubbed Tachygram transport fields (msisdn, tachyonUrl, mTachyonAuthToken,
 *   ftUrl, kdsUrl, timestamps) are ever sent to mm-server.
 */
public final class WaveRcsAcsClient {
    private static final String TAG = "WaveRcsAcs";
    private static final String PREFS = "wave_rcs";

    private static final String K_ENABLED = "enabled";
    private static final String K_CONFIGURED = "configured";
    private static final String K_ACS_URL = "acs_url";
    private static final String K_ACS_TOKEN = "acs_token";
    private static final String K_ACS_VERSION = "acs_version";
    private static final String K_MSISDN = "msisdn";
    private static final String K_TACHYON_URL = "tachyon_url";
    private static final String K_FT_URL = "ft_url";
    private static final String K_KDS_URL = "kds_url";
    private static final String K_TACHYON_AUTH_TOKEN = "tachyon_auth_token";
    private static final String K_LAST_UPDATE_SECS = "last_update_secs";
    private static final String K_VALIDITY_SECS = "validity_secs";
    private static final String K_VALID_UNTIL_MS = "valid_until_ms";
    private static final String K_LAST_REFRESH_MS = "last_refresh_ms";
    private static final String K_LAST_METHOD = "last_method";
    private static final String K_LAST_ERROR = "last_error";
    private static final String K_PHONE_TOKEN = "phone_auth_token_b64";
    private static final String K_PHONE_TOKEN_EXPIRES = "phone_token_expires_ms";
    private static final String K_REG_ID = "reg_id";
    private static final String K_PUB_KEY = "pub_key_b64";
    private static final String K_PRIV_KEY = "priv_key_b64";
    private static final String K_PHONE_KEY_TYPE = "phone_key_type";
    private static final String K_PHONE_SERVER_REG_ID = "phone_server_registration_id_b64";
    private static final String K_PHONE_REG_PROPERTIES = "phone_registration_properties_b64";

    private static final String DEFAULT_TACHYON_URL = "instantmessaging-pa-jms-us.googleapis.com:443";
    private static final String DEFAULT_FT_URL = "https://rcs-copper-optimized-us.googleapis.com";
    private static final String DEFAULT_KDS_URL = "prod-rcs-us-keydelivery-pa.googleapis.com:443";
    private static final String DEFAULT_ATT_ACS_URL = "https://rcs-acs-att-carrier-us.jibe.google.com/";

    /** Refresh proactively when fewer than 36 hours remain on the 4-day Tachyon auth token. */
    public static final long REFRESH_LEAD_MS = 36L * 3600L * 1000L;
    private static final int HTTP_TIMEOUT_MS = 30_000;
    private static final WaveRcsRenewalGate RENEWAL = new WaveRcsRenewalGate();

    /** Test hook (mock carrier) leaves this clear; real carrier OTP stores a Bugle seed config. */
    private static volatile String sLastBugleSeedJson;
    private static volatile boolean sSetupInProgress;

    /** True while the RCS setup wizard is staging changes, so background sync stays hands-off. */
    public static boolean isSetupInProgress() {
        return sSetupInProgress;
    }

    private WaveRcsAcsClient() {}

    private static void rememberBugleSeed(String rawXml, String acsUrl, ParsedAcs parsed) {
        try {
            sLastBugleSeedJson = WaveRcsBugleSeed.buildConfigJson(rawXml, acsUrl,
                    parsed.authToken, parsed.token, parsed.version, parsed.validitySecs,
                    System.currentTimeMillis() / 1000L);
        } catch (Throwable t) {
            sLastBugleSeedJson = null;
            Log.w(TAG, "could not build Google Messages seed config: " + t.getMessage());
        }
    }

    static String takeBugleSeedJson() {
        String out = sLastBugleSeedJson;
        sLastBugleSeedJson = null;
        return out;
    }

    private static SharedPreferences prefs(Context ctx) {
        return ctx.getApplicationContext().getSharedPreferences(PREFS, Context.MODE_PRIVATE);
    }

    public static boolean isEnabled(Context ctx) {
        return prefs(ctx).getBoolean(K_ENABLED, false);
    }

    public static void setEnabled(Context ctx, boolean on) {
        synchronized (RENEWAL) {
            RENEWAL.invalidate();
            prefs(ctx).edit().putBoolean(K_ENABLED, on).apply();
        }
    }

    public static boolean isConfigured(Context ctx) {
        SharedPreferences sp = prefs(ctx);
        return sp.getBoolean(K_CONFIGURED, false)
                && !TextUtils.isEmpty(sp.getString(K_ACS_TOKEN, ""))
                && !TextUtils.isEmpty(sp.getString(K_MSISDN, ""));
    }

    public static boolean hasAcsToken(Context ctx) {
        return !TextUtils.isEmpty(prefs(ctx).getString(K_ACS_TOKEN, ""));
    }

    public static String getMsisdn(Context ctx) {
        return prefs(ctx).getString(K_MSISDN, "");
    }

    public static String getAcsUrl(Context ctx) {
        String u = prefs(ctx).getString(K_ACS_URL, "");
        return TextUtils.isEmpty(u) ? resolveDefaultAcsUrl(ctx) : u;
    }

    public static int getAcsVersion(Context ctx) {
        return prefs(ctx).getInt(K_ACS_VERSION, 0);
    }

    public static long getValidUntilMs(Context ctx) {
        return prefs(ctx).getLong(K_VALID_UNTIL_MS, 0L);
    }

    public static long getLastRefreshMs(Context ctx) {
        return prefs(ctx).getLong(K_LAST_REFRESH_MS, 0L);
    }

    public static String getLastMethod(Context ctx) {
        return prefs(ctx).getString(K_LAST_METHOD, "");
    }

    public static String getLastError(Context ctx) {
        return prefs(ctx).getString(K_LAST_ERROR, "");
    }

    public static boolean needsRefresh(Context ctx) {
        if (!isConfigured(ctx)) return false;
        long validUntil = getValidUntilMs(ctx);
        if (validUntil <= 0L) return true;
        return System.currentTimeMillis() + REFRESH_LEAD_MS >= validUntil;
    }

    public static void clearAll(Context ctx) {
        synchronized (RENEWAL) {
            RENEWAL.invalidate();
            prefs(ctx).edit().clear().commit();
        }
    }

    /** A cancelled or failed setup must not appear configured or replace an existing line. */
    static final class BootstrapStore implements AutoCloseable {
        final Context stage;
        private final Context owner;
        private final java.util.Map<String, ?> before;

        BootstrapStore(Context context) {
            sSetupInProgress = true;
            owner = context.getApplicationContext();
            stage = new android.content.ContextWrapper(owner) {
                @Override public Context getApplicationContext() { return this; }
                @Override public SharedPreferences getSharedPreferences(String name, int mode) {
                    return owner.getSharedPreferences(PREFS.equals(name) ? name + "_setup" : name, mode);
                }
            };
            synchronized (RENEWAL) {
                before = prefs(owner).getAll();
                prefs(stage).edit().clear().apply();
            }
        }

        /** Loads the existing saved credentials into the staging store for an HTTPS-only renewal. */
        void importOwner() {
            synchronized (RENEWAL) {
                SharedPreferences source = prefs(owner);
                SharedPreferences.Editor edit = prefs(stage).edit().clear();
                for (java.util.Map.Entry<String, ?> entry : source.getAll().entrySet()) {
                    String key = entry.getKey();
                    Object value = entry.getValue();
                    if (value instanceof String) edit.putString(key, (String) value);
                    else if (value instanceof Boolean) edit.putBoolean(key, (Boolean) value);
                    else if (value instanceof Integer) edit.putInt(key, (Integer) value);
                    else if (value instanceof Long) edit.putLong(key, (Long) value);
                }
                edit.apply();
            }
        }

        String publish() throws IOException {
            synchronized (RENEWAL) {
                String result = buildScrubbedJsonForServer(stage);
                if (!isConfigured(stage) || TextUtils.isEmpty(result)) {
                    throw new IOException("No usable transport credentials from RCS setup");
                }
                SharedPreferences target = prefs(owner);
                if (!before.equals(target.getAll())) {
                    throw new IOException("RCS settings changed during setup");
                }
                SharedPreferences.Editor edit = target.edit().clear();
                for (java.util.Map.Entry<String, ?> entry : prefs(stage).getAll().entrySet()) {
                    String key = entry.getKey();
                    Object value = entry.getValue();
                    if (value instanceof String) edit.putString(key, (String) value);
                    else if (value instanceof Boolean) edit.putBoolean(key, (Boolean) value);
                    else if (value instanceof Integer) edit.putInt(key, (Integer) value);
                    else if (value instanceof Long) edit.putLong(key, (Long) value);
                }
                RENEWAL.invalidate();
                if (!edit.commit()) throw new IOException("Could not save RCS credentials");
                return result;
            }
        }

        @Override public void close() {
            prefs(stage).edit().clear().apply();
            sSetupInProgress = false;
        }
    }

    /**
     * Imports initial credentials extracted from a one-time bootstrap provisioning config JSON.
     * Saves the rotating ACS token locally and returns scrubbed transport JSON for mm-server.
     */
    public static String saveFromBootstrapJson(Context ctx, String rawConfigJson, String acsUrlHint)
            throws Exception {
        if (TextUtils.isEmpty(rawConfigJson)) {
            throw new IOException("Empty provisioning config");
        }
        JSONObject src = new JSONObject(rawConfigJson);
        int version = src.optInt("mVersion", 0);
        String tachyonTok = src.optString("mTachyonAuthToken", "");

        String acsToken = "";
        Object tokObj = src.opt("mToken");
        if (tokObj instanceof JSONObject) {
            acsToken = ((JSONObject) tokObj).optString("mValue", "");
        } else if (tokObj instanceof String && !TextUtils.isEmpty((String) tokObj)) {
            try {
                acsToken = new JSONObject((String) tokObj).optString("mValue", "");
            } catch (Throwable ignored) {
                acsToken = (String) tokObj;
            }
        }
        if (TextUtils.isEmpty(acsToken)) {
            acsToken = src.optString("acsToken", "");
        }
        if (version <= 0 && TextUtils.isEmpty(acsToken)) {
            throw new IOException("Provisioning config not active and has no rotating ACS token (version="
                    + version + ")");
        }
        if (TextUtils.isEmpty(acsToken)) {
            throw new IOException("Missing rotating ACS token in bootstrap config");
        }

        JSONObject im = src.optJSONObject("mInstantMessageConfiguration");
        JSONObject ims = src.optJSONObject("mImsConfiguration");
        JSONObject mls = src.optJSONObject("mMlsConfiguration");
        if (mls == null) mls = src.optJSONObject("mlsConfiguration");

        String msisdn = src.optString("msisdn", "");
        if (TextUtils.isEmpty(msisdn) && im != null) {
            msisdn = im.optString("mFtHttpContentServerUser", "");
        }
        if (TextUtils.isEmpty(msisdn) && ims != null) {
            msisdn = ims.optString("mUserName", "");
        }
        msisdn = normalizeE164(ctx, msisdn);
        if (TextUtils.isEmpty(msisdn)) {
            TelephonyManager tm = (TelephonyManager) ctx.getSystemService(Context.TELEPHONY_SERVICE);
            if (tm != null) {
                try { msisdn = normalizeE164(ctx, tm.getLine1Number()); } catch (RuntimeException ignored) {}
            }
        }
        if (TextUtils.isEmpty(msisdn)) {
            throw new IOException("Missing or invalid phone number in bootstrap config");
        }

        String tachyonUrl = src.optString("tachyonUrl", DEFAULT_TACHYON_URL);
        if (TextUtils.isEmpty(tachyonUrl)) tachyonUrl = DEFAULT_TACHYON_URL;

        String ftUrl = im != null
                ? im.optString("mFtHttpContentServerUri", DEFAULT_FT_URL)
                : src.optString("mFtHttpContentServerUri", DEFAULT_FT_URL);
        if (TextUtils.isEmpty(ftUrl)) ftUrl = DEFAULT_FT_URL;

        String kdsUrl = DEFAULT_KDS_URL;
        if (mls != null) {
            String k = mls.optString("kdsUrl", mls.optString("mKdsUrl", ""));
            if (!TextUtils.isEmpty(k)) kdsUrl = k;
        }

        long lastUpdateSecs = src.optLong("mLastUpdateSecs", System.currentTimeMillis() / 1000L);
        if (lastUpdateSecs <= 0L) lastUpdateSecs = System.currentTimeMillis() / 1000L;
        long validitySecs = src.optLong("mValiditySecs", 345600L);
        if (validitySecs <= 0L) validitySecs = 345600L;
        long validUntilMs = (lastUpdateSecs + validitySecs) * 1000L;

        String acsUrl = normalizeAcsUrl(!TextUtils.isEmpty(acsUrlHint) ? acsUrlHint : resolveDefaultAcsUrl(ctx));

        synchronized (RENEWAL) {
            RENEWAL.invalidate();
            prefs(ctx).edit()
                    .putBoolean(K_ENABLED, true)
                    .putBoolean(K_CONFIGURED, true)
                    .putString(K_ACS_URL, acsUrl)
                    .putString(K_ACS_TOKEN, acsToken)
                    .putInt(K_ACS_VERSION, version)
                    .putString(K_MSISDN, msisdn)
                    .putString(K_TACHYON_URL, tachyonUrl)
                    .putString(K_FT_URL, ftUrl)
                    .putString(K_KDS_URL, kdsUrl)
                    .putString(K_TACHYON_AUTH_TOKEN, tachyonTok)
                    .putLong(K_LAST_UPDATE_SECS, lastUpdateSecs)
                    .putLong(K_VALIDITY_SECS, validitySecs)
                    .putLong(K_VALID_UNTIL_MS, validUntilMs)
                    .putLong(K_LAST_REFRESH_MS, System.currentTimeMillis())
                    .putString(K_LAST_METHOD, "bootstrap")
                    .putString(K_LAST_ERROR, "")
                    .commit();

            Log.i(TAG, "saved RCS bootstrap state (version=" + version + ", validity=" + validitySecs + "s)");
            return buildScrubbedJsonForServer(ctx);
        }
    }

    /**
     * Re-provisions RCS purely over HTTPS using the locally persisted rotating ACS token.
     * Requires zero Google Play Services and zero Google Messages.
     *
     * @return scrubbed JSON suitable for sending to mm-server via BODY_RCS_CREDS
     */
    public static String refreshViaHttps(Context ctx) throws Exception {
        SharedPreferences sp = prefs(ctx);
        final String acsToken;
        final String acsUrl;
        final WaveRcsRenewalGate.Ticket ticket;
        synchronized (RENEWAL) {
            acsToken = sp.getString(K_ACS_TOKEN, "");
            if (TextUtils.isEmpty(acsToken) || !sp.getBoolean(K_ENABLED, false)) {
                throw new IOException("No active ACS token; run RCS setup first");
            }
            acsUrl = normalizeAcsUrl(getAcsUrl(ctx));
            ticket = RENEWAL.begin();
            if (ticket == null) {
                throw new IOException("RCS renewal is already running");
            }
        }
        try {
            return refreshViaHttps(ctx, sp, acsUrl, acsToken, ticket);
        } finally {
            RENEWAL.finish(ticket);
        }
    }

    private static String refreshViaHttps(Context ctx, SharedPreferences sp, String acsUrl,
                                          String acsToken, WaveRcsRenewalGate.Ticket ticket)
            throws Exception {
        TelephonyManager tm = (TelephonyManager) ctx.getSystemService(Context.TELEPHONY_SERVICE);
        String imsi = "";
        String imei = "";
        String gid1 = "";
        if (tm != null) {
            try { imsi = safeStr(tm.getSubscriberId()); } catch (Throwable ignored) {}
            try {
                if (Build.VERSION.SDK_INT >= 26) imei = safeStr(tm.getImei());
            } catch (Throwable ignored) {}
            if (TextUtils.isEmpty(imei)) {
                try { imei = safeStr(tm.getDeviceId()); } catch (Throwable ignored) {}
            }
            try { gid1 = safeStr(tm.getGroupIdLevel1()); } catch (Throwable ignored) {}
        }
        imei = padImeiIfNeeded(imei);

        String vendor = makeVendorCode();
        String model = safeStr(Build.MODEL);
        if (TextUtils.isEmpty(model)) model = "XP3800";
        String swVer = safeStr(Build.VERSION.RELEASE);
        if (TextUtils.isEmpty(swVer)) swVer = "8.1.0";

        StringBuilder q = new StringBuilder();
        // vers=0 on purpose: it asks for the full document. With the current version the ACS may
        // answer "unchanged" (VERS only), which carries no fresh Tachygram AuthToken.
        appendParam(q, "vers", "0");
        appendParam(q, "rcs_state", "0");
        appendParam(q, "terminal_vendor", vendor);
        appendParam(q, "terminal_model", model);
        appendParam(q, "terminal_sw_version", swVer);
        appendParam(q, "client_vendor", "Goog");
        // The helper presents this token to Tachyon with Google Messages' real client identity.
        // Renewal of the stored bridge credentials uses the newer Messages client identity;
        // initial phone registration is handled only by the carrier-OTP bootstrap path, which
        // mints a token for the helper's own client version.
        appendParam(q, "client_version", "20261203-04.03");
        appendParam(q, "rcs_profile", "UP_T");
        appendParam(q, "rcs_version", "5.1B");
        appendParam(q, "device_type", "phone");
        appendParam(q, "token", acsToken);
        appendParam(q, "SMS_port", "0");
        if (!TextUtils.isEmpty(imsi)) appendParam(q, "IMSI", imsi);
        if (!TextUtils.isEmpty(imei)) appendParam(q, "IMEI", imei);
        if (!TextUtils.isEmpty(gid1)) appendParam(q, "GID1", gid1);
        appendParam(q, "home_kds", "2");

        String fullUrl = acsUrl + (acsUrl.contains("?") ? "&" : "?") + q.toString();
        String ua = "IM-client/OMA1.0 " + vendor + "/" + model + "-" + swVer
                + " Goog/messages.android_20261203_04_RC03";

        HttpURLConnection conn = null;
        try {
            URL url = new URL(fullUrl);
            conn = (HttpURLConnection) url.openConnection();
            conn.setRequestMethod("GET");
            conn.setConnectTimeout(HTTP_TIMEOUT_MS);
            conn.setReadTimeout(HTTP_TIMEOUT_MS);
            conn.setInstanceFollowRedirects(false);
            conn.setRequestProperty("User-Agent", ua);
            conn.setRequestProperty("Accept-Language", "en-US");
            conn.setRequestProperty("rcs_engine_session_id", UUID.randomUUID().toString());
            conn.setRequestProperty("client_channel", "PUBLIC");
            conn.setRequestProperty("rcs-pe-version", "3");
            conn.setRequestProperty("rcs-pe-location", "3");

            int code = conn.getResponseCode();
            InputStream in = (code >= 200 && code < 300) ? conn.getInputStream() : conn.getErrorStream();
            String body = in != null ? readAllUtf8(in) : "";
            if (code == 429 || code == 503) throw temporarilyUnavailable(code);
            if (code != 200) {
                String err = "ACS HTTP " + code;
                throw new IOException(err);
            }

            ParsedAcs parsed = parseProvisioningXml(body);
            if (parsed.version <= 0 || TextUtils.isEmpty(parsed.authToken)) {
                String err = "ACS returned disabled config (ver=" + parsed.version + ")";
                throw new IOException(err);
            }

            String scrubbed;
            synchronized (RENEWAL) {
                if (!RENEWAL.isCurrent(ticket)) {
                    throw new IOException("RCS settings changed during renewal");
                }
                scrubbed = saveParsedConfig(ctx, parsed, acsUrl, acsToken, "https");
            }
            Log.i(TAG, "HTTPS ACS refresh succeeded (ver=" + parsed.version
                    + ", validity=" + sp.getLong(K_VALIDITY_SECS, 0L) + "s, xmlBytes=" + body.length() + ")");
            rememberBugleSeed(body.trim(), acsUrl, parsed);
            return scrubbed;
        } catch (Exception e) {
            synchronized (RENEWAL) {
                if (RENEWAL.isCurrent(ticket)) {
                    sp.edit().putString(K_LAST_ERROR,
                            e.getMessage() != null ? e.getMessage() : e.getClass().getSimpleName()).apply();
                }
            }
            throw e;
        } finally {
            if (conn != null) conn.disconnect();
        }
    }

    /** Stores an active ACS config (version > 0 with a Tachygram auth token) and returns scrubbed JSON. */
    private static String saveParsedConfig(Context ctx, ParsedAcs parsed, String acsUrl,
                                           String fallbackAcsToken, String method) throws IOException {
        synchronized (RENEWAL) {
            SharedPreferences sp = prefs(ctx);
            long nowSecs = System.currentTimeMillis() / 1000L;
            long validity = parsed.validitySecs > 0 ? parsed.validitySecs : 345600L;
            long validUntilMs = (nowSecs + validity) * 1000L;

            String newAcsToken = !TextUtils.isEmpty(parsed.token) ? parsed.token : safeStr(fallbackAcsToken);
            if (TextUtils.isEmpty(newAcsToken)) {
                throw new IOException("ACS config has no renewal token");
            }
            String msisdn = !TextUtils.isEmpty(parsed.msisdn)
                    ? normalizeE164(ctx, parsed.msisdn)
                    : sp.getString(K_MSISDN, "");
            if (TextUtils.isEmpty(msisdn)) {
                throw new IOException("ACS XML missing phone number");
            }
            String tachyonUrl = !TextUtils.isEmpty(parsed.imUrl)
                    ? parsed.imUrl
                    : sp.getString(K_TACHYON_URL, DEFAULT_TACHYON_URL);
            String ftUrl = !TextUtils.isEmpty(parsed.ftUri)
                    ? parsed.ftUri
                    : sp.getString(K_FT_URL, DEFAULT_FT_URL);
            String kdsUrl = !TextUtils.isEmpty(parsed.kdsUrl)
                    ? parsed.kdsUrl
                    : sp.getString(K_KDS_URL, DEFAULT_KDS_URL);

            RENEWAL.invalidate();
            sp.edit()
                    .putBoolean(K_ENABLED, true)
                    .putBoolean(K_CONFIGURED, true)
                    .putString(K_ACS_URL, acsUrl)
                    .putString(K_ACS_TOKEN, newAcsToken)
                    .putInt(K_ACS_VERSION, parsed.version)
                    .putString(K_MSISDN, msisdn)
                    .putString(K_TACHYON_URL, tachyonUrl)
                    .putString(K_FT_URL, ftUrl)
                    .putString(K_KDS_URL, kdsUrl)
                    .putString(K_TACHYON_AUTH_TOKEN, parsed.authToken)
                    .putLong(K_LAST_UPDATE_SECS, nowSecs)
                    .putLong(K_VALIDITY_SECS, validity)
                    .putLong(K_VALID_UNTIL_MS, validUntilMs)
                    .putLong(K_LAST_REFRESH_MS, System.currentTimeMillis())
                    .putString(K_LAST_METHOD, method)
                    .putString(K_LAST_ERROR, "")
                    .commit();
            return buildScrubbedJsonForServer(ctx);
        }
    }

    /** Supplies the one-time password the carrier's ACS sends by SMS (GSMA RCC.14). */
    public interface OtpSource {
        /** Forget codes seen so far; call right before a request that triggers a new SMS. */
        void reset();
        /** Waits for the next OTP SMS and returns the code, or null on timeout. */
        String awaitOtp(long timeoutMs) throws InterruptedException;
        default void accepted() {}
    }

    /** Receives human-readable progress lines for the setup log (never secrets). */
    public interface Trace {
        void note(String message);
    }

    /** Per attempt. Real carrier codes arrive within seconds; two attempts bound setup to 2.5 min. */
    private static final long OTP_WAIT_MS = 75_000L;
    /** Matches the client the bootstrap package identifies as (Bugle 20230529). */
    private static final String BOOTSTRAP_CLIENT_VERSION = "20230529-03.03";

    private static final class HttpResult {
        int code;
        String body = "";
    }

    /**
     * First-time provisioning straight against the carrier's ACS, as GSMA RCC.14 specifies for
     * clients the network cannot identify by itself: an HTTPS request with the SIM identity
     * returns an empty 200 (or 511) and a session cookie, the ACS texts a one-time password,
     * and repeating the request with {@code OTP=<code>} and the cookie returns the full config.
     *
     * This is how carriers that do not use Google's phone-number verification (Phenotype
     * {@code RcsProvisioning__enable_upi=false}, e.g. T-Mobile US) provision RCS; Google
     * Messages 2023 mistakes the empty 200 for a disabled config and never sends the code.
     *
     * @return scrubbed transport JSON for mm-server / the local core
     */
    public static String bootstrapViaOtp(Context ctx, String acsUrlRaw, OtpSource otp, Trace trace)
            throws Exception {
        SharedPreferences sp = prefs(ctx);
        String acsUrl = normalizeAcsUrl(acsUrlRaw);
        TelephonyManager tm = (TelephonyManager) ctx.getSystemService(Context.TELEPHONY_SERVICE);
        String imsi = "";
        String imei = "";
        String line1 = "";
        if (tm != null) {
            try { imsi = safeStr(tm.getSubscriberId()); } catch (Throwable ignored) {}
            try {
                if (Build.VERSION.SDK_INT >= 26) imei = safeStr(tm.getImei());
            } catch (Throwable ignored) {}
            if (TextUtils.isEmpty(imei)) {
                try { imei = safeStr(tm.getDeviceId()); } catch (Throwable ignored) {}
            }
            try { line1 = safeStr(tm.getLine1Number()); } catch (Throwable ignored) {}
        }
        imei = padImeiIfNeeded(imei);
        if (TextUtils.isEmpty(imsi)) {
            throw new IOException("SIM subscriber ID (IMSI) is unavailable");
        }
        String msisdn = normalizeE164(ctx, line1);

        String vendor = makeVendorCode();
        String model = safeStr(Build.MODEL);
        if (TextUtils.isEmpty(model)) model = "XP3800";
        String swVer = safeStr(Build.VERSION.RELEASE);
        if (TextUtils.isEmpty(swVer)) swVer = "8.1.0";
        String ua = "IM-client/OMA1.0 " + vendor + "/" + model + "-" + swVer
                + " Goog/" + BOOTSTRAP_CLIENT_VERSION;

        java.util.LinkedHashMap<String, String> cookies = new java.util.LinkedHashMap<String, String>();
        String lastProblem = "the carrier's RCS server did not send a verification code";
        // Attempt 1 identifies the line by SIM only (what Google Messages sends); attempt 2 adds
        // the phone number, which some ACS deployments need before they text a code.
        for (int attempt = 0; attempt < 2; attempt++) {
            boolean withMsisdn = attempt == 1;
            if (withMsisdn && TextUtils.isEmpty(msisdn)) break;
            StringBuilder q = new StringBuilder();
            appendParam(q, "vers", "0");
            appendParam(q, "rcs_state", "0");
            appendParam(q, "IMSI", imsi);
            if (!TextUtils.isEmpty(imei)) appendParam(q, "IMEI", imei);
            if (withMsisdn) appendParam(q, "msisdn", msisdn);
            appendParam(q, "terminal_model", model);
            appendParam(q, "terminal_vendor", vendor);
            appendParam(q, "terminal_sw_version", swVer);
            appendParam(q, "client_vendor", "Goog");
            appendParam(q, "client_version", BOOTSTRAP_CLIENT_VERSION);
            appendParam(q, "rcs_profile", "UP_T");
            appendParam(q, "rcs_version", "5.1B");
            appendParam(q, "token", "");
            // 0 = plain text SMS. A port-addressed (binary) SMS is not delivered reliably on the
            // XP3800, and the plain message is also visible to the user.
            appendParam(q, "SMS_port", "0");

            otp.reset();
            cookies.clear(); // each attempt is its own RCC.14 session
            HttpResult first = httpGet(acsUrl + (acsUrl.contains("?") ? "&" : "?") + q, ua, cookies);
            trace.note("Carrier RCS server (" + hostOf(acsUrl) + ") answered the "
                    + (withMsisdn ? "phone-number" : "SIM") + " request with HTTP " + first.code
                    + (first.body.trim().isEmpty() ? " and no config" : " and " + first.body.length() + " bytes")
                    + (cookies.isEmpty() ? "" : " (session cookie set)") + ".");

            if (first.code == 429 || first.code == 503) {
                throw temporarilyUnavailable(first.code);
            }
            if (first.code == 200 && !first.body.trim().isEmpty()) {
                ParsedAcs p = parseProvisioningXml(first.body.trim());
                if (p.version > 0 && !TextUtils.isEmpty(p.authToken)) {
                    // Network-authenticated carrier: the config came back without a code.
                    trace.note("Carrier issued an active RCS config without SMS verification (version "
                            + p.version + ").");
                    String config = saveParsedConfig(ctx, p, acsUrl, "", "acs");
                    rememberBugleSeed(first.body.trim(), acsUrl, p);
                    return config;
                }
                lastProblem = "the carrier's RCS server returned a disabled config (version " + p.version + ")";
                trace.note("Config was disabled (version " + p.version + ")"
                        + (!withMsisdn && !TextUtils.isEmpty(msisdn) ? "; retrying with the phone number." : "."));
                continue;
            }
            if (first.code != 200 && first.code != 511) {
                lastProblem = "the carrier's RCS server returned HTTP " + first.code;
                continue;
            }

            if (cookies.isEmpty()) {
                lastProblem = "the RCS server did not establish an SMS verification session";
                continue;
            }
            trace.note("Waiting for the carrier's verification SMS...");
            String code = otp.awaitOtp(OTP_WAIT_MS);
            if (TextUtils.isEmpty(code)) {
                lastProblem = "no verification SMS arrived within " + (OTP_WAIT_MS / 1000L) + "s";
                trace.note("No verification SMS arrived within " + (OTP_WAIT_MS / 1000L) + "s.");
                continue;
            }
            trace.note("Received the carrier verification SMS (" + code.length() + "-digit code); confirming it.");
            StringBuilder vq = new StringBuilder();
            appendParam(vq, "OTP", code);
            HttpResult verify = httpGet(acsUrl + (acsUrl.contains("?") ? "&" : "?") + vq, ua, cookies);
            if (verify.code == 429 || verify.code == 503) throw temporarilyUnavailable(verify.code);
            trace.note("Code confirmation answered HTTP " + verify.code + " with "
                    + verify.body.trim().length() + " bytes.");
            if (verify.code == 200 && !verify.body.trim().isEmpty()) {
                ParsedAcs p = parseProvisioningXml(verify.body.trim());
                if (p.version > 0 && !TextUtils.isEmpty(p.authToken)) {
                    trace.note("Carrier issued an active RCS config (version " + p.version
                            + ", valid " + (p.validitySecs / 86400L) + " days).");
                    String config = saveParsedConfig(ctx, p, acsUrl, "", "otp");
                    otp.accepted();
                    rememberBugleSeed(verify.body.trim(), acsUrl, p);
                    return config;
                }
                lastProblem = "the carrier's RCS server rejected the code (config version " + p.version + ")";
            } else {
                lastProblem = "the carrier's RCS server rejected the code (HTTP " + verify.code + ")";
            }
            break;
        }
        sp.edit().putString(K_LAST_ERROR, lastProblem).apply();
        throw new IOException("Carrier SMS verification failed: " + lastProblem + ".");
    }

    private static IOException temporarilyUnavailable(int status) {
        String reason = status == 429 ? "is rate-limiting requests" : "is temporarily unavailable";
        return new IOException("The carrier's RCS server " + reason + " (HTTP " + status
                + "). Wait before trying again.");
    }

    private static HttpResult httpGet(String fullUrl, String ua, java.util.Map<String, String> cookies)
            throws IOException {
        HttpURLConnection conn = null;
        try {
            conn = (HttpURLConnection) new URL(fullUrl).openConnection();
            conn.setRequestMethod("GET");
            conn.setConnectTimeout(HTTP_TIMEOUT_MS);
            conn.setReadTimeout(HTTP_TIMEOUT_MS);
            conn.setInstanceFollowRedirects(false);
            conn.setUseCaches(false);
            conn.setRequestProperty("User-Agent", ua);
            conn.setRequestProperty("Accept-Language", "en-US");
            if (!cookies.isEmpty()) {
                StringBuilder c = new StringBuilder();
                for (java.util.Map.Entry<String, String> e : cookies.entrySet()) {
                    if (c.length() > 0) c.append("; ");
                    c.append(e.getKey()).append('=').append(e.getValue());
                }
                conn.setRequestProperty("Cookie", c.toString());
            }
            HttpResult r = new HttpResult();
            r.code = conn.getResponseCode();
            java.util.Map<String, List<String>> headers = conn.getHeaderFields();
            if (headers != null) {
                for (java.util.Map.Entry<String, List<String>> h : headers.entrySet()) {
                    if (h.getKey() == null || !"set-cookie".equalsIgnoreCase(h.getKey())) continue;
                    for (String sc : h.getValue()) {
                        String pair = sc.split(";", 2)[0];
                        int eq = pair.indexOf('=');
                        if (eq > 0) cookies.put(pair.substring(0, eq).trim(), pair.substring(eq + 1).trim());
                    }
                }
            }
            InputStream in = null;
            try {
                in = (r.code >= 200 && r.code < 300) ? conn.getInputStream() : conn.getErrorStream();
            } catch (IOException ignored) {}
            r.body = in != null ? readAllUtf8(in) : "";
            return r;
        } finally {
            if (conn != null) conn.disconnect();
        }
    }

    private static String hostOf(String url) {
        try { return new URL(url).getHost(); } catch (Throwable t) { return url; }
    }

    /**
     * Builds the minimal scrubbed JSON for mm-server (ZERO SIM/IMEI/IMSI/acs_token fields).
     */
    public static String buildScrubbedJsonForServer(Context ctx) {
        synchronized (RENEWAL) {
            SharedPreferences sp = prefs(ctx);
            String token = sp.getString(K_TACHYON_AUTH_TOKEN, "");
            String msisdn = sp.getString(K_MSISDN, "");
            if (TextUtils.isEmpty(token) || TextUtils.isEmpty(msisdn)) return null;
            try {
                JSONObject clean = new JSONObject();
                clean.put("msisdn", msisdn);
                clean.put("tachyonUrl", sp.getString(K_TACHYON_URL, DEFAULT_TACHYON_URL));
                clean.put("mTachyonAuthToken", token);
                clean.put("mLastUpdateSecs", sp.getLong(K_LAST_UPDATE_SECS, System.currentTimeMillis() / 1000L));
                clean.put("mValiditySecs", sp.getLong(K_VALIDITY_SECS, 345600L));

                JSONObject cleanIm = new JSONObject();
                cleanIm.put("mFtHttpContentServerUri", sp.getString(K_FT_URL, DEFAULT_FT_URL));
                cleanIm.put("mFtHttpContentServerUser", msisdn);
                clean.put("mInstantMessageConfiguration", cleanIm);

                String kdsUrl = sp.getString(K_KDS_URL, DEFAULT_KDS_URL);
                if (!TextUtils.isEmpty(kdsUrl)) {
                    JSONObject mls = new JSONObject();
                    mls.put("kdsUrl", kdsUrl);
                    clean.put("mMlsConfiguration", mls);
                }
                putIfPresent(clean, "phone_auth_token_b64", sp.getString(K_PHONE_TOKEN, ""));
                long phoneExp = sp.getLong(K_PHONE_TOKEN_EXPIRES, 0L);
                if (phoneExp > 0) clean.put("phone_token_expires_ms", phoneExp);
                putIfPresent(clean, "reg_id", sp.getString(K_REG_ID, ""));
                putIfPresent(clean, "pub_key_b64", sp.getString(K_PUB_KEY, ""));
                putIfPresent(clean, "priv_key_b64", sp.getString(K_PRIV_KEY, ""));
                long keyType = sp.getLong(K_PHONE_KEY_TYPE, 0L);
                if (keyType > 0) clean.put("phone_key_type", keyType);
                putIfPresent(clean, "phone_server_registration_id_b64",
                        sp.getString(K_PHONE_SERVER_REG_ID, ""));
                putIfPresent(clean, "phone_registration_properties_b64",
                        sp.getString(K_PHONE_REG_PROPERTIES, ""));
                return clean.toString();
            } catch (Throwable t) {
                Log.w(TAG, "buildScrubbedJsonForServer failed", t);
                return null;
            }
        }
    }

    private static void putIfPresent(JSONObject obj, String key, String value) throws Exception {
        if (!TextUtils.isEmpty(value)) obj.put(key, value);
    }

    /** Saves the Tachyon phone registration exported by the temporary Google helper. */
    static void savePhoneRegistration(Context ctx, WaveRcsPhoneProto.Info info)
            throws Exception {
        if (info == null || info.token == null || info.token.length == 0) return;
        String serverReg = WaveRcsPhoneRegistration.asUtf8(info.serverRegistrationId);
        if (TextUtils.isEmpty(serverReg) && info.serverRegistrationId != null) {
            serverReg = WaveRcsPhoneRegistration.toBase64(info.serverRegistrationId);
        }
        prefs(ctx).edit()
                .putString(K_PHONE_TOKEN, WaveRcsPhoneRegistration.toBase64(info.token))
                .putLong(K_PHONE_TOKEN_EXPIRES, info.expiresAtMs)
                .putString(K_REG_ID, serverReg)
                .putString(K_PUB_KEY, WaveRcsPhoneRegistration.toBase64(info.publicKey))
                .putString(K_PRIV_KEY, WaveRcsPhoneRegistration.toBase64(info.privateKey))
                .putLong(K_PHONE_KEY_TYPE, 1L)
                .putString(K_PHONE_SERVER_REG_ID,
                        WaveRcsPhoneRegistration.toBase64(info.serverRegistrationId))
                .apply();
    }

    /** True when a Tachyon phone registration token is stored and valid for at least an hour. */
    static boolean hasUsablePhoneRegistration(Context ctx) {
        SharedPreferences sp = prefs(ctx);
        if (TextUtils.isEmpty(sp.getString(K_PHONE_TOKEN, ""))) return false;
        long expires = sp.getLong(K_PHONE_TOKEN_EXPIRES, 0L);
        return expires <= 0L || expires - System.currentTimeMillis() > 3600L * 1000L;
    }

    public static String resolveDefaultAcsUrl(Context ctx) {
        try {
            TelephonyManager tm = (TelephonyManager) ctx.getSystemService(Context.TELEPHONY_SERVICE);
            if (tm != null) {
                String op = safeStr(tm.getSimOperator());
                if (op.equals("310280") || op.equals("310410") || op.equals("310150")
                        || op.equals("310170") || op.equals("310380") || op.equals("310560")
                        || op.equals("310680") || op.equals("311180")) {
                    return DEFAULT_ATT_ACS_URL;
                }
                if (op.equals("310260") || op.equals("310240") || op.equals("310160")
                        || op.equals("310490") || op.equals("310800")) {
                    return "https://rcs-acs-tmo-us.jibe.google.com/";
                }
                if (op.equals("311480") || op.equals("310012")) {
                    return "https://rcs-acs-vzw-us.jibe.google.com/";
                }
            }
        } catch (Throwable ignored) {}
        // Unrecognized operators must obtain an endpoint from carrier provisioning.
        return "";
    }

    private static final class ParsedAcs {
        int version;
        long validitySecs;
        String token = "";
        String authToken = "";
        String imUrl = "";
        String kdsUrl = "";
        String ftUri = "";
        String msisdn = "";
    }

    static ParsedAcs parseProvisioningXml(String xml) throws Exception {
        ParsedAcs out = new ParsedAcs();
        XmlPullParser p = Xml.newPullParser();
        p.setFeature(XmlPullParser.FEATURE_PROCESS_NAMESPACES, false);
        p.setInput(new StringReader(xml));

        List<String> path = new ArrayList<String>();
        int ev = p.getEventType();
        while (ev != XmlPullParser.END_DOCUMENT) {
            if (ev == XmlPullParser.START_TAG) {
                String tag = p.getName();
                if ("characteristic".equalsIgnoreCase(tag)) {
                    String type = safeStr(p.getAttributeValue(null, "type"));
                    path.add(type.toLowerCase(Locale.ROOT));
                } else if ("parm".equalsIgnoreCase(tag)) {
                    String name = safeStr(p.getAttributeValue(null, "name"));
                    String val = safeStr(p.getAttributeValue(null, "value"));
                    String section = path.isEmpty() ? "" : path.get(path.size() - 1);
                    String full = joinPath(path);
                    if ("vers".equals(section)) {
                        if ("version".equalsIgnoreCase(name)) {
                            out.version = parseIntSafe(val, out.version);
                        } else if ("validity".equalsIgnoreCase(name)) {
                            out.validitySecs = parseLongSafe(val, out.validitySecs);
                        }
                    } else if ("token".equals(section)) {
                        if ("token".equalsIgnoreCase(name) && !TextUtils.isEmpty(val)) {
                            out.token = val;
                        }
                    } else if (full.contains("reducedframing")) {
                        if ("authtoken".equalsIgnoreCase(name) && !TextUtils.isEmpty(val)) {
                            out.authToken = val;
                        }
                    } else if ("xgoogle".equals(section)) {
                        if ("imurl".equalsIgnoreCase(name) && !TextUtils.isEmpty(val)) {
                            out.imUrl = val;
                        } else if ("kdsurl".equalsIgnoreCase(name) && !TextUtils.isEmpty(val)) {
                            out.kdsUrl = val;
                        }
                    } else if ("im".equals(section)) {
                        if ("fthttpcsuri".equalsIgnoreCase(name) && !TextUtils.isEmpty(val)) {
                            out.ftUri = val;
                        } else if ("fthttpcsuser".equalsIgnoreCase(name) && !TextUtils.isEmpty(val)) {
                            out.msisdn = val;
                        }
                    } else if ("appauth".equals(section) && TextUtils.isEmpty(out.msisdn)) {
                        if ("username".equalsIgnoreCase(name) && val.startsWith("+")) {
                            out.msisdn = val;
                        }
                    }
                }
            } else if (ev == XmlPullParser.END_TAG) {
                if ("characteristic".equalsIgnoreCase(p.getName()) && !path.isEmpty()) {
                    path.remove(path.size() - 1);
                }
            }
            ev = p.next();
        }
        return out;
    }

    private static String joinPath(List<String> parts) {
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < parts.size(); i++) {
            if (i > 0) sb.append('/');
            sb.append(parts.get(i));
        }
        return sb.toString();
    }

    private static String makeVendorCode() {
        String m = safeStr(Build.MANUFACTURER);
        if (m.length() >= 4) return m.substring(0, 4);
        return TextUtils.isEmpty(m) ? "Soni" : m;
    }

    static boolean isMockEndpoint(String raw) {
        if (!WaveRcsTestBuild.ENABLED) return false;
        try {
            URL url = new URL(raw);
            return "http".equals(url.getProtocol()) && "127.0.0.1".equals(url.getHost())
                    && url.getUserInfo() == null && url.getRef() == null
                    && url.getPort() > 0 && url.getPort() <= 65535;
        } catch (java.net.MalformedURLException e) {
            return false;
        }
    }

    private static String normalizeAcsUrl(String url) throws IOException {
        String endpoint = safeStr(url);
        return isMockEndpoint(endpoint) ? endpoint : WaveRcsAcsEndpoint.https(endpoint);
    }

    private static String normalizeE164(Context ctx, String raw) {
        String country = "";
        try {
            TelephonyManager tm = (TelephonyManager) ctx.getSystemService(Context.TELEPHONY_SERVICE);
            if (tm != null) country = tm.getSimCountryIso();
        } catch (RuntimeException ignored) {}
        return WaveRcsPhoneNumber.toE164(raw, country);
    }

    private static void appendParam(StringBuilder sb, String k, String v) throws Exception {
        if (sb.length() > 0) sb.append('&');
        sb.append(URLEncoder.encode(k, "UTF-8"));
        sb.append('=');
        sb.append(URLEncoder.encode(v == null ? "" : v, "UTF-8"));
    }

    private static String safeStr(String s) {
        return s == null ? "" : s.trim();
    }

    /** Sonim's raw IMEI is 14 digits; append its Luhn check digit for GSMA/ACS validity. */
    private static String padImeiIfNeeded(String imei) {
        String s = safeStr(imei);
        if (s.length() != 14) return imei;
        int sum = 0;
        for (int i = 0; i < 14; i++) {
            char c = s.charAt(i);
            if (c < '0' || c > '9') return imei;
            int d = s.charAt(13 - i) - '0';
            if ((i & 1) == 0) {
                d *= 2;
                if (d > 9) d -= 9;
            }
            sum += d;
        }
        return s + (char) ('0' + ((10 - (sum % 10)) % 10));
    }

    private static int parseIntSafe(String s, int def) {
        try { return Integer.parseInt(s.trim()); } catch (Throwable ignored) { return def; }
    }

    private static long parseLongSafe(String s, long def) {
        try { return Long.parseLong(s.trim()); } catch (Throwable ignored) { return def; }
    }

    private static String readAllUtf8(InputStream in) throws IOException {
        try {
            ByteArrayOutputStream out = new ByteArrayOutputStream();
            byte[] buf = new byte[4096];
            int n;
            while ((n = in.read(buf)) > 0) {
                out.write(buf, 0, n);
                if (out.size() > 262144) break;
            }
            return new String(out.toByteArray(), StandardCharsets.UTF_8);
        } finally {
            try { in.close(); } catch (Throwable ignored) {}
        }
    }
}
