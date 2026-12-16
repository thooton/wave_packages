package com.android.mms.wave;

import android.content.Context;
import android.text.TextUtils;
import android.util.Log;

import org.json.JSONObject;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;

/**
 * Minimal, privacy-preserving Google RCS credential sync from the phone to mm-server.
 *
 * After the one-time setup wizard provisions RCS and removes Google Play Services, all subsequent
 * renewals run purely over HTTPS via {@link WaveRcsAcsClient} directly on the phone.
 *
 * Strips all carrier/device/IMS/SIM identifiers (IMSI, IMEI, ICCID, GID1, ACS token, SIP secrets)
 * before sending over the authenticated TLS push channel.
 */
public final class WaveRcsCredSync {
    private static final String TAG = "WaveMm";
    private static final String SYNC_FILE = "rcs_creds_sync.json";
    private static final long MIN_AUTO_REFRESH_GAP_MS = 15L * 60L * 1000L;

    private static volatile long sLastAutoRefreshMs = 0L;
    private static final WaveRcsRecoveryGate RECOVERY = new WaveRcsRecoveryGate();

    private WaveRcsCredSync() {}

    /**
     * Ensures mm-server has fresh RCS transport credentials.
     *
     * 1. If pure-HTTPS ACS state is configured on this phone:
     *    - Refreshes over HTTPS if {@code force} is true or token is within the renewal window.
     *    - Pushes the scrubbed transport JSON to mm-server if newer (or forced).
     * 2. Falls back to an app-private {@code rcs_creds_sync.json} drop file if present.
     */
    public static boolean syncIfNewer(Context ctx, WaveMmHost host, boolean force) {
        if (ctx == null || host == null) return false;
        if (WaveRcsAcsClient.isSetupInProgress()) return false;
        try {
            if (WaveRcsAcsClient.isConfigured(ctx) && WaveRcsAcsClient.isEnabled(ctx)) {
                String scrubbed = null;
                boolean needHttps = force || WaveRcsAcsClient.needsRefresh(ctx);
                if (needHttps) {
                    long now = System.currentTimeMillis();
                    if (force || (now - sLastAutoRefreshMs) >= MIN_AUTO_REFRESH_GAP_MS) {
                        sLastAutoRefreshMs = now;
                        try {
                            scrubbed = WaveRcsAcsClient.refreshViaHttps(ctx);
                        } catch (Throwable t) {
                            Log.w(TAG, "HTTPS ACS refresh failed: " + t.getMessage());
                        }
                    }
                }
                if (TextUtils.isEmpty(scrubbed)) {
                    scrubbed = WaveRcsAcsClient.buildScrubbedJsonForServer(ctx);
                }
                if (!TextUtils.isEmpty(scrubbed)) {
                    host.pushRcsCredentials(scrubbed, false, force);
                    return true;
                }
            }

            String minimal = readLegacyCredentials(ctx);
            if (TextUtils.isEmpty(minimal)) return false;
            host.pushRcsCredentials(minimal, true, force);
            return true;
        } catch (Throwable t) {
            Log.w(TAG, "RCS cred sync skipped: " + t.getMessage());
            return false;
        }
    }

    /**
     * The active core rejected the token, which can happen before its local validity expires
     * (provider revocation, for example). Try an ACS renewal at most every 15 minutes, even when
     * local timing says the token is still fresh, and resend once after a transport restart.
     */
    public static boolean recoverRejectedToken(Context ctx, WaveMmHost host) {
        if (ctx == null || host == null) return false;
        if (WaveRcsAcsClient.isSetupInProgress()) return false;
        try {
            long now = System.currentTimeMillis();
            if (!RECOVERY.claim(now)) return false;
            if (WaveRcsAcsClient.isConfigured(ctx) && WaveRcsAcsClient.isEnabled(ctx)) {
                sLastAutoRefreshMs = now;
                String scrubbed = null;
                try {
                    scrubbed = WaveRcsAcsClient.refreshViaHttps(ctx);
                } catch (Throwable t) {
                    Log.w(TAG, "ACS refresh after token rejection failed: " + t.getMessage());
                }
                if (TextUtils.isEmpty(scrubbed)) {
                    scrubbed = WaveRcsAcsClient.buildScrubbedJsonForServer(ctx);
                }
                if (TextUtils.isEmpty(scrubbed)) return false;
                host.pushRcsCredentials(scrubbed, false, true);
                return true;
            }
            String minimal = readLegacyCredentials(ctx);
            if (TextUtils.isEmpty(minimal)) return false;
            host.pushRcsCredentials(minimal, true, true);
            return true;
        } catch (Throwable t) {
            Log.w(TAG, "RCS token recovery skipped: " + t.getMessage());
            return false;
        }
    }

    /**
     * Triggers an immediate pure-HTTPS ACS renewal and pushes the fresh token to mm-server.
     * Throws on network/ACS failure so the UI can report the exact error.
     */
    public static void refreshNowViaHttps(Context ctx, WaveMmHost host) throws Exception {
        String scrubbed = WaveRcsAcsClient.refreshViaHttps(ctx);
        if (TextUtils.isEmpty(scrubbed)) {
            throw new IllegalStateException("HTTPS refresh produced empty credentials");
        }
        sLastAutoRefreshMs = System.currentTimeMillis();
        RECOVERY.reset();
        if (host != null) host.pushRcsCredentials(scrubbed);
    }

    /**
     * Clears local RCS credentials and instructs mm-server to disconnect and delete its token.
     */
    public static void disconnectAndClear(Context ctx, WaveMmHost host) {
        WaveRcsAcsClient.clearAll(ctx);
        sLastAutoRefreshMs = 0L;
        RECOVERY.reset();
        try {
            File f = new File(ctx.getFilesDir(), SYNC_FILE);
            if (f.exists()) f.delete();
        } catch (Throwable ignored) {}
        if (host != null) host.clearRcsOnServer();
    }

    static String readLegacyCredentials(Context ctx) throws Exception {
        String raw = readLocalSyncFile(ctx);
        return TextUtils.isEmpty(raw) ? null : scrubToMinimalJson(raw);
    }

    /** Strips everything except the minimal fields needed for Tachygram + Copper FT + KDS. */
    static String scrubToMinimalJson(String rawJson) throws Exception {
        JSONObject src = new JSONObject(rawJson);
        String token = src.optString("mTachyonAuthToken", "");
        if (TextUtils.isEmpty(token)) return null;

        String msisdn = src.optString("msisdn", "");
        JSONObject im = src.optJSONObject("mInstantMessageConfiguration");
        JSONObject ims = src.optJSONObject("mImsConfiguration");
        if (TextUtils.isEmpty(msisdn) && im != null) {
            msisdn = im.optString("mFtHttpContentServerUser", "");
        }
        if (TextUtils.isEmpty(msisdn) && ims != null) {
            msisdn = ims.optString("mUserName", "");
        }
        if (TextUtils.isEmpty(msisdn)) return null;

        String ftUri = im != null
                ? im.optString("mFtHttpContentServerUri", "https://rcs-copper-optimized-us.googleapis.com")
                : src.optString("mFtHttpContentServerUri", "https://rcs-copper-optimized-us.googleapis.com");
        String tachyonUrl = src.optString("tachyonUrl", "instantmessaging-pa-jms-us.googleapis.com:443");
        long lastUpdate = src.optLong("mLastUpdateSecs", 0L);
        long validity = src.optLong("mValiditySecs", 345600L);

        JSONObject clean = new JSONObject();
        clean.put("msisdn", msisdn);
        clean.put("tachyonUrl", tachyonUrl);
        clean.put("mTachyonAuthToken", token);
        clean.put("mLastUpdateSecs", lastUpdate);
        clean.put("mValiditySecs", validity);
        JSONObject cleanIm = new JSONObject();
        cleanIm.put("mFtHttpContentServerUri", ftUri);
        cleanIm.put("mFtHttpContentServerUser", msisdn);
        clean.put("mInstantMessageConfiguration", cleanIm);

        JSONObject mls = src.optJSONObject("mMlsConfiguration");
        if (mls == null) mls = src.optJSONObject("mlsConfiguration");
        if (mls != null) {
            String kdsUrl = mls.optString("kdsUrl", mls.optString("mKdsUrl", ""));
            if (!TextUtils.isEmpty(kdsUrl)) {
                JSONObject cleanMls = new JSONObject();
                cleanMls.put("kdsUrl", kdsUrl);
                clean.put("mMlsConfiguration", cleanMls);
            }
        }
        return clean.toString();
    }

    private static String readLocalSyncFile(Context ctx) {
        File f = new File(ctx.getFilesDir(), SYNC_FILE);
        if (!f.isFile() || f.length() <= 0 || f.length() > 65536) return null;
        try (InputStream in = new FileInputStream(f)) {
            return readAllUtf8(in);
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static String readAllUtf8(InputStream in) throws Exception {
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        byte[] buf = new byte[4096];
        int n;
        while ((n = in.read(buf)) > 0) {
            out.write(buf, 0, n);
            if (out.size() > 131072) break;
        }
        return new String(out.toByteArray(), StandardCharsets.UTF_8);
    }
}
