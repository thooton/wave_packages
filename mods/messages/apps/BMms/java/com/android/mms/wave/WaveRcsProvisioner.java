package com.android.mms.wave;

import android.content.Context;
import android.os.SystemClock;
import android.telephony.TelephonyManager;
import android.text.TextUtils;
import android.util.Base64;
import android.util.Log;

import org.json.JSONObject;

import java.io.BufferedInputStream;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.security.KeyPair;
import java.security.KeyPairGenerator;
import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.atomic.AtomicBoolean;

import javax.net.ssl.HttpsURLConnection;

/**
 * FEAT(rcs): Headless, privacy-preserving one-time RCS bootstrap orchestrator.
 *
 * Lifecycle (runs completely in the background — never launches Google Play Services or
 * Google Messages UI):
 *   1. Verify SIM, root, network, and staged bootstrap APKs.
 *   2. Temporarily install sandboxed GSF + GMS. The patched TeleService guard presents a
 *      GSMA-valid 15-digit Luhn-padded IMEI to sandboxed packages (Sonim's raw IMEI is 14
 *      digits), so GMS Check-In succeeds with SIM/carrier info once READ_PHONE_STATE is
 *      granted. That lets Phenotype deliver carrier-specific RcsFlags to Google Messages for
 *      any carrier. Open the narrow settings-write gate
 *      (`persist.gmscompat.rcs_setup_active=1`) so GMS's initialization writes to
 *      Settings.Secure/Global do not kill the sandboxed process.
 *   3. Temporarily install Google Messages, enable narrow SIM-auth gate
 *      (`persist.gmscompat.allow_icc_auth=1`), run headless RCS provisioning, and extract
 *      the rotating ACS token + Tachygram transport config.
 *   4. Persist the rotating ACS token locally in BMms private storage and verify pure-HTTPS
 *      re-provisioning works independently.
 *   5. Always (even on error or cancel) disable `persist.gmscompat.rcs_setup_active` and
 *      `persist.gmscompat.allow_icc_auth`, restore `com.android.mms` as the default SMS app, and
 *      uninstall all temporary Google packages.
 *   6. Push ONLY scrubbed Tachygram transport credentials to mm-server and arm automatic
 *      HTTPS renewal.
 */
public final class WaveRcsProvisioner {
    private static final String TAG = "WaveRcsProv";
    public static final int TOTAL_STEPS = 6;
    /** Step 5 is reported with this title when setup failed or was cancelled and is being undone. */
    public static final String CLEANUP_TITLE = "Cleaning up";

    private static final String[] BOOTSTRAP_DIRS = new String[]{
            "/data/adb/rcs_bootstrap",
            "/data/adb/modules/messages_improved/rcs_bootstrap",
            "/data/local/tmp"
    };

    // Verified genuine Google-signed ARM32 (armeabi-v7a) APK hashes matching mm-server and the
    // public release that serves those exact builds.
    private static final String SHA256_GSF =
            "20a2ce3c44305a20c6d6c2d6805152083a15b15c5b1defc81dd64d4167806e69";
    private static final String SHA256_GMS =
            "400c1f4b34104547aec134037aeb5ba7ba4d842e6da2f0dac1d4f8b57df9375f";
    private static final String SHA256_BUGLE =
            "a3a63f77f74f4674da77ac279151452ee30ba43e1de767457047373879ea7b9d";

    private static final String DOWNLOAD_CACHE_SUBDIR = "wave_rcs_bootstrap";

    /**
     * Public release that hosts the three pinned bootstrap APKs as assets, so a clean phone can
     * set up RCS with neither a bridge server nor a mirror (`mm-server` can stage the same files
     * for offline servers with `rcs-bootstrap fetch`, which defaults to this release).
     */
    public static final String DEFAULT_BOOTSTRAP_BASE_URL =
            "https://github.com/thooton/modern-messages/releases/download/rcs-bootstrap";

    private static final String PKG_GMS = "com.google.android.gms";
    private static final String PKG_GSF = "com.google.android.gsf";
    private static final String PKG_BUGLE = "com.google.android.apps.messaging";
    private static final String[] BOOTSTRAP_PACKAGES = {PKG_BUGLE, PKG_GMS, PKG_GSF};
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
    private final WaveMmHost host;
    private final WaveSetupLog fallbackLog = new WaveSetupLog();
    private final AtomicBoolean cancelled = new AtomicBoolean(false);
    private volatile Thread worker;
    private volatile WaveRcsOtpSmsWatcher otpWatcher;
    /** Logcat epoch timestamp when this run first started Google Messages. */
    private volatile String bugleStartedAt = "0.000";
    private String lastEmitStep = "";

    public WaveRcsProvisioner(Context ctx, WaveMmHost host) {
        this.ctx = ctx.getApplicationContext();
        this.host = host;
    }

    private WaveSetupLog log() {
        return host != null ? host.rcsSetupLog() : fallbackLog;
    }

    private void record(String message) {
        log().add(message);
    }

    private void record(String message, Throwable error) {
        log().add(message, error);
    }

    public void cancel() {
        record("Cancel requested by user.");
        cancelled.set(true);
        Thread t = worker;
        if (t != null) t.interrupt();
    }

    // Setup changes system-wide state (default SMS app, packages and access gates).
    // A recreated wizard must not start a second worker while the first is cleaning up.
    private static final java.util.concurrent.Semaphore SETUP_SLOT = new java.util.concurrent.Semaphore(1);

    public void start(final ProgressListener listener) {
        if (!SETUP_SLOT.tryAcquire()) {
            if (listener != null) {
                listener.onComplete(new Result(false, "", false, false, false,
                        "RCS setup is already running. Wait for it to finish before trying again."));
            }
            return;
        }
        boolean started = false;
        try {
            startWorker(listener);
            started = true;
        } finally {
            if (!started) SETUP_SLOT.release();
        }
    }

    private void startWorker(final ProgressListener listener) {
        WaveMmConfig cfg = host != null ? host.config() : new WaveMmConfig(ctx);
        log().begin(WaveSetupLog.deviceHeader(ctx, "RCS setup")
                + "\nMode: " + WaveMmConfig.modeLabel(cfg.getRcsMode())
                + "\nBridge server paired: " + cfg.isServerPaired());
        record("RCS setup started.");
        lastEmitStep = "";
        Thread t = new Thread(new Runnable() {
            @Override
            public void run() {
                final Result r;
                try {
                    r = runInternal(listener);
                    record("Result: " + (r.ok ? "ready" : "failed")
                            + (TextUtils.isEmpty(r.error) ? "" : " — " + r.error));
                } finally {
                    worker = null;
                    SETUP_SLOT.release();
                }
                if (listener != null) {
                    listener.onComplete(r);
                }
            }
        }, "wave-rcs-provision");
        worker = t;
        t.start();
    }

    private static String existingBootstrapPackage() throws Exception {
        String packages = suOut("pm list packages").trim();
        if (TextUtils.isEmpty(packages)) {
            throw new IOException("Could not verify the installed apps before RCS setup");
        }
        java.util.Set<String> installed = new java.util.HashSet<>(
                java.util.Arrays.asList(packages.split("\\r?\\n")));
        if (!installed.contains("package:" + PKG_BMMS)) {
            throw new IOException("Could not verify the installed apps before RCS setup");
        }
        for (String pkg : BOOTSTRAP_PACKAGES) {
            if (installed.contains("package:" + pkg)) return pkg;
        }
        return null;
    }

    private static boolean hasAnyGooglePackagesInstalled() {
        try {
            return existingBootstrapPackage() != null;
        } catch (Exception e) {
            // An unavailable package manager is not evidence that cleanup succeeded.
            return true;
        }
    }

    private Result runInternal(ProgressListener cb) {
        boolean touchedSystem = false;
        List<String> installedBySetup = new ArrayList<>();
        boolean httpsVerified = false;
        boolean googleRemoved = false;
        boolean serverConnected = false;
        String msisdn = "";
        String failReason = null;
        WaveRcsAcsClient.BootstrapStore credentials = null;

        try {
            // --- Step 1: Check prerequisites ---
            emit(cb, 1, "Checking device & SIM", "Verifying SIM card and bootstrap packages...");
            checkCancelled();

            String idOut = suOut("id");
            if (!idOut.contains("uid=0")) {
                record("Root check failed: " + idOut.trim());
                return new Result(false, "", false, true, false,
                        "Root access (su) is required for temporary setup.");
            }

            recordRootHidingState();

            TelephonyManager tm = (TelephonyManager) ctx.getSystemService(Context.TELEPHONY_SERVICE);
            if (tm == null || tm.getSimState() != TelephonyManager.SIM_STATE_READY) {
                record("SIM check failed: " + (tm == null ? "no TelephonyManager"
                        : "state=" + tm.getSimState() + " (ready is " + TelephonyManager.SIM_STATE_READY + ")"));
                return new Result(false, "", false, true, false,
                        "No active SIM card detected.");
            }

            // Test hook (root-only property): run the carrier SMS-code flow and HTTPS renewal
            // against a mock ACS instead of the carrier, without installing Google apps or
            // touching the bridge server. Used to exercise carrier behaviours end to end.
            if (WaveRcsTestBuild.ENABLED) {
                String mockAcs = suOut("getprop persist.wave.rcs_mock_acs").trim();
                if (!TextUtils.isEmpty(mockAcs)) {
                    if (!WaveRcsAcsClient.isMockEndpoint(mockAcs)) {
                        throw new IOException("The mock ACS must use an IPv4 loopback URL");
                    }
                    return runMockCarrier(cb, mockAcs);
                }
            }

            String existing = existingBootstrapPackage();
            if (existing != null) {
                throw new IOException("RCS setup needs a clean bootstrap environment. " + existing
                        + " is already installed and was left unchanged.");
            }

            String gsfApk = findVerifiedApk("gsf.apk", SHA256_GSF);
            String gmsApk = findFirstVerifiedApk(SHA256_GMS, "gms.apk", "gms26.apk", "gms2325.apk");
            String bugleApk = findFirstVerifiedApk(SHA256_BUGLE,
                    "bugle_bootstrap.apk", "bugle23.apk", "bugle.apk");
            record("Bootstrap files: GSF=" + (TextUtils.isEmpty(gsfApk) ? "missing" : gsfApk)
                    + ", GMS=" + (TextUtils.isEmpty(gmsApk) ? "missing" : gmsApk)
                    + ", RCS helper=" + (TextUtils.isEmpty(bugleApk) ? "missing" : bugleApk));

            // Clean-device path: if any temporary bootstrap APK is not pre-staged locally,
            // download it on demand from the paired mm-server over authenticated TLS and
            // delete the cached downloads automatically during cleanup.
            if (TextUtils.isEmpty(gsfApk) || TextUtils.isEmpty(gmsApk) || TextUtils.isEmpty(bugleApk)) {
                if (TextUtils.isEmpty(gsfApk)) {
                    gsfApk = downloadBootstrapApk(cb, "gsf.apk", SHA256_GSF, "Google Services Framework");
                }
                if (TextUtils.isEmpty(gmsApk)) {
                    gmsApk = downloadBootstrapApk(cb, "gms.apk", SHA256_GMS, "Google Play Services");
                }
                if (TextUtils.isEmpty(bugleApk)) {
                    bugleApk = downloadBootstrapApk(cb, "bugle_bootstrap.apk", SHA256_BUGLE, "RCS setup helper");
                }
            }

            // --- Step 2: Temporarily install sandboxed Google Play Services ---
            touchedSystem = true;
            emit(cb, 2, "Installing Google Play Services",
                    "Installing sandboxed (no privileged permissions)...");
            checkCancelled();

            installApkOrThrow(gsfApk, "GSF");
            installedBySetup.add(PKG_GSF);
            checkCancelled();
            installApkOrThrow(gmsApk, "Google Play Services");
            installedBySetup.add(PKG_GMS);
            // Sandboxed GMS has no WRITE_SECURE_SETTINGS. Its modules write
            // Settings.Secure/Global during initialization (usage reporting, nearby sharing,
            // etc.); uncaught SecurityExceptions kill the GMS process and stop Phenotype and
            // RCS provisioning. The patched stock SettingsProvider drops those writes as no-ops
            // while this setup-scoped property is set, without granting GMS any permission.
            suExec("settings put global multi_cb 0 >/dev/null 2>&1 || true; "
                    + "setprop persist.gmscompat.rcs_setup_active 1");
            record("Seeded Settings.Global.multi_cb=0 and enabled temporary no-op handling for sandboxed GMS settings writes.");

            // Privacy + Android 8.1 / XP3800 compatibility:
            // - Disable GMS MDM device admin (prevents uninstall lock) and GMS location services
            //   (prevents LOCATION_HARDWARE crash loop AND prevents location tracking).
            // - Add temporary Doze exemption (zero privacy permissions) so Android 8.1 allows
            //   background Check-In/Phenotype/DroidGuard services without launching any UI.
            // - Grant READ_PHONE_STATE before Check-In: GMS needs it to report the SIM carrier
            //   and device info. The stock-signed TeleService guard pads Sonim's 14-digit IMEI
            //   with its Luhn check digit for sandboxed Google packages so Check-In accepts it.
            disableGmsUnneededComponents();
            suExec("dumpsys deviceidle whitelist +" + PKG_GMS + " +" + PKG_GSF + " >/dev/null 2>&1 || true; "
                    + "cmd appops set " + PKG_GMS + " RUN_IN_BACKGROUND allow >/dev/null 2>&1 || true; "
                    + "cmd appops set " + PKG_GSF + " RUN_IN_BACKGROUND allow >/dev/null 2>&1 || true; "
                    + "cmd appops set " + PKG_GMS + " READ_PHONE_STATE allow >/dev/null 2>&1 || true; "
                    + "cmd appops set " + PKG_GMS + " WRITE_SMS allow >/dev/null 2>&1 || true; "
                    + "cmd appops set " + PKG_GMS + " SEND_SMS allow >/dev/null 2>&1 || true; "
                    + "cmd appops set " + PKG_GMS + " READ_SMS allow >/dev/null 2>&1 || true; "
                    + "cmd appops set " + PKG_GMS + " RECEIVE_SMS allow >/dev/null 2>&1 || true; "
                    + "pm grant " + PKG_GMS + " android.permission.READ_PHONE_STATE 2>/dev/null || true");
            configureDenyList();
            seedGmsInstanceIdentity();

            emit(cb, 2, "Initializing Play Services",
                    "Running background device check-in (no UI)...");
            checkCancelled();
            runHeadlessCheckin();

            // --- Step 3: Background RCS registration ---
            emit(cb, 3, "Registering RCS",
                    "Installing temporary carrier provisioning helper...");
            checkCancelled();
            installApkOrThrow(bugleApk, "RCS helper");
            installedBySetup.add(PKG_BUGLE);
            suExec("dumpsys deviceidle whitelist +" + PKG_BUGLE + " >/dev/null 2>&1 || true; "
                    + "cmd appops set " + PKG_BUGLE + " RUN_IN_BACKGROUND allow >/dev/null 2>&1 || true");
            configureDenyList();
            grantMinimalBuglePerms();

            // Google Messages registers the carrier config package with Phenotype when it starts,
            // and GMS then fetches the carrier's settings. Wait for them before letting Google
            // Messages evaluate RCS availability: if it starts first it caches
            // DISABLED_VIA_GSERVICES and never schedules provisioning.
            emit(cb, 3, "Registering RCS", "Getting this carrier's RCS settings from Google...");
            // Google Messages registers the carrier config package (com.google.android.ims.library)
            // only once it is the default SMS app with RCS consent and its RCS engine is
            // triggered; until then GMS never fetches the carrier's settings.
            setDefaultSmsApp(PKG_BUGLE, ACT_BUGLE);
            writeBugleConsentPrefs(tm);
            String simOperator = tm.getSimOperator();
            WaveRcsCarrierFlags flags = waitForCarrierFlags(cb, simOperator);
            String carrierAcsUrl = flags.isReadyFor(simOperator)
                    ? flags.acsUrl : WaveRcsAcsClient.resolveDefaultAcsUrl(ctx);
            if (!flags.isReadyFor(simOperator)) {
                record(TextUtils.isEmpty(carrierAcsUrl)
                        ? "No fallback RCS server is known for this SIM."
                        : "Using the known fallback RCS server for this SIM.");
            }

            credentials = new WaveRcsAcsClient.BootstrapStore(ctx);
            Context stage = credentials.stage;
            String scrubbed = null;
            boolean haveConfig = false;
            String googlePathError = null;
            String bugleSeedJson = null;
            boolean phoneRegMissing = false;
            String existingAcs = WaveRcsAcsClient.getAcsUrl(ctx);
            String existingHost = WaveRcsAcsEndpoint.hostForLog(existingAcs);
            String carrierHost = WaveRcsAcsEndpoint.hostForLog(carrierAcsUrl);
            boolean sameAcs = !TextUtils.isEmpty(existingHost) && !TextUtils.isEmpty(carrierHost)
                    && existingHost.equalsIgnoreCase(carrierHost);
            long validLeftMs = WaveRcsAcsClient.getValidUntilMs(ctx) - System.currentTimeMillis();
            boolean phoneRegUsable = WaveRcsAcsClient.hasUsablePhoneRegistration(ctx);
            // Reusing the stored carrier config over HTTPS is only safe when this phone already
            // has a usable Tachyon phone registration. Without one, the helper must register
            // using a token minted for its own client identity through carrier verification;
            // an HTTPS-refresh token minted for a newer client is rejected as an invalid
            // identity proof.
            boolean canReuse = phoneRegUsable && WaveRcsAcsClient.isConfigured(ctx) && sameAcs
                    && validLeftMs > 6L * 3600L * 1000L;
            if (!canReuse && flags.usesCarrierOtp()) {
                record("Existing RCS config not reusable (configured="
                        + WaveRcsAcsClient.isConfigured(ctx) + ", sameServer=" + sameAcs
                        + ", validForHours=" + Math.max(0L, validLeftMs / 3600000L)
                        + ", phoneRegistration=" + phoneRegUsable + ").");
            }
            if (canReuse) {
                emit(cb, 3, "Registering RCS",
                        "Refreshing the existing carrier config over HTTPS...");
                checkCancelled();
                credentials.importOwner();
                WaveRcsAcsClient.takeBugleSeedJson();
                try {
                    scrubbed = WaveRcsAcsClient.refreshViaHttps(stage);
                } catch (Exception e) {
                    throw new IOException("Refreshing the existing RCS configuration failed: "
                            + (e.getMessage() != null ? e.getMessage() : e.getClass().getSimpleName()), e);
                }
                bugleSeedJson = WaveRcsAcsClient.takeBugleSeedJson();
                if (TextUtils.isEmpty(scrubbed) || TextUtils.isEmpty(bugleSeedJson)) {
                    throw new IOException("The existing RCS configuration did not return a usable refresh");
                }
                record("Reused the existing RCS config over HTTPS without re-verifying this number.");
                haveConfig = true;
            } else if (!flags.usesCarrierOtp()) {
                emit(cb, 3, "Registering RCS",
                        "Verifying phone number with carrier & Google...");
                checkCancelled();

                // Phase 2 (post-Check-In): grant ONLY standard runtime phone/SMS perms to GMS
                // needed by Constellation phone-number verification (zero privileged/signature
                // perms, zero contacts/location/camera/mic/storage).
                grantTemporaryConstellationPerms();
                // Open narrow temporary SIM-auth gate strictly for TS.43 EAP-AKA and record the
                // verification SMS window start so TelephonyProvider blocks all prior user SMS/MMS.
                suExec("setprop persist.gmscompat.sms_window_ms " + System.currentTimeMillis()
                        + "; setprop persist.gmscompat.allow_icc_auth 1");

                ExtractedConfig extracted = runHeadlessProvisioningAndPoll(cb);
                suExec("setprop persist.gmscompat.allow_icc_auth 0; setprop persist.gmscompat.sms_window_ms 0");

                if (extracted != null && !TextUtils.isEmpty(extracted.configJson)) {
                    scrubbed = WaveRcsAcsClient.saveFromBootstrapJson(
                            stage, extracted.configJson, TextUtils.isEmpty(extracted.acsUrl)
                                    ? carrierAcsUrl : extracted.acsUrl);
                    haveConfig = true;
                    WaveRcsPhoneProto.Info phoneReg = waitForPhoneRegistration(120, true);
                    if (phoneReg != null) {
                        WaveRcsAcsClient.savePhoneRegistration(stage, phoneReg);
                        long left = phoneReg.expiresAtMs > 0
                                ? (phoneReg.expiresAtMs - System.currentTimeMillis()) / 1000L : -1;
                        Log.i(TAG, "exported phone RCS registration from Google Messages "
                                + "(token_len=" + (phoneReg.token == null ? 0 : phoneReg.token.length)
                                + ", expires_in_s=" + left
                                + ", pub_len=" + (phoneReg.publicKey == null ? 0 : phoneReg.publicKey.length)
                                + ", priv_len=" + (phoneReg.privateKey == null ? 0 : phoneReg.privateKey.length) + ")");
                        record("Google Messages completed phone RCS registration.");
                    } else {
                        Log.w(TAG, "Google Messages did not store phone RCS registration within 120s");
                        record("Google Messages did not store phone RCS registration within 120s.");
                        phoneRegMissing = true;
                    }
                } else {
                    String why = extracted != null && !TextUtils.isEmpty(extracted.error)
                            ? extracted.error
                            : "Google Messages did not return an active token within 90 seconds.";
                    googlePathError = why;
                    if (extracted != null && flags.upiKnown && flags.upiEnabled) {
                        // This SIM explicitly requires Google verification. A rate-limit response
                        // cannot be fixed by immediately asking its carrier for another challenge.
                        throw new IOException(why);
                    }
                    record("Google phone-number verification did not produce a config: " + why
                            + " Trying the carrier's SMS verification instead.");
                }
            } else {
                record("This carrier verifies phone numbers with its own SMS code (GSMA RCC.14), "
                        + "so setup talks to the carrier's RCS server directly.");
            }

            if (!haveConfig) {
                emit(cb, 3, "Registering RCS", "Verifying your number with the carrier by text message...");
                checkCancelled();
                try {
                    if (TextUtils.isEmpty(carrierAcsUrl)) {
                        throw new java.io.IOException("No RCS configuration server was provided for this SIM");
                    }
                    WaveRcsAcsClient.takeBugleSeedJson();
                    scrubbed = runCarrierOtpBootstrap(stage, carrierAcsUrl, flags);
                    bugleSeedJson = WaveRcsAcsClient.takeBugleSeedJson();
                } catch (java.io.IOException e) {
                    // For a carrier that verifies through Google, the fallback failing is
                    // expected; the Google path's failure is the one worth reporting.
                    if (googlePathError != null) {
                        throw new IllegalStateException("RCS registration with Google failed: "
                                + googlePathError + " (carrier SMS verification is not available"
                                + " for this carrier either.)", e);
                    }
                    throw e;
                }
                haveConfig = true;
            }

            // Carrier-OTP carriers do not use Google's UPI flow, so the helper never receives a
            // config and never performs Tachyon registration by itself. Seed its provisioning
            // cache from the carrier XML we just obtained, then let its normal startup
            // registration (with real DroidGuard) write the phone token for the bridge.
            if (!TextUtils.isEmpty(bugleSeedJson)) {
                WaveRcsPhoneProto.Info phoneReg = seedBugleConfigForRegistration(
                        tm, stage, bugleSeedJson, carrierAcsUrl);
                if (phoneReg != null) {
                    WaveRcsAcsClient.savePhoneRegistration(stage, phoneReg);
                    long left = phoneReg.expiresAtMs > 0
                            ? (phoneReg.expiresAtMs - System.currentTimeMillis()) / 1000L : -1;
                    Log.i(TAG, "exported phone RCS registration from seeded Google Messages "
                            + "(token_len=" + (phoneReg.token == null ? 0 : phoneReg.token.length)
                            + ", expires_in_s=" + left + ")");
                    record("Google Messages completed phone RCS registration.");
                } else {
                    Log.w(TAG, "seeded Google Messages did not store phone RCS registration within 120s");
                    record("Google Messages did not store phone RCS registration within 120s.");
                    phoneRegMissing = true;
                }
            }

            {
                // --- Step 4: Save credentials & verify HTTPS re-provisioning ---
                emit(cb, 4, "Verifying HTTPS renewal",
                        "Saving token locally and fetching Tachygram token over HTTPS...");
                checkCancelled();

                msisdn = WaveRcsAcsClient.getMsisdn(stage);

                try {
                    String refreshed = WaveRcsAcsClient.refreshViaHttps(stage);
                    if (!TextUtils.isEmpty(refreshed)) {
                        scrubbed = refreshed;
                        httpsVerified = true;
                        msisdn = WaveRcsAcsClient.getMsisdn(stage);
                    }
                } catch (Throwable t) {
                    Log.w(TAG, "post-bootstrap HTTPS verification warning: " + t.getMessage());
                    record("Post-bootstrap HTTPS verification warning", t);
                    if (TextUtils.isEmpty(scrubbed)
                            || WaveRcsAcsClient.getAcsVersion(stage) <= 0) {
                        throw new IllegalStateException("HTTPS token renewal failed for disabled server config: "
                                + t.getMessage());
                    }
                }

                // --- Step 5: Remove Google Play Services & clean up ---
                emit(cb, 5, "Removing Google Play Services",
                        "Uninstalling temporary Google apps and restoring Messages...");
                cleanupTemporaryPackages(installedBySetup);
                touchedSystem = false;
                googleRemoved = !hasAnyGooglePackagesInstalled();

                checkCancelled();
                scrubbed = credentials.publish();

                // Without a Tachyon phone registration, RCS messages cannot be sent (the server
                // answers NEEDS_TACHYGRAM_REGISTER). Keep the carrier config, but report the
                // failure instead of claiming RCS is ready. A retry will re-verify the number
                // because the missing phone registration requires a fresh carrier-issued token.
                if (phoneRegMissing && !WaveRcsAcsClient.hasUsablePhoneRegistration(ctx)) {
                    record("Phone RCS registration is missing; not connecting RCS.");
                    return new Result(false, msisdn, httpsVerified, googleRemoved, false,
                            "Google did not accept this phone's RCS registration, so RCS messages"
                                    + " can't be sent yet. Your carrier RCS settings were saved,"
                                    + " but trying again will verify your number by text message again.");
                }

                // --- Step 6: Connect RCS (Direct on-device or Bridge server) ---
                boolean useDirect = host != null && (host.config().isRcsDirect()
                        || (!host.config().isServerPaired() && WaveLocalCore.isAvailable()));
                if (host != null && host.config().getRcsMode() == WaveMmConfig.MODE_OFF) {
                    host.config().setRcsMode(useDirect
                            ? WaveMmConfig.MODE_DIRECT
                            : (host.config().isServerPaired() ? WaveMmConfig.MODE_SERVER : WaveMmConfig.MODE_DIRECT));
                }
                emit(cb, 6, "Connecting RCS",
                        useDirect ? "Starting on-device RCS connection..." : "Sending transport token to your server...");
                if (host != null && !TextUtils.isEmpty(scrubbed)) {
                    if (host.config().isRcsDirect()) {
                        host.startOrRestart();
                        sleepQuiet(800L);
                    }
                    host.pushRcsCredentials(scrubbed);
                    host.config().clearRcsCapabilities();
                    host.scheduleRcsAutoRefresh();
                    // Wait briefly for Direct core or bridge server to report connected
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
            record("RCS setup cancelled.");
        } catch (Throwable t) {
            Log.e(TAG, "RCS bootstrap failed", t);
            failReason = t.getMessage() != null ? t.getMessage() : t.getClass().getSimpleName();
            record("RCS bootstrap failed", t);
        } finally {
            if (credentials != null) credentials.close();
            if (touchedSystem) {
                emit(cb, 5, CLEANUP_TITLE,
                        "Removing temporary Google apps and restoring Messages...");
                cleanupTemporaryPackages(installedBySetup);
            } else {
                // Always double-check narrow gates are closed
                try { suExec("setprop persist.gmscompat.allow_icc_auth 0; setprop persist.gmscompat.sms_window_ms 0; "
                        + "setprop persist.gmscompat.rcs_setup_active 0"); } catch (Throwable ignored) {}
            }
            deleteDownloadCache();
            googleRemoved = !hasAnyGooglePackagesInstalled();
            record("Cleanup finished; temporary Google packages "
                    + (googleRemoved ? "removed." : "may still be installed."));
            removeVerificationTexts();
        }

        return new Result(false, msisdn, httpsVerified, googleRemoved, serverConnected,
                TextUtils.isEmpty(failReason) ? "RCS setup failed." : failReason);
    }

    private void cleanupTemporaryPackages(List<String> owned) {
        try {
            suExec("setprop persist.gmscompat.allow_icc_auth 0; setprop persist.gmscompat.sms_window_ms 0; "
                    + "setprop persist.gmscompat.rcs_setup_active 0");
        } catch (Throwable ignored) {}
        try {
            setDefaultSmsApp(PKG_BMMS, ACT_BMMS);
        } catch (Throwable t) {
            Log.w(TAG, "restore default SMS app failed: " + t.getMessage());
            record("Could not restore the default SMS app", t);
        }
        // Only touch apps that were installed successfully in this attempt, in reverse order.
        for (int i = owned.size() - 1; i >= 0; i--) {
            String pkg = owned.get(i);
            try {
                StringBuilder cleanup = new StringBuilder();
                cleanup.append("cmd appops set ").append(pkg)
                        .append(" RUN_IN_BACKGROUND default >/dev/null 2>&1 || true; ");
                if (PKG_GMS.equals(pkg)) {
                    cleanup.append("pm disable ").append(pkg)
                            .append("/com.google.android.gms.mdm.receivers.MdmDeviceAdminReceiver 2>/dev/null || true; ");
                    for (String op : new String[]{"READ_PHONE_STATE", "WRITE_SMS", "SEND_SMS", "READ_SMS", "RECEIVE_SMS"}) {
                        cleanup.append("cmd appops set ").append(pkg).append(' ').append(op)
                                .append(" default >/dev/null 2>&1 || true; ");
                    }
                }
                cleanup.append("dumpsys deviceidle whitelist -").append(pkg)
                        .append(" >/dev/null 2>&1 || true; am force-stop ").append(pkg)
                        .append(" 2>/dev/null || true; pm uninstall ").append(pkg);
                String result = suOut(cleanup.toString()).trim();
                if (!"Success".equals(result)) record("Could not uninstall temporary package " + pkg + ": " + result);
            } catch (Throwable t) {
                Log.w(TAG, "uninstall " + pkg + " failed: " + t.getMessage());
                record("Could not uninstall temporary package " + pkg, t);
            }
        }
        // Re-assert BMms as default SMS app after uninstalling Bugle
        try {
            setDefaultSmsApp(PKG_BMMS, ACT_BMMS);
        } catch (Throwable ignored) {}
    }

    private void runHeadlessCheckin() throws Exception {
        String prefs = "/data/data/" + PKG_GMS + "/shared_prefs/Checkin.xml "
                + "/data/data/" + PKG_GMS + "/shared_prefs/CheckinService.xml";
        String androidCmd = "grep -o 'name=\"android_id\">[0-9][0-9]*<' " + prefs + " 2>/dev/null || true";
        String simCmd = "grep -o 'name=\"CheckinService_lastSimOperator\">[0-9][0-9]*<' "
                + prefs + " 2>/dev/null || true";
        if (!TextUtils.isEmpty(suOut(androidCmd).trim()) && !TextUtils.isEmpty(suOut(simCmd).trim())) {
            return;
        }
        suExec("am broadcast -a android.server.checkin.CHECKIN -n " + PKG_GMS
                + "/.checkin.CheckinServiceTriggerReceiver -f 0x01000020 >/dev/null 2>&1 || true");
        // Cold-starting GMS on XP3800 can take 30-45s before the Check-In receiver runs,
        // and carriers may take another 15-30s to answer. Keep the window open for 90s
        // and re-send the Check-In trigger periodically instead of firing it only once.
        for (int i = 0; i < 45; i++) {
            checkCancelled();
            sleepQuiet(2000L);
            boolean hasId = !TextUtils.isEmpty(suOut(androidCmd).trim());
            boolean hasCarrier = !TextUtils.isEmpty(suOut(simCmd).trim());
            if (hasId && hasCarrier) {
                Log.i(TAG, "headless GMS Check-In succeeded with carrier info at " + ((i + 1) * 2) + "s");
                record("Headless GMS Check-In succeeded with carrier info at " + ((i + 1) * 2) + "s");
                return;
            }
            if (i > 0 && i % 6 == 0) {
                suExec("am broadcast -a android.server.checkin.CHECKIN -n " + PKG_GMS
                        + "/.checkin.CheckinServiceTriggerReceiver -f 0x01000020 >/dev/null 2>&1 || true");
            }
        }
        boolean hasId = !TextUtils.isEmpty(suOut(androidCmd).trim());
        boolean hasCarrier = !TextUtils.isEmpty(suOut(simCmd).trim());
        Log.w(TAG, "GMS Check-In incomplete within 90s (android_id=" + hasId
                + ", carrier=" + hasCarrier + "); continuing anyway");
        record("GMS Check-In incomplete within 90s (android_id=" + hasId
                + ", carrier=" + hasCarrier + "); continuing anyway.");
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

    private static String shEsc(String s) {
        return "'" + (s == null ? "" : s.replace("'", "'\\''")) + "'";
    }

    /**
     * Pre-seeds the temporary sandboxed GMS before its first start so Constellation can issue an
     * IID token for Google Messages' Tachyon phone registration without a Google account.
     */
    private void seedGmsInstanceIdentity() {
        File constellationFile = null;
        try {
            KeyPairGenerator kpg = KeyPairGenerator.getInstance("EC");
            kpg.initialize(256);
            KeyPair kp = kpg.generateKeyPair();
            String priv = Base64.encodeToString(kp.getPrivate().getEncoded(), Base64.NO_WRAP);
            String pub = Base64.encodeToString(kp.getPublic().getEncoded(), Base64.NO_WRAP);
            String suffix = java.util.UUID.randomUUID().toString();
            constellationFile = new File(ctx.getCacheDir(), "wave_gms_constellation_" + suffix + ".xml");
            FileOutputStream c = new FileOutputStream(constellationFile);
            try {
                c.write(WaveRcsGmsSeed.buildConstellationXml(priv, pub)
                        .getBytes(StandardCharsets.UTF_8));
            } finally {
                c.close();
            }
            String script =
                    "DIR=/data/data/" + PKG_GMS + "/shared_prefs; "
                    + "NB=/data/data/" + PKG_GMS + "/no_backup; "
                    + "UID_N=$(stat -c %u /data/data/" + PKG_GMS + " 2>/dev/null); "
                    + "GID_N=$(stat -c %g /data/data/" + PKG_GMS + " 2>/dev/null); "
                    + "set -- $(ls -Zd /data/data/" + PKG_GMS + " 2>/dev/null); CTX=\"$1\"; "
                    + "mkdir -p \"$DIR\"; "
                    // Always let GMS fetch a real IID token via its GCM registration (Check-In has
                    // already run); remove any stale cached token from an older attempt.
                    + "rm -f \"$DIR/com.google.android.gms.appid.xml\" \"$NB/com.google.android.gms.appid-no-backup\" 2>/dev/null || true; "
                    + "cp " + shEsc(constellationFile.getAbsolutePath()) + " \"$DIR/constellation_prefs.xml\" 2>/dev/null || exit 0; "
                    + "[ -n \"$UID_N\" ] && [ -n \"$GID_N\" ] && chown \"$UID_N:$GID_N\" \"$DIR\" \"$DIR/constellation_prefs.xml\" 2>/dev/null || true; "
                    + "chmod 771 \"$DIR\" 2>/dev/null || true; "
                    + "chmod 660 \"$DIR/constellation_prefs.xml\" 2>/dev/null || true; "
                    + "[ -n \"$CTX\" ] && chcon \"$CTX\" \"$DIR\" \"$DIR/constellation_prefs.xml\" 2>/dev/null || true; "
                    + "echo SEEDED";
            String result = suOut(script).trim();
            if (result.contains("SEEDED")) {
                record("Seeded sandboxed GMS Constellation signing key; GMS will fetch a fresh IID token.");
            } else {
                record("Could not seed sandboxed GMS signing key; phone registration may fail.");
            }
        } catch (Throwable t) {
            Log.w(TAG, "seed GMS identity failed: " + t.getMessage());
            record("Could not seed sandboxed GMS signing key: " + t.getMessage());
        } finally {
            if (constellationFile != null) try { constellationFile.delete(); } catch (Throwable ignored) {}
        }
    }

    /**
     * Writes the carrier-derived configuration into Google Messages' provisioning cache for this
     * SIM and starts it so its authenticated startup Tachyon registration runs. The helper is
     * still installed as the default SMS app here and is removed in the normal cleanup step.
     */
    private WaveRcsPhoneProto.Info seedBugleConfigForRegistration(
            TelephonyManager tm, Context stage, String seedJson, String acsUrl) {
        File seedFile = null;
        try {
            String iccid = "";
            try {
                if (tm != null) {
                    String raw = tm.getSimSerialNumber();
                    if (raw != null) iccid = raw.replaceAll("[^0-9A-Za-z]", "");
                }
            } catch (Throwable ignored) {}
            if (TextUtils.isEmpty(iccid)) {
                record("Could not seed Google registration: the SIM has no ICCID.");
                return null;
            }
            String msisdn = WaveRcsAcsClient.getMsisdn(stage);
            String session = java.util.UUID.randomUUID().toString();
            String prefsXml = WaveRcsBugleSeed.buildPrefsXml(
                    seedJson, acsUrl, msisdn, session);
            seedFile = new File(ctx.getCacheDir(), "wave_bugle_seed_" + session + ".xml");
            FileOutputStream fos = new FileOutputStream(seedFile);
            try {
                fos.write(prefsXml.getBytes(StandardCharsets.UTF_8));
            } finally {
                fos.close();
            }
            String prefsName = "provisioning_engine_state_cache_" + iccid + ".pref.xml";
            String script =
                    "am force-stop " + PKG_BUGLE + " 2>/dev/null || true; "
                    + "DIR=/data/data/" + PKG_BUGLE + "/shared_prefs; "
                    + "DST=\"$DIR/" + prefsName + "\"; SRC=" + shEsc(seedFile.getAbsolutePath()) + "; "
                    + "UID_N=$(stat -c %u /data/data/" + PKG_BUGLE + " 2>/dev/null); "
                    + "GID_N=$(stat -c %g /data/data/" + PKG_BUGLE + " 2>/dev/null); "
                    + "set -- $(ls -Zd /data/data/" + PKG_BUGLE + " 2>/dev/null); CTX=\"$1\"; "
                    + "mkdir -p \"$DIR\"; "
                    + "cp \"$SRC\" \"$DST\" 2>/dev/null || exit 0; "
                    + "[ -n \"$UID_N\" ] && [ -n \"$GID_N\" ] && chown \"$UID_N:$GID_N\" \"$DIR\" \"$DST\" 2>/dev/null || true; "
                    + "chmod 771 \"$DIR\" 2>/dev/null || true; chmod 660 \"$DST\" 2>/dev/null || true; "
                    + "[ -n \"$CTX\" ] && chcon \"$CTX\" \"$DST\" 2>/dev/null || true; "
                    + "rm -f \"$SRC\" 2>/dev/null || true";
            suExec(script);
            record("Seeded the carrier config into the temporary Google helper for phone registration.");
            suExec("setprop persist.gmscompat.allow_icc_auth 1");
            try {
                // The carrier OTP path restored our app as default SMS to receive the code;
                // Google Messages only runs Tachyon registration while it is the default SMS app.
                setDefaultSmsApp(PKG_BUGLE, ACT_BUGLE);
                suExec("cmd appops set " + PKG_BUGLE + " RECEIVE_SMS default >/dev/null 2>&1 || true");
                triggerBugleBroadcasts();
                return waitForPhoneRegistration(120, false);
            } finally {
                suExec("setprop persist.gmscompat.allow_icc_auth 0");
                try {
                    setDefaultSmsApp(PKG_BMMS, ACT_BMMS);
                } catch (Throwable ignored) {}
                suExec("cmd appops set " + PKG_BUGLE + " RECEIVE_SMS ignore >/dev/null 2>&1 || true");
            }
        } catch (Throwable t) {
            Log.w(TAG, "seed Google registration failed: " + t.getMessage());
            return null;
        } finally {
            if (seedFile != null) try { seedFile.delete(); } catch (Throwable ignored) {}
        }
    }

    private WaveRcsPhoneProto.Info waitForPhoneRegistration(int seconds, boolean restartWhenMissing)
            throws InterruptedException {
        long start = SystemClock.elapsedRealtime();
        long deadline = start + seconds * 1000L;
        boolean restarted = false;
        while (SystemClock.elapsedRealtime() < deadline) {
            checkCancelled();
            WaveRcsPhoneProto.Info info = WaveRcsPhoneRegistration.readLatest(ctx);
            if (info != null && info.token != null && info.token.length > 0) return info;
            if (restartWhenMissing && !restarted
                    && SystemClock.elapsedRealtime() - start >= 12000L) {
                restarted = true;
                Log.i(TAG, "restarting Google Messages to complete phone RCS registration");
                record("Restarting Google Messages to complete phone RCS registration.");
                // Its first startup often ran before the RCS config became active. Restarting now
                // lets the startup registration task see the active config and write the phone
                // token; provisioning is already complete, so this does not verify the number again.
                record("Restarting Google Messages to complete phone RCS registration.");
                try {
                    suExec("am force-stop " + PKG_BUGLE + " 2>/dev/null || true");
                    triggerBugleBroadcasts();
                } catch (Throwable ignored) {}
            }
            sleepQuiet(1500L);
        }
        return null;
    }

    private ExtractedConfig runHeadlessProvisioningAndPoll(ProgressListener cb) throws Exception {
        String since = bugleStartedAt;
        // Google Messages normally starts provisioning by itself when the carrier settings land
        // (CSLIB_PHENOTYPE_UPDATE, availability 10). Restarting it then would make it ask
        // Google to verify the number a second time, which counts toward Google's per-line
        // limit, so restart it only if it is still holding the stale "disabled" verdict.
        boolean bugleStarted = !TextUtils.isEmpty(suOut("logcat -d -T '" + since + "' -s BugleRcsProvisioning:I 2>/dev/null"
                + " | grep -m1 'newAvailability: 10' || true").trim());
        if (!bugleStarted) {
            // Clear any stale WorkManager backoff and provisioning state from an earlier attempt
            // before triggering, so a retry is never held behind a 15-minute backoff.
            suExec("am force-stop " + PKG_BUGLE + " 2>/dev/null || true; "
                    + "rm -f /data/data/" + PKG_BUGLE + "/no_backup/androidx.work.workdb* "
                    + "/data/data/" + PKG_BUGLE + "/shared_prefs/provisioning_engine_state_cache_*.pref.xml");
            triggerBugleBroadcasts();
        } else {
            record("Google Messages already started provisioning with the carrier settings.");
        }

        for (int i = 0; i < 45; i++) {
            checkCancelled();
            sleepQuiet(2000L);

            ExtractedConfig cfg = tryReadActiveConfigFromBugle();
            if (cfg != null) {
                Log.i(TAG, "extracted active RCS config from Bugle at " + ((i + 1) * 2) + "s");
                record("Google Messages produced an RCS config after " + ((i + 1) * 2) + "s.");
                return cfg;
            }

            if (i % 3 == 2) {
                ExtractedConfig refused = checkVerificationRefused(since);
                if (refused != null) return refused;
            }
            if (i == 14 || i == 29) {
                emit(cb, 3, "Registering RCS",
                        "Waiting for carrier & Google attestation (" + ((i + 1) * 2) + "s)...");
            }
        }
        ExtractedConfig refused = checkVerificationRefused(since);
        return refused;
    }

    /**
     * Google's phone-number verification answers without a challenge when it will not verify
     * the line right now (state 1, with a retry-after; typically after repeated attempts), or
     * RESOURCE_EXHAUSTED when rate-limited. Either way Google Messages just sits in
     * VerifyMsisdnState for minutes, so detect it and report it instead of waiting.
     */
    private ExtractedConfig checkVerificationRefused(String since) throws Exception {
        String hit = suOut("logcat -d -T '" + since + "' -s constellation:I 2>/dev/null | grep -iE "
                + "'No challenge issued due to state: 1([^0-9]|$)|resource_exhausted' | tail -n 1 || true").trim();
        if (TextUtils.isEmpty(hit)) return null;
        record("Google declined to verify this phone number right now ("
                + (hit.toLowerCase(java.util.Locale.US).contains("resource_exhausted")
                        ? "rate-limited" : "no verification challenge issued") + ").");
        return new ExtractedConfig(null, null,
                "Google is temporarily not verifying this phone number, usually after several setup "
                        + "attempts in a short time. Wait a few hours, then try again.");
    }

    /**
     * Logs whether Magisk can hide root from the temporary Google apps. The DenyList only
     * takes effect with Zygisk on; without it, Google's phone-number verification (used by
     * carriers with UPI) can see root. Carrier SMS-code provisioning is unaffected.
     */
    private void recordRootHidingState() {
        try {
            String out = suOut("magisk --sqlite \"select key,value from settings where key in ('zygisk','denylist')\" 2>/dev/null || true");
            boolean zygisk = out.contains("key=zygisk|value=1");
            boolean denylist = out.contains("key=denylist|value=1");
            record("Magisk: Zygisk " + (zygisk ? "on" : "off") + ", DenyList " + (denylist ? "on" : "off")
                    + (zygisk ? "." : "; root is visible to the temporary Google apps. If Google number"
                    + " verification fails, enable Zygisk in Magisk, reboot, and try again."));
        } catch (Throwable ignored) {}
    }

    /**
     * Starts Google Messages (which registers {@code com.google.android.ims.library} with
     * Phenotype) and waits up to 90s for GMS to hold the carrier's RCS settings.
     */
    private WaveRcsCarrierFlags waitForCarrierFlags(ProgressListener cb, String simOperator) throws Exception {
        WaveRcsCarrierFlags flags = new WaveRcsCarrierFlags();
        // Android logcat accepts epoch seconds with a fractional part, independent of timezone.
        bugleStartedAt = (System.currentTimeMillis() / 1000L - 2L) + ".000";
        for (int i = 0; i < 30; i++) {
            checkCancelled();
            if (i % 10 == 0 && !bugleReachedCarrierSetup()) {
                // While Bugle is alive, deleting its WorkManager database risks losing a worker
                // that has already started but has not yet published availability.
                triggerBugleBroadcasts();
            }
            sleepQuiet(3000L);
            flags = WaveRcsCarrierFlags.read(ctx);
            if (flags.isReadyFor(simOperator)) {
                Log.i(TAG, "carrier flags ready at " + ((i + 1) * 3) + "s: " + flags.describe());
                record("Carrier RCS settings from Google arrived after " + ((i + 1) * 3) + "s: "
                        + flags.describe() + ".");
                if (flags.rcsEnabledKnown && !flags.rcsEnabled) {
                    record("Google lists RCS as disabled for this carrier; trying anyway.");
                }
                return flags;
            }
            if (i == 9 || i == 19) {
                emit(cb, 3, "Registering RCS",
                        "Waiting for carrier RCS settings from Google (" + ((i + 1) * 3) + "s)...");
            }
        }
        record("Carrier RCS settings did not arrive within 90s (" + flags.describe() + ").");
        // Never apply a different SIM's OTP parser or verification route to the fallback ACS.
        return new WaveRcsCarrierFlags();
    }

    /** True once Google Messages has seen the carrier settings and scheduled provisioning. */
    private boolean bugleReachedCarrierSetup() throws Exception {
        return !TextUtils.isEmpty(suOut("logcat -d -T '" + bugleStartedAt + "' -s BugleRcsProvisioning:I 2>/dev/null"
                + " | grep -m1 'newAvailability: 10' || true").trim());
    }

    /** Test hook: carrier SMS-code provisioning plus renewal against a mock ACS (see runInternal). */
    private Result runMockCarrier(ProgressListener cb, String acsUrl) {
        record("TEST MODE: provisioning against mock carrier server " + acsUrl
                + " (no Google apps, no bridge server).");
        // Even if the app is killed mid-test, the real store is never touched.
        Context mockCtx = new android.content.ContextWrapper(ctx) {
            @Override public Context getApplicationContext() { return this; }
            @Override public android.content.SharedPreferences getSharedPreferences(String name, int mode) {
                return ctx.getSharedPreferences(name + "_mock", mode);
            }
        };
        try (WaveRcsAcsClient.BootstrapStore credentials = new WaveRcsAcsClient.BootstrapStore(mockCtx)) {
            Context stage = credentials.stage;
            String googleFixture = suOut("getprop persist.wave.rcs_mock_google").trim();
            if (!TextUtils.isEmpty(googleFixture)) {
                // Simulate the config handed off by the Google helper after verification.
                // This tests import and renewal, not Google/Constellation's live attestation.
                emit(cb, 3, "Registering RCS", "Importing a simulated carrier configuration...");
                JSONObject fixture = new JSONObject();
                fixture.put("msisdn", "+12025550123");
                fixture.put("mVersion", "active".equals(googleFixture) ? 1 : 0);
                if ("active".equals(googleFixture)) fixture.put("mTachyonAuthToken", "MOCK_UPI_AUTH");
                if (!"inactive".equals(googleFixture)) {
                    fixture.put("mToken", new JSONObject().put("mValue", "MOCK_UPI_TOKEN"));
                }
                WaveRcsAcsClient.saveFromBootstrapJson(stage, fixture.toString(), acsUrl);
            } else {
                String otpPattern = suOut("getprop persist.wave.rcs_mock_otp_pattern").trim();
                emit(cb, 3, "Registering RCS", "Verifying your number with the carrier by text message...");
                WaveRcsOtpSmsWatcher watcher = new WaveRcsOtpSmsWatcher(ctx, otpPattern, 0);
                otpWatcher = watcher;
                watcher.start();
                try {
                    WaveRcsAcsClient.bootstrapViaOtp(stage, acsUrl, watcher, new WaveRcsAcsClient.Trace() {
                        @Override
                        public void note(String message) {
                            Log.i(TAG, message);
                            record(message);
                        }
                    });
                } finally {
                    watcher.stop();
                }
            }
            emit(cb, 4, "Verifying HTTPS renewal", "Renewing the config with the stored token...");
            String renewed = WaveRcsAcsClient.refreshViaHttps(stage);
            if (TextUtils.isEmpty(renewed) || !WaveRcsAcsClient.isConfigured(stage)) {
                throw new java.io.IOException("Mock renewal produced no transport credentials");
            }
            if (WaveRcsAcsClient.isConfigured(mockCtx)) {
                throw new IllegalStateException("RCS credentials became visible before publishing");
            }
            credentials.publish();
            String msisdn = WaveRcsAcsClient.getMsisdn(mockCtx);
            String done = "TEST MODE: provisioning and renewal succeeded (version "
                    + WaveRcsAcsClient.getAcsVersion(mockCtx) + ").";
            Log.i(TAG, done);
            record(done);
            return new Result(true, msisdn, true, true, false, "");
        } catch (Throwable t) {
            String why = t.getMessage() == null ? t.toString() : t.getMessage();
            Log.w(TAG, "TEST MODE: failed: " + why);
            record("TEST MODE: failed: " + why);
            return new Result(false, "", false, true, false, why);
        } finally {
            removeVerificationTexts();
            // The mock config must never stand in for a real one.
            WaveRcsAcsClient.clearAll(mockCtx);
        }
    }

    /** Carrier SMS one-time-password provisioning (GSMA RCC.14) straight against the ACS. */
    private String runCarrierOtpBootstrap(Context stage, String acsUrl, WaveRcsCarrierFlags flags) throws Exception {
        // Google Messages also reacts to the carrier's code: it restarts its own provisioning
        // and asks the server for a new session. Stop it and keep texts away from it meanwhile.
        suExec("am force-stop " + PKG_BUGLE + " 2>/dev/null || true; "
                + "cmd appops set " + PKG_BUGLE + " RECEIVE_SMS ignore >/dev/null 2>&1 || true");
        setDefaultSmsApp(PKG_BMMS, ACT_BMMS);
        // Let any code texted for a request Google Messages made earlier arrive first, so it is
        // not mistaken for the code of our own session (the watcher only takes later texts).
        sleepQuiet(5000L);
        WaveRcsOtpSmsWatcher watcher = new WaveRcsOtpSmsWatcher(ctx, flags.otpPattern, flags.otpLength);
        otpWatcher = watcher;
        watcher.start();
        try {
            return WaveRcsAcsClient.bootstrapViaOtp(stage, acsUrl, watcher, new WaveRcsAcsClient.Trace() {
                @Override
                public void note(String message) {
                    Log.i(TAG, message);
                    record(message);
                }
            });
        } finally {
            watcher.stop();
        }
    }

    /** Deletes the carrier verification texts this run received (exact bodies only). */
    private void removeVerificationTexts() {
        WaveRcsOtpSmsWatcher w = otpWatcher;
        otpWatcher = null;
        if (w != null) w.deleteMatchedMessages();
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
                        + "-a com.google.android.apps.messaging.ACTION_RCS_PROVISIONING -f 0x01000020 >/dev/null 2>&1 || true; "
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
                + "chmod 771 /data/data/" + PKG_BUGLE + "/shared_prefs; "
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
                // Some servers return a disabled (version 0) bootstrap config that still
                // contains a valid rotating ACS token; HTTPS renewal can upgrade it to an
                // active config. Keep it when an ACS token is present.
                if ((ver > 0 || !TextUtils.isEmpty(acsTok))
                        && (!TextUtils.isEmpty(tachyonTok) || !TextUtils.isEmpty(acsTok))) {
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
        String escaped = path.replace("'", "'\\''");
        // Stream through `pm install -S <bytes>` so PackageManagerService never needs
        // direct SELinux read access to BMms's private cache directory.
        String out = suOut(
                "SZ=$(stat -c %s '" + escaped + "' 2>/dev/null || wc -c < '" + escaped + "'); "
                + "pm install -S \"$SZ\" < '" + escaped + "' 2>&1");
        if (!out.contains("Success")) {
            record("Failed to install " + label + ": " + out.trim());
            throw new IllegalStateException("Failed to install " + label + ": " + out.trim());
        }
        record("Installed temporary package: " + label);
    }

    /**
     * Downloads a temporary bootstrap APK into BMms's private cache directory and verifies its
     * ZIP header and SHA-256 digest before returning its local path.
     *
     * Sources are tried in order: a paired bridge server, an HTTPS base URL set in Modern
     * messaging, then the public GitHub release the pinned builds live on. That last fallback is
     * why a server no longer has to stage or serve the APKs at all.
     */
    private String downloadBootstrapApk(
            ProgressListener cb,
            String filename,
            String pinnedSha256,
            String displayLabel
    ) throws Exception {
        checkCancelled();
        WaveMmConfig cfg = new WaveMmConfig(ctx);
        List<String[]> sources = new ArrayList<>();
        if (cfg.isServerPaired()) {
            String hostName = cfg.getHost();
            int port = cfg.getPort();
            String base = (port == 443)
                    ? ("https://" + hostName + "/rcs-bootstrap")
                    : ("https://" + hostName + ":" + port + "/rcs-bootstrap");
            sources.add(new String[]{base, cfg.getTokenHex(), "your server"});
        }
        String customBase = cfg.getBootstrapBaseUrl();
        if (!TextUtils.isEmpty(customBase) && customBase.startsWith("https://")) {
            sources.add(new String[]{customBase, null, "mirror"});
        }
        sources.add(new String[]{DEFAULT_BOOTSTRAP_BASE_URL, null, "GitHub"});

        Exception last = null;
        for (String[] src : sources) {
            checkCancelled();
            try {
                return downloadBootstrapApkFrom(cb, src[0] + "/" + filename, src[1], src[2],
                        filename, pinnedSha256, displayLabel);
            } catch (InterruptedException ie) {
                throw ie;
            } catch (Exception e) {
                last = e;
                Log.w(TAG, "bootstrap source " + src[2] + " failed for " + filename + ": " + e.getMessage());
                record("Bootstrap source " + src[2] + " failed for " + filename, e);
            }
        }
        throw last != null ? last : new IOException("No bootstrap source available for " + filename);
    }

    private String downloadBootstrapApkFrom(
            ProgressListener cb,
            String urlStr,
            String tokenHex,
            String sourceLabel,
            String filename,
            String pinnedSha256,
            String displayLabel
    ) throws Exception {
        File cacheDir = new File(ctx.getCacheDir(), DOWNLOAD_CACHE_SUBDIR);
        if (!cacheDir.exists() && !cacheDir.mkdirs()) {
            throw new IOException("Cannot create bootstrap cache dir: " + cacheDir.getAbsolutePath());
        }
        File partFile = new File(cacheDir, filename + ".part");
        File finalFile = new File(cacheDir, filename);
        if (partFile.exists()) partFile.delete();
        if (finalFile.exists()) finalFile.delete();

        emit(cb, 1, "Downloading setup packages", "Fetching " + displayLabel + " from " + sourceLabel + "...");
        Log.i(TAG, "downloading bootstrap APK from " + urlStr);

        HttpsURLConnection conn = (HttpsURLConnection) new URL(urlStr).openConnection();
        try {
            conn.setRequestMethod("GET");
            conn.setInstanceFollowRedirects(true);
            conn.setConnectTimeout(15000);
            conn.setReadTimeout(60000);
            conn.setUseCaches(false);
            if (!TextUtils.isEmpty(tokenHex)) {
                conn.setRequestProperty("Authorization", "Bearer " + tokenHex);
            }
            conn.setRequestProperty("Accept", "application/vnd.android.package-archive");

            int code = conn.getResponseCode();
            record("Download " + filename + " from " + sourceLabel + ": HTTP " + code);
            if (code == 401 || code == 403) {
                throw new IllegalStateException(!TextUtils.isEmpty(tokenHex)
                        ? ("Server rejected authentication while downloading " + filename
                                + ". Please re-pair in Modern messaging.")
                        : (sourceLabel + " rejected request for " + filename + " (HTTP " + code + ")."));
            }
            if (code == 404) {
                throw new IllegalStateException(!TextUtils.isEmpty(tokenHex)
                        ? (filename + " is not staged on your server (HTTP 404).")
                        : (filename + " was not found on " + sourceLabel + " (HTTP 404)."));
            }
            if (code != 200) {
                throw new IOException(sourceLabel + " returned HTTP " + code + " for " + filename);
            }

            long expectedLen = -1L;
            String clHdr = conn.getHeaderField("Content-Length");
            if (!TextUtils.isEmpty(clHdr)) {
                try { expectedLen = Long.parseLong(clHdr.trim()); } catch (Throwable ignored) {}
            }
            String serverSha = conn.getHeaderField("X-Content-SHA256");
            if (serverSha != null) {
                serverSha = serverSha.trim().toLowerCase(Locale.ROOT);
            }

            MessageDigest md = MessageDigest.getInstance("SHA-256");
            long downloaded = 0L;
            long lastEmitMs = 0L;
            byte[] first4 = new byte[4];
            int gotFirst4 = 0;

            InputStream in = new BufferedInputStream(conn.getInputStream(), 32768);
            FileOutputStream fos = new FileOutputStream(partFile);
            try {
                byte[] buf = new byte[32768];
                int n;
                while ((n = in.read(buf)) > 0) {
                    checkCancelled();
                    if (gotFirst4 < 4) {
                        int take = Math.min(4 - gotFirst4, n);
                        System.arraycopy(buf, 0, first4, gotFirst4, take);
                        gotFirst4 += take;
                    }
                    fos.write(buf, 0, n);
                    md.update(buf, 0, n);
                    downloaded += n;

                    long now = System.currentTimeMillis();
                    if (now - lastEmitMs >= 500L) {
                        lastEmitMs = now;
                        if (expectedLen > 0L) {
                            int pct = (int) Math.min(100L, (downloaded * 100L) / expectedLen);
                            emit(cb, 1, "Downloading setup packages",
                                    displayLabel + " (" + pct + "%)...");
                        } else {
                            long mb = downloaded / (1024L * 1024L);
                            emit(cb, 1, "Downloading setup packages",
                                    displayLabel + " (" + mb + " MB)...");
                        }
                    }
                }
                fos.flush();
            } finally {
                try { fos.close(); } catch (Throwable ignored) {}
                try { in.close(); } catch (Throwable ignored) {}
            }

            if (gotFirst4 < 4
                    || first4[0] != 'P' || first4[1] != 'K'
                    || first4[2] != 0x03 || first4[3] != 0x04) {
                throw new IOException("Downloaded " + filename + " is not a valid APK archive.");
            }
            if (expectedLen > 0L && downloaded != expectedLen) {
                throw new IOException("Incomplete download for " + filename
                        + " (" + downloaded + "/" + expectedLen + " bytes).");
            }

            String actualSha = toHexLower(md.digest());
            // The pinned hash is always authoritative, whoever served the file.
            if (!TextUtils.isEmpty(pinnedSha256) && !pinnedSha256.equalsIgnoreCase(actualSha)) {
                throw new IOException("SHA-256 verification failed for " + filename + " from "
                        + sourceLabel + ".");
            }
            if (!TextUtils.isEmpty(serverSha) && !serverSha.equals(actualSha)) {
                Log.w(TAG, filename + ": server X-Content-SHA256 differs from the received bytes");
            }

            if (!partFile.renameTo(finalFile)) {
                throw new IOException("Failed to finalize downloaded " + filename);
            }
            Log.i(TAG, "downloaded & verified " + filename + " (" + downloaded
                    + " bytes, sha256=" + actualSha.substring(0, 16) + ")");
            record("Downloaded & verified " + filename + " (" + downloaded
                    + " bytes, sha256=" + actualSha.substring(0, 16) + "…)");
            return finalFile.getAbsolutePath();
        } catch (Exception e) {
            if (partFile.exists()) partFile.delete();
            if (finalFile.exists()) finalFile.delete();
            throw e;
        } finally {
            try { conn.disconnect(); } catch (Throwable ignored) {}
        }
    }

    private void deleteDownloadCache() {
        try {
            File cacheDir = new File(ctx.getCacheDir(), DOWNLOAD_CACHE_SUBDIR);
            if (cacheDir.exists()) {
                File[] children = cacheDir.listFiles();
                if (children != null) {
                    for (File f : children) {
                        try { f.delete(); } catch (Throwable ignored) {}
                    }
                }
                cacheDir.delete();
            }
        } catch (Throwable ignored) {}
    }

    private static String toHexLower(byte[] bytes) {
        final char[] hex = "0123456789abcdef".toCharArray();
        char[] out = new char[bytes.length * 2];
        for (int i = 0; i < bytes.length; i++) {
            int v = bytes[i] & 0xFF;
            out[i * 2] = hex[v >>> 4];
            out[i * 2 + 1] = hex[v & 0x0F];
        }
        return new String(out);
    }


    private String findFirstVerifiedApk(String expectedSha, String... names) {
        for (String n : names) {
            String p = findVerifiedApk(n, expectedSha);
            if (!TextUtils.isEmpty(p)) return p;
        }
        return null;
    }

    private String findVerifiedApk(String name, String expectedSha) {
        String p = findApk(name);
        if (TextUtils.isEmpty(p)) return null;
        try {
            String out = suOut("sha256sum '" + p.replace("'", "'\\''") + "' 2>/dev/null || true").trim();
            int sep = out.indexOf(' ');
            String actual = sep > 0 ? out.substring(0, sep) : out;
            if (expectedSha.equalsIgnoreCase(actual)) return p;
            Log.w(TAG, "Ignoring cached bootstrap " + p + " (sha256 mismatch: " + actual + ")");
        } catch (Throwable t) {
            Log.w(TAG, "Could not hash cached bootstrap " + p + ": " + t.getMessage());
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
        String key = step + "|" + title;
        if (!key.equals(lastEmitStep)) {
            lastEmitStep = key;
            record("[" + step + "/" + TOTAL_STEPS + "] " + title + " — " + detail);
        }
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
