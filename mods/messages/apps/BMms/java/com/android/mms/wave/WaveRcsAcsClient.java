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

    private static final String DEFAULT_TACHYON_URL = "instantmessaging-pa-jms-us.googleapis.com:443";
    private static final String DEFAULT_FT_URL = "https://rcs-copper-optimized-us.googleapis.com";
    private static final String DEFAULT_KDS_URL = "prod-rcs-us-keydelivery-pa.googleapis.com:443";
    private static final String DEFAULT_ATT_ACS_URL = "https://rcs-acs-att-carrier-us.jibe.google.com/";
    private static final String DEFAULT_JIBE_ACS_URL = "https://rcs-acs-prod-us.sandbox.google.com/";

    /** Refresh proactively when fewer than 36 hours remain on the 4-day Tachyon auth token. */
    public static final long REFRESH_LEAD_MS = 36L * 3600L * 1000L;
    private static final int HTTP_TIMEOUT_MS = 30_000;

    private WaveRcsAcsClient() {}

    private static SharedPreferences prefs(Context ctx) {
        return ctx.getApplicationContext().getSharedPreferences(PREFS, Context.MODE_PRIVATE);
    }

    public static boolean isEnabled(Context ctx) {
        return prefs(ctx).getBoolean(K_ENABLED, false);
    }

    public static void setEnabled(Context ctx, boolean on) {
        prefs(ctx).edit().putBoolean(K_ENABLED, on).apply();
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
        prefs(ctx).edit().clear().commit();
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
        if (TextUtils.isEmpty(msisdn)) {
            TelephonyManager tm = (TelephonyManager) ctx.getSystemService(Context.TELEPHONY_SERVICE);
            if (tm != null) {
                try {
                    String rawNum = tm.getLine1Number();
                    if (!TextUtils.isEmpty(rawNum)) {
                        String digits = rawNum.replaceAll("[^0-9+]", "");
                        if (digits.startsWith("+")) msisdn = digits;
                        else if (digits.length() == 10) msisdn = "+1" + digits;
                        else if (digits.length() == 11 && digits.startsWith("1")) msisdn = "+" + digits;
                        else if (!digits.isEmpty()) msisdn = "+" + digits;
                    }
                } catch (Throwable ignored) {}
            }
        }
        if (TextUtils.isEmpty(msisdn)) {
            throw new IOException("Missing phone number in bootstrap config");
        }
        msisdn = normalizeE164(msisdn);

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

    /**
     * Re-provisions RCS purely over HTTPS using the locally persisted rotating ACS token.
     * Requires zero Google Play Services and zero Google Messages.
     *
     * @return scrubbed JSON suitable for sending to mm-server via BODY_RCS_CREDS
     */
    public static String refreshViaHttps(Context ctx) throws Exception {
        SharedPreferences sp = prefs(ctx);
        String acsToken = sp.getString(K_ACS_TOKEN, "");
        if (TextUtils.isEmpty(acsToken)) {
            throw new IOException("No ACS token stored; run RCS setup first");
        }
        String acsUrl = normalizeAcsUrl(getAcsUrl(ctx));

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
        appendParam(q, "vers", "0");
        appendParam(q, "rcs_state", "0");
        appendParam(q, "terminal_vendor", vendor);
        appendParam(q, "terminal_model", model);
        appendParam(q, "terminal_sw_version", swVer);
        appendParam(q, "client_vendor", "Goog");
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
            conn.setInstanceFollowRedirects(true);
            conn.setRequestProperty("User-Agent", ua);
            conn.setRequestProperty("Accept-Language", "en-US");
            conn.setRequestProperty("rcs_engine_session_id", UUID.randomUUID().toString());
            conn.setRequestProperty("client_channel", "PUBLIC");
            conn.setRequestProperty("rcs-pe-version", "3");
            conn.setRequestProperty("rcs-pe-location", "3");

            int code = conn.getResponseCode();
            InputStream in = (code >= 200 && code < 300) ? conn.getInputStream() : conn.getErrorStream();
            String body = in != null ? readAllUtf8(in) : "";
            if (code != 200) {
                String err = "ACS HTTP " + code;
                sp.edit().putString(K_LAST_ERROR, err).apply();
                throw new IOException(err);
            }

            ParsedAcs parsed = parseProvisioningXml(body);
            if (parsed.version <= 0 || TextUtils.isEmpty(parsed.authToken)) {
                String err = "ACS returned disabled config (ver=" + parsed.version + ")";
                sp.edit().putString(K_LAST_ERROR, err).apply();
                throw new IOException(err);
            }

            long nowSecs = System.currentTimeMillis() / 1000L;
            long validity = parsed.validitySecs > 0 ? parsed.validitySecs : 345600L;
            long validUntilMs = (nowSecs + validity) * 1000L;

            String newAcsToken = !TextUtils.isEmpty(parsed.token) ? parsed.token : acsToken;
            String msisdn = !TextUtils.isEmpty(parsed.msisdn)
                    ? normalizeE164(parsed.msisdn)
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
                    .putString(K_LAST_METHOD, "https")
                    .putString(K_LAST_ERROR, "")
                    .commit();

            Log.i(TAG, "HTTPS ACS refresh succeeded (ver=" + parsed.version
                    + ", validity=" + validity + "s, xmlBytes=" + body.length() + ")");
            return buildScrubbedJsonForServer(ctx);
        } catch (Exception e) {
            sp.edit().putString(K_LAST_ERROR, e.getMessage() != null ? e.getMessage() : e.getClass().getSimpleName()).apply();
            throw e;
        } finally {
            if (conn != null) conn.disconnect();
        }
    }

    /**
     * Builds the minimal scrubbed JSON for mm-server (ZERO SIM/IMEI/IMSI/acs_token fields).
     */
    public static String buildScrubbedJsonForServer(Context ctx) {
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
            return clean.toString();
        } catch (Throwable t) {
            Log.w(TAG, "buildScrubbedJsonForServer failed", t);
            return null;
        }
    }

    public static String resolveDefaultAcsUrl(Context ctx) {
        try {
            TelephonyManager tm = (TelephonyManager) ctx.getSystemService(Context.TELEPHONY_SERVICE);
            if (tm != null) {
                String op = safeStr(tm.getSimOperator());
                if (op.startsWith("310280") || op.startsWith("310410") || op.startsWith("310150")
                        || op.startsWith("310170") || op.startsWith("310380") || op.startsWith("310560")
                        || op.startsWith("310680") || op.startsWith("311180")) {
                    return DEFAULT_ATT_ACS_URL;
                }
                if (op.startsWith("310260") || op.startsWith("310240") || op.startsWith("310160")
                        || op.startsWith("310490") || op.startsWith("310800")) {
                    return "https://rcs-acs-tmobile-us.jibe.google.com/";
                }
                if (op.startsWith("311480") || op.startsWith("310012")) {
                    return "https://rcs-acs-vzw-us.jibe.google.com/";
                }
            }
        } catch (Throwable ignored) {}
        return DEFAULT_ATT_ACS_URL;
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

    private static String normalizeAcsUrl(String url) {
        if (TextUtils.isEmpty(url)) return DEFAULT_JIBE_ACS_URL;
        String u = url.trim();
        if (!u.startsWith("http://") && !u.startsWith("https://")) {
            u = "https://" + u;
        }
        if (!u.endsWith("/") && !u.contains("?")) {
            u = u + "/";
        }
        return u;
    }

    private static String normalizeE164(String raw) {
        String s = safeStr(raw);
        if (s.regionMatches(true, 0, "tel:", 0, 4)) s = s.substring(4).trim();
        if (s.startsWith("+")) {
            StringBuilder sb = new StringBuilder("+");
            for (int i = 1; i < s.length(); i++) {
                char c = s.charAt(i);
                if (c >= '0' && c <= '9') sb.append(c);
            }
            return sb.toString();
        }
        StringBuilder d = new StringBuilder();
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            if (c >= '0' && c <= '9') d.append(c);
        }
        String digits = d.toString();
        if (digits.length() == 10) return "+1" + digits;
        if (digits.length() == 11 && digits.startsWith("1")) return "+" + digits;
        return digits.isEmpty() ? s : ("+" + digits);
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
