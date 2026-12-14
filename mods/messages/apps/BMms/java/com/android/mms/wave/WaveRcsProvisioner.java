package com.android.mms.wave;

import android.content.Context;
import android.telephony.TelephonyManager;
import android.text.TextUtils;
import android.util.Log;

import org.json.JSONObject;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.atomic.AtomicBoolean;

/**
 * FEAT(rcs): Headless, privacy-preserving one-time RCS bootstrap orchestrator.
 *
 * Lifecycle (runs completely in the background — never launches Google Play Services or
 * Google Messages UI):
 *   1. Verify SIM, root, network, and staged bootstrap APKs.
 *   2. Temporarily install sandboxed GSF + GMS (with READ_PHONE_STATE revoked so GMS cannot
 *      read raw IMEI and native Check-In succeeds cleanly on Sonim's 14-digit IMEI).
 *   3. Temporarily install Google Messages, enable narrow SIM-auth gate
 *      (`persist.gmscompat.allow_icc_auth=1`), run headless RCS provisioning, and extract
 *      the rotating ACS token + Tachygram transport config.
 *   4. Persist the rotating ACS token locally in BMms private storage and verify pure-HTTPS
 *      re-provisioning works independently.
 *   5. Always (even on error or cancel) disable `persist.gmscompat.allow_icc_auth`, restore
 *      `com.android.mms` as the default SMS app, and uninstall all temporary Google packages.
 *   6. Push ONLY scrubbed Tachygram transport credentials to imsg-server and arm automatic
 *      HTTPS renewal.
 */
public final class WaveRcsProvisioner {
    private static final String TAG = "WaveRcsProv";
    public static final int TOTAL_STEPS = 6;

    private static final String[] BOOTSTRAP_DIRS = new String[]{
            "/data/adb/rcs_bootstrap",
            "/data/adb/modules/messages_improved/rcs_bootstrap",
            "/data/local/tmp"
    };

    private static final String PKG_GMS = "com.google.android.gms";
    private static final String PKG_GSF = "com.google.android.gsf";
    private static final String PKG_VENDING = "com.android.vending";
    private static final String PKG_BUGLE = "com.google.android.apps.messaging";
    private static final String[] GMS_DISABLED_COMPONENTS = new String[]{
            PKG_GMS + "/com.google.android.gms.mdm.receivers.MdmDeviceAdminReceiver",
            PKG_GMS + "/com.google.android.location.internal.GoogleLocationManagerService",
            PKG_GMS + "/com.google.android.location.internal.server.GoogleLocationService",
            PKG_GMS + "/com.google.android.location.network.NetworkLocationService",
            PKG_GMS + "/com.google.android.location.fused.FusedLocationService",
            PKG_GMS + "/com.google.android.location.reporting.service.ReportingAndroidService",
            PKG_GMS + "/com.google.android.location.reporting.service.DispatchingService"
    };

    private static final String PKG_BMMS = "com.android.mms";
    private static final String ACT_BMMS = "com.android.mms.ui.ComposeMessageActivity";
    private static final String ACT_BUGLE = "com.google.android.apps.messaging.ui.conversation.LaunchConversationActivity";

    public interface ProgressListener {
        void onProgress(int step, int totalSteps, String title, String detail);
        void onComplete(Result result);
    }

    public static final class Result {
        public final boolean ok;
        public final String msisdn;
        public final boolean httpsVerified;
        public final boolean googleRemoved;
        public final boolean serverConnected;
        public final String error;

        Result(boolean ok, String msisdn, boolean httpsVerified, boolean googleRemoved,
               boolean serverConnected, String error) {
            this.ok = ok;
            this.msisdn = msisdn == null ? "" : msisdn;
            this.httpsVerified = httpsVerified;
            this.googleRemoved = googleRemoved;
            this.serverConnected = serverConnected;
            this.error = error == null ? "" : error;
        }
    }

    private final Context ctx;
    private final WaveIMessageHost host;
    private final AtomicBoolean cancelled = new AtomicBoolean(false);
    private volatile Thread worker;

    public WaveRcsProvisioner(Context ctx, WaveIMessageHost host) {
        this.ctx = ctx.getApplicationContext();
        this.host = host;
    }

    public void cancel() {
        cancelled.set(true);
        Thread t = worker;
        if (t != null) t.interrupt();
    }

    public void start(final ProgressListener listener) {
        Thread t = new Thread(new Runnable() {
            @Override
            public void run() {
                Result r = runInternal(listener);
                if (listener != null) {
                    listener.onComplete(r);
                }
            }
        }, "wave-rcs-provision");
        worker = t;
        t.start();
    }

    /** Returns true if any temporary Google provisioning packages are currently installed. */
    public static boolean hasAnyGooglePackagesInstalled() {
        try {
            String out = suOut("pm list packages | grep -E 'com\\.google\\.android\\.(gms|gsf|apps\\.messaging)|com\\.android\\.vending'");
            return !TextUtils.isEmpty(out.trim());
        } catch (Throwable ignored) {
            return false;
        }
    }

    private Result runInternal(ProgressListener cb) {
        boolean touchedSystem = false;
        boolean httpsVerified = false;
        boolean googleRemoved = false;
        boolean serverConnected = false;
        String msisdn = "";
        String failReason = null;

        try {
            // --- Step 1: Check prerequisites ---
            emit(cb, 1, "Checking device & SIM", "Verifying SIM card and bootstrap packages...");
            checkCancelled();

            String idOut = suOut("id");
            if (!idOut.contains("uid=0")) {
                return new Result(false, "", false, true, false,
                        "Root access (su) is required for temporary setup.");
            }

            TelephonyManager tm = (TelephonyManager) ctx.getSystemService(Context.TELEPHONY_SERVICE);
            if (tm == null || tm.getSimState() != TelephonyManager.SIM_STATE_READY) {
                return new Result(false, "", false, true, false,
                        "No active SIM card detected.");
            }

            String gsfApk = findApk("gsf.apk");
            String gmsApk = findFirstApk("gms.apk", "gms26.apk", "gms2325.apk");
            String bugleApk = findFirstApk("bugle_bootstrap.apk", "bugle23.apk", "bugle.apk");

            if (TextUtils.isEmpty(gsfApk) || TextUtils.isEmpty(gmsApk) || TextUtils.isEmpty(bugleApk)) {
                return new Result(false, "", false, true, false,
                        "Bootstrap APKs not found in /data/adb/rcs_bootstrap/ (need gsf.apk, gms.apk, bugle.apk).");
            }

            // --- Step 2: Temporarily install sandboxed Google Play Services ---
            touchedSystem = true;
            emit(cb, 2, "Installing Google Play Services",
                    "Installing sandboxed (no privileged permissions)...");
            checkCancelled();

            if (!isPackageInstalled(PKG_GSF)) {
                installApkOrThrow(gsfApk, "GSF");
            }
            checkCancelled();
            if (!isPackageInstalled(PKG_GMS)) {
                installApkOrThrow(gmsApk, "Google Play Services");
            }

            // Privacy + Android 8.1 / XP3800 compatibility:
            // - Disable GMS MDM device admin (prevents uninstall lock) and GMS location services
            //   (prevents LOCATION_HARDWARE crash loop AND prevents location tracking).
            // - Add temporary Doze exemption (zero privacy permissions) so Android 8.1 allows
            //   background Check-In/Phenotype/DroidGuard services without launching any UI.
            // - Phase 1 Check-In: keep READ_PHONE_STATE revoked on GMS so Check-In omits Sonim's
            //   14-digit IMEI and succeeds natively.
            disableGmsUnneededComponents();
            suExec("dumpsys deviceidle whitelist +" + PKG_GMS + " +" + PKG_GSF + " >/dev/null 2>&1 || true; "
                    + "pm revoke " + PKG_GMS + " android.permission.READ_PHONE_STATE 2>/dev/null || true");
            configureDenyList();

            emit(cb, 2, "Initializing Play Services",
                    "Running background device check-in (no UI)...");
            checkCancelled();
            runHeadlessCheckin();

            // --- Step 3: Background RCS registration ---
            emit(cb, 3, "Registering RCS",
                    "Installing temporary carrier provisioning helper...");
            checkCancelled();
            if (!isPackageInstalled(PKG_BUGLE)) {
                installApkOrThrow(bugleApk, "RCS helper");
            }
            suExec("dumpsys deviceidle whitelist +" + PKG_BUGLE + " >/dev/null 2>&1 || true");
            configureDenyList();
            grantMinimalBuglePerms();

            emit(cb, 3, "Registering RCS",
                    "Verifying phone number with carrier & Google...");
            checkCancelled();

            setDefaultSmsApp(PKG_BUGLE, ACT_BUGLE);
            writeBugleConsentPrefs(tm);
            // Phase 2 (post-Check-In): grant ONLY standard runtime phone/SMS perms to GMS
            // needed by Constellation phone-number verification (zero privileged/signature perms,
            // zero contacts/location/camera/mic/storage).
            grantTemporaryConstellationPerms();
            // Open narrow temporary SIM-auth gate strictly for TS.43 EAP-AKA
            suExec("setprop persist.gmscompat.allow_icc_auth 1");

            ExtractedConfig extracted = runHeadlessProvisioningAndPoll(cb);
            suExec("setprop persist.gmscompat.allow_icc_auth 0");

            if (extracted == null || TextUtils.isEmpty(extracted.configJson)) {
                if (extracted != null && !TextUtils.isEmpty(extracted.error)) {
                    failReason = extracted.error;
                } else {
                    failReason = "RCS registration did not return an active token. Ensure cellular signal is active and try again.";
                }
            } else {
                // --- Step 4: Save credentials & verify HTTPS re-provisioning ---
                emit(cb, 4, "Verifying HTTPS renewal",
                        "Saving token locally and fetching Tachygram token over HTTPS...");
                checkCancelled();

                String scrubbed = WaveRcsAcsClient.saveFromBootstrapJson(
                        ctx, extracted.configJson, extracted.acsUrl);
                msisdn = WaveRcsAcsClient.getMsisdn(ctx);

                try {
                    String refreshed = WaveRcsAcsClient.refreshViaHttps(ctx);
                    if (!TextUtils.isEmpty(refreshed)) {
                        scrubbed = refreshed;
                        httpsVerified = true;
                        msisdn = WaveRcsAcsClient.getMsisdn(ctx);
                    }
                } catch (Throwable t) {
                    Log.w(TAG, "post-bootstrap HTTPS verification warning: " + t.getMessage());
                    if (TextUtils.isEmpty(scrubbed)) {
                        throw new IllegalStateException("HTTPS token fetch failed: " + t.getMessage());
                    }
                }

                // --- Step 5: Remove Google Play Services & clean up ---
                emit(cb, 5, "Removing Google Play Services",
                        "Uninstalling temporary Google apps and restoring Messages...");
                cleanupTemporaryPackages();
                touchedSystem = false;
                googleRemoved = !hasAnyGooglePackagesInstalled();

                // --- Step 6: Connect RCS on imsg-server ---
                emit(cb, 6, "Connecting RCS",
                        "Sending transport token to your server...");
                if (host != null && !TextUtils.isEmpty(scrubbed)) {
                    host.pushRcsCredentials(scrubbed);
                    host.scheduleRcsAutoRefresh();
                    // Wait briefly for server to report connected (if paired & online)
                    for (int i = 0; i < 16 && !cancelled.get(); i++) {
                        if (host.isRcsConnected()) {
                            serverConnected = true;
                            break;
                        }
                        sleepQuiet(500L);
                    }
                }
                return new Result(true, msisdn, httpsVerified, googleRemoved, serverConnected, null);
            }
        } catch (InterruptedException ie) {
            failReason = "Setup cancelled.";
        } catch (Throwable t) {
            Log.e(TAG, "RCS bootstrap failed", t);
            failReason = t.getMessage() != null ? t.getMessage() : t.getClass().getSimpleName();
        } finally {
            if (touchedSystem) {
                emit(cb, 5, "Cleaning up",
                        "Removing temporary Google apps and restoring Messages...");
                cleanupTemporaryPackages();
            } else {
                // Always double-check narrow gate is closed
                try { suExec("setprop persist.gmscompat.allow_icc_auth 0"); } catch (Throwable ignored) {}
            }
            googleRemoved = !hasAnyGooglePackagesInstalled();
        }

        return new Result(false, msisdn, httpsVerified, googleRemoved, serverConnected,
                TextUtils.isEmpty(failReason) ? "RCS setup failed." : failReason);
    }

    private void cleanupTemporaryPackages() {
        try {
            suExec("setprop persist.gmscompat.allow_icc_auth 0");
        } catch (Throwable ignored) {}
        try {
            setDefaultSmsApp(PKG_BMMS, ACT_BMMS);
        } catch (Throwable t) {
            Log.w(TAG, "restore default SMS app failed: " + t.getMessage());
        }
        try {
            suExec("pm disable " + PKG_GMS + "/com.google.android.gms.mdm.receivers.MdmDeviceAdminReceiver 2>/dev/null || true; "
                    + "dumpsys deviceidle whitelist -" + PKG_GMS + " -" + PKG_GSF + " -" + PKG_BUGLE + " >/dev/null 2>&1 || true");
        } catch (Throwable ignored) {}
        String[] pkgs = new String[]{PKG_BUGLE, PKG_VENDING, PKG_GMS, PKG_GSF};
        for (String pkg : pkgs) {
            try {
                if (isPackageInstalled(pkg)) {
                    suExec("am force-stop " + pkg + " 2>/dev/null || true; pm uninstall " + pkg + " >/dev/null 2>&1 || true");
                }
            } catch (Throwable t) {
                Log.w(TAG, "uninstall " + pkg + " failed: " + t.getMessage());
            }
        }
        // Re-assert BMms as default SMS app after uninstalling Bugle
        try {
            setDefaultSmsApp(PKG_BMMS, ACT_BMMS);
        } catch (Throwable ignored) {}
    }

    private void runHeadlessCheckin() throws Exception {
        // If Checkin already succeeded with android_id, no need to wait long
        String checkCmd = "grep -o '<string name=\"android_id\">[0-9]*</string>' "
                + "/data/data/" + PKG_GMS + "/shared_prefs/Checkin.xml "
                + "/data/data/" + PKG_GMS + "/shared_prefs/CheckinService.xml 2>/dev/null || true";
        String existing = suOut(checkCmd);
        if (!TextUtils.isEmpty(existing.trim())) {
            return;
        }
        suExec("am broadcast -a android.server.checkin.CHECKIN -n " + PKG_GMS
                + "/.checkin.CheckinServiceTriggerReceiver -f 0x01000020 >/dev/null 2>&1 || true");
        for (int i = 0; i < 20; i++) {
            checkCancelled();
            sleepQuiet(2000L);
            String chk = suOut(checkCmd);
            if (!TextUtils.isEmpty(chk.trim())) {
                Log.i(TAG, "headless GMS Check-In succeeded at " + ((i + 1) * 2) + "s");
                return;
            }
            if (i == 6 || i == 13) {
                suExec("am broadcast -a android.server.checkin.CHECKIN -n " + PKG_GMS
                        + "/.checkin.CheckinServiceTriggerReceiver -f 0x01000020 >/dev/null 2>&1 || true");
            }
        }
        Log.w(TAG, "GMS Check-In did not populate Checkin.xml within 40s; continuing anyway");
    }

    private static final class ExtractedConfig {
        final String configJson;
        final String acsUrl;
        final String error;
        ExtractedConfig(String configJson, String acsUrl, String error) {
            this.configJson = configJson;
            this.acsUrl = acsUrl;
            this.error = error;
        }
    }

    private ExtractedConfig runHeadlessProvisioningAndPoll(ProgressListener cb) throws Exception {
        // Clear logcat marker so we can detect Constellation rate limits cleanly.
        try { suExec("logcat -c 2>/dev/null || true"); } catch (Throwable ignored) {}

        // Trigger both modern (SetupWizard) and 2023 (DefaultSms + RcsProvisioningBroadcastReceiver)
        // headless receivers so whichever bootstrap Bugle APK is staged initiates provisioning.
        triggerBugleBroadcasts();

        boolean waitedPhenotype = false;
        for (int i = 0; i < 45; i++) {
            checkCancelled();
            sleepQuiet(2000L);

            ExtractedConfig cfg = tryReadActiveConfigFromBugle();
            if (cfg != null) {
                Log.i(TAG, "extracted active RCS config from Bugle at " + ((i + 1) * 2) + "s");
                return cfg;
            }

            // Once Heterodyne finishes populating PhenotypePrefs.xml (>10KB), re-trigger cleanly
            // after clearing WorkManager backoff so provisioning starts immediately.
            if (!waitedPhenotype && i >= 6 && i <= 18) {
                String sz = suOut("stat -c %s /data/data/" + PKG_BUGLE + "/shared_prefs/PhenotypePrefs.xml 2>/dev/null || echo 0").trim();
                long bytes = 0L;
                try { bytes = Long.parseLong(sz); } catch (Throwable ignored) {}
                if (bytes > 10000L) {
                    waitedPhenotype = true;
                    suExec("am force-stop " + PKG_BUGLE + " 2>/dev/null || true; "
                            + "rm -f /data/data/" + PKG_BUGLE + "/no_backup/androidx.work.workdb* "
                            + "/data/data/" + PKG_BUGLE + "/shared_prefs/provisioning_engine_state_cache_*.pref.xml");
                    triggerBugleBroadcasts();
                }
            }

            if (i == 6 || i == 14 || i == 26) {
                String rateLimit = suOut("logcat -d | grep -i 'resource_exhausted' | tail -n 1 || true").trim();
                if (!TextUtils.isEmpty(rateLimit)) {
                    Log.w(TAG, "Constellation verification rate-limited: " + rateLimit);
                    return new ExtractedConfig(null, null,
                            "Google temporarily rate-limited phone verification on this number. Please wait and try again later.");
                }
                emit(cb, 3, "Registering RCS",
                        "Waiting for carrier & Google attestation (" + ((i + 1) * 2) + "s)...");
                triggerBugleBroadcasts();
            }
        }
        String rateLimit = suOut("logcat -d | grep -i 'resource_exhausted' | tail -n 1 || true").trim();
        if (!TextUtils.isEmpty(rateLimit)) {
            return new ExtractedConfig(null, null,
                    "Google temporarily rate-limited phone verification on this number. Please wait and try again later.");
        }
        return null;
    }

    private void triggerBugleBroadcasts() throws Exception {
        String cmd =
                "am broadcast -n " + PKG_BUGLE + "/.shared.receiver.DefaultSmsPackageChangedReceiver "
                        + "-a android.provider.action.DEFAULT_SMS_PACKAGE_CHANGED -f 0x01000020 "
                        + "--ez android.provider.extra.IS_DEFAULT_SMS_APP true >/dev/null 2>&1 || true; "
                + "sleep 2; "
                + "am broadcast -n " + PKG_BUGLE + "/.shared.rcsprovisioning.setupwizard.SetupWizardRcsProvisioningReceiver_Receiver "
                        + "-a com.google.android.apps.messaging.SETUP_WIZARD_RCS_PROVISIONING -f 0x01000020 >/dev/null 2>&1 || true; "
                + "am broadcast -n " + PKG_BUGLE + "/.rcsprovisioning.RcsProvisioningBroadcastReceiver "
                        + "-a rcs.intent.action.rcsConfigRefresh -f 0x01000020 >/dev/null 2>&1 || true";
        suExec(cmd);
    }

    private void writeBugleConsentPrefs(TelephonyManager tm) {
        String iccid = "";
        String msisdn = "";
        try {
            if (tm != null) {
                String rawIcc = tm.getSimSerialNumber();
                if (rawIcc != null) iccid = rawIcc.replaceAll("[^0-9A-Za-z]", "");
                String rawNum = tm.getLine1Number();
                if (!TextUtils.isEmpty(rawNum)) {
                    String digits = rawNum.replaceAll("[^0-9+]", "");
                    if (digits.startsWith("+")) msisdn = digits;
                    else if (digits.length() == 10) msisdn = "+1" + digits;
                    else if (digits.length() == 11 && digits.startsWith("1")) msisdn = "+" + digits;
                    else if (!digits.isEmpty()) msisdn = "+" + digits;
                }
            }
        } catch (Throwable ignored) {}

        StringBuilder msisdnLines = new StringBuilder();
        if (!TextUtils.isEmpty(msisdn)) {
            msisdnLines.append("    <string name=\"manual_msisdn_entered_phone_number\">")
                    .append(msisdn).append("</string>\n");
            if (!TextUtils.isEmpty(iccid)) {
                msisdnLines.append("    <string name=\"manual_msisdn_entered_phone_number_for_sim_")
                        .append(iccid).append("\">").append(msisdn).append("</string>\n");
            }
        }

        String script =
                "am force-stop " + PKG_BUGLE + " 2>/dev/null || true; "
                + "UID=$(stat -c %u /data/data/" + PKG_BUGLE + " 2>/dev/null); "
                + "GID=$(stat -c %g /data/data/" + PKG_BUGLE + " 2>/dev/null); "
                + "set -- $(ls -Zd /data/data/" + PKG_BUGLE + " 2>/dev/null); CTX=\"$1\"; "
                + "mkdir -p /data/data/" + PKG_BUGLE + "/shared_prefs; "
                + "[ -n \"$UID\" ] && chown ${UID}:${GID} /data/data/" + PKG_BUGLE + "/shared_prefs; "
                + "[ -n \"$CTX\" ] && chcon \"$CTX\" /data/data/" + PKG_BUGLE + "/shared_prefs 2>/dev/null || true; "
                + "cat << 'EOF' > /data/data/" + PKG_BUGLE + "/shared_prefs/bugle.xml\n"
                + "<?xml version='1.0' encoding='utf-8' standalone='yes' ?>\n"
                + "<map>\n"
                + "    <boolean name=\"enable_rcs\" value=\"true\" />\n"
                + "    <boolean name=\"should_show_google_tos_prompt\" value=\"false\" />\n"
                + "    <boolean name=\"did_show_google_tos_prompt\" value=\"true\" />\n"
                + "    <boolean name=\"USER_ACCEPTED_UPSELL\" value=\"true\" />\n"
                + "    <int name=\"rcs_tos_state\" value=\"2\" />\n"
                + msisdnLines.toString()
                + "    <int name=\"shared_preferences_version\" value=\"2\" />\n"
                + "</map>\n"
                + "EOF\n"
                + "[ -n \"$UID\" ] && chown ${UID}:${GID} /data/data/" + PKG_BUGLE + "/shared_prefs/bugle.xml; "
                + "chmod 660 /data/data/" + PKG_BUGLE + "/shared_prefs/bugle.xml; "
                + "[ -n \"$CTX\" ] && chcon \"$CTX\" /data/data/" + PKG_BUGLE + "/shared_prefs/bugle.xml 2>/dev/null || true; "
                + "rm -f /data/data/" + PKG_BUGLE + "/no_backup/androidx.work.workdb* "
                + "/data/data/" + PKG_BUGLE + "/shared_prefs/provisioning_engine_state_cache_*.pref.xml";
        try { suExec(script); } catch (Throwable t) {
            Log.w(TAG, "writeBugleConsentPrefs failed: " + t.getMessage());
        }
    }

    private void disableGmsUnneededComponents() {
        StringBuilder sb = new StringBuilder();
        for (String c : GMS_DISABLED_COMPONENTS) {
            sb.append("pm disable ").append(c).append(" 2>/dev/null || true; ");
        }
        try { suExec(sb.toString()); } catch (Throwable ignored) {}
    }

    private void grantTemporaryConstellationPerms() {
        String[] perms = new String[]{
                "READ_PHONE_STATE", "SEND_SMS", "RECEIVE_SMS", "READ_SMS"
        };
        StringBuilder sb = new StringBuilder();
        for (String p : perms) {
            sb.append("pm grant ").append(PKG_GMS).append(" android.permission.").append(p)
                    .append(" 2>/dev/null || true; ");
        }
        try { suExec(sb.toString()); } catch (Throwable ignored) {}
    }

    private ExtractedConfig tryReadActiveConfigFromBugle() {
        String[] paths = new String[]{
                "/data/data/" + PKG_BUGLE + "/shared_prefs/provisioning_engine_state_cache_*.pref.xml",
                "/data/data/" + PKG_BUGLE + "/shared_prefs/bugle.xml"
        };
        for (String glob : paths) {
            try {
                String xml = suOut("cat " + glob + " 2>/dev/null || true");
                if (TextUtils.isEmpty(xml)) continue;
                String cfgJson = extractXmlStringPrefix(xml, "provisioning_engine_rcs_configuration");
                if (TextUtils.isEmpty(cfgJson)) continue;
                JSONObject j = new JSONObject(cfgJson);
                int ver = j.optInt("mVersion", 0);
                String tachyonTok = j.optString("mTachyonAuthToken", "");
                String acsTok = "";
                Object tokObj = j.opt("mToken");
                if (tokObj instanceof JSONObject) {
                    acsTok = ((JSONObject) tokObj).optString("mValue", "");
                }
                if (ver > 0 && (!TextUtils.isEmpty(tachyonTok) || !TextUtils.isEmpty(acsTok))) {
                    String acsUrl = extractXmlStringPrefix(xml, "provisioning_engine_acs_url");
                    return new ExtractedConfig(cfgJson, acsUrl, null);
                }
            } catch (Throwable ignored) {}
        }
        return null;
    }

    private void setDefaultSmsApp(String pkg, String activityClass) throws Exception {
        String apkPath = ctx.getApplicationInfo().sourceDir;
        StringBuilder cmd = new StringBuilder();
        if (!TextUtils.isEmpty(apkPath)) {
            cmd.append("CLASSPATH=").append(apkPath)
                    .append(" app_process /system/bin com.android.mms.wave.WaveRcsSmsHelper ")
                    .append(pkg).append(' ').append(activityClass)
                    .append(" >/dev/null 2>&1 || true; ");
        }
        cmd.append("content call --uri content://settings/secure --method PUT_secure ")
                .append("--arg sms_default_application --extra value:s:").append(pkg)
                .append(" >/dev/null 2>&1 || true; ");
        cmd.append("settings put secure sms_default_application ").append(pkg)
                .append(" >/dev/null 2>&1 || true; ");
        cmd.append("cmd appops set ").append(pkg).append(" WRITE_SMS allow >/dev/null 2>&1 || true; ");
        if (!PKG_BMMS.equals(pkg)) {
            cmd.append("cmd appops set ").append(PKG_BMMS).append(" WRITE_SMS ignore >/dev/null 2>&1 || true; ");
        }
        suExec(cmd.toString());
    }

    private void configureDenyList() {
        String cmd =
                "magisk --denylist enable 2>/dev/null || true; "
                + "magisk --denylist add " + PKG_GMS + " 2>/dev/null || true; "
                + "magisk --denylist add " + PKG_GMS + " " + PKG_GMS + ".unstable 2>/dev/null || true; "
                + "magisk --denylist add " + PKG_GMS + " " + PKG_GMS + ".persistent 2>/dev/null || true; "
                + "magisk --denylist add " + PKG_GMS + " " + PKG_GMS + ".ui 2>/dev/null || true; "
                + "magisk --denylist add " + PKG_GSF + " 2>/dev/null || true; "
                + "magisk --denylist add " + PKG_VENDING + " 2>/dev/null || true; "
                + "magisk --denylist add " + PKG_BUGLE + " 2>/dev/null || true; "
                + "magisk --denylist add " + PKG_BUGLE + " " + PKG_BUGLE + ":rcs 2>/dev/null || true";
        try { suExec(cmd); } catch (Throwable ignored) {}
    }

    private void grantMinimalBuglePerms() {
        // Grant ONLY phone/SMS permissions needed for SIM-based RCS registration (no Contacts,
        // Location, Camera, Microphone, or Storage permissions granted).
        String[] perms = new String[]{
                "READ_PHONE_STATE", "READ_PHONE_NUMBERS",
                "SEND_SMS", "READ_SMS", "RECEIVE_SMS", "RECEIVE_MMS", "RECEIVE_WAP_PUSH"
        };
        StringBuilder sb = new StringBuilder();
        for (String p : perms) {
            sb.append("pm grant ").append(PKG_BUGLE).append(" android.permission.").append(p)
                    .append(" 2>/dev/null || true; ");
        }
        try { suExec(sb.toString()); } catch (Throwable ignored) {}
    }

    private void installApkOrThrow(String path, String label) throws Exception {
        String out = suOut("pm install -r '" + path.replace("'", "'\\''") + "' 2>&1");
        if (!out.contains("Success")) {
            throw new IllegalStateException("Failed to install " + label + ": " + out.trim());
        }
    }

    private boolean isPackageInstalled(String pkg) {
        try {
            String out = suOut("pm path " + pkg + " 2>/dev/null || true");
            return out.contains("package:");
        } catch (Throwable ignored) {
            return false;
        }
    }

    private String findFirstApk(String... names) {
        for (String n : names) {
            String p = findApk(n);
            if (!TextUtils.isEmpty(p)) return p;
        }
        return null;
    }

    private String findApk(String name) {
        for (String dir : BOOTSTRAP_DIRS) {
            String full = dir + "/" + name;
            try {
                String res = suOut("[ -s '" + full + "' ] && echo YES || true");
                if (res.contains("YES")) return full;
            } catch (Throwable ignored) {}
        }
        return null;
    }

    private static String extractXmlStringPrefix(String xml, String prefix) {
        int idx = xml.indexOf("name=\"" + prefix);
        if (idx < 0) return null;
        int gt = xml.indexOf('>', idx);
        int end = xml.indexOf("</string>", gt);
        if (gt < 0 || end < 0) return null;
        return xml.substring(gt + 1, end).trim()
                .replace("&quot;", "\"")
                .replace("&amp;", "&")
                .replace("&lt;", "<")
                .replace("&gt;", ">")
                .replace("&apos;", "'");
    }

    private void emit(ProgressListener cb, int step, String title, String detail) {
        Log.i(TAG, "[" + step + "/" + TOTAL_STEPS + "] " + title + " - " + detail);
        if (cb != null) cb.onProgress(step, TOTAL_STEPS, title, detail);
    }

    private void checkCancelled() throws InterruptedException {
        if (cancelled.get() || Thread.currentThread().isInterrupted()) {
            throw new InterruptedException("Cancelled");
        }
    }

    private void sleepQuiet(long ms) throws InterruptedException {
        checkCancelled();
        Thread.sleep(ms);
        checkCancelled();
    }

    private static void suExec(String script) throws Exception {
        suOut(script);
    }

    private static String suOut(String script) throws Exception {
        ProcessBuilder pb = new ProcessBuilder("su", "-c", "sh");
        pb.redirectErrorStream(true);
        Process p = pb.start();
        try {
            OutputStream os = p.getOutputStream();
            os.write((script + "\nexit\n").getBytes(StandardCharsets.UTF_8));
            os.flush();
            os.close();
            String out = readAllUtf8(p.getInputStream());
            p.waitFor();
            return out;
        } finally {
            try { p.destroy(); } catch (Throwable ignored) {}
        }
    }

    private static String readAllUtf8(InputStream in) throws Exception {
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        byte[] buf = new byte[4096];
        int n;
        while ((n = in.read(buf)) > 0) {
            out.write(buf, 0, n);
            if (out.size() > 262144) break;
        }
        return new String(out.toByteArray(), StandardCharsets.UTF_8);
    }
}
