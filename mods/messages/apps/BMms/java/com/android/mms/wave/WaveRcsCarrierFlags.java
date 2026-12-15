package com.android.mms.wave;

import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.text.TextUtils;
import android.util.Log;

import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.charset.StandardCharsets;

/**
 * Carrier RCS settings that Google serves through Phenotype for the inserted SIM
 * ({@code com.google.android.ims.library} flags in the temporary GMS's phenotype.db).
 *
 * These decide how a line is provisioned: which ACS server to use, whether Google
 * enables RCS for the carrier, and whether Google's phone-number verification (UPI) is
 * used or the carrier's own SMS one-time password (GSMA RCC.14). Reading them directly
 * replaces guessing from Google Messages' local caches, which only hold defaults.
 */
final class WaveRcsCarrierFlags {
    private static final String TAG = "WaveRcsFlags";
    private static final String CONFIG_PACKAGE = "com.google.android.ims.library";
    private static final String GMS_DB = "/data/data/com.google.android.gms/databases/phenotype.db";
    private static final String STAGE = "/data/local/tmp/.wave_phenotype";

    String acsUrl = "";
    boolean rcsEnabled;
    boolean rcsEnabledKnown;
    boolean upiEnabled;
    boolean upiKnown;
    String mccMnc = "";
    String otpPattern = "";
    int otpLength;
    int rows;
    String error = "";

    // The active version is the one recorded for the package's default user in
    // ApplicationStates. A real applied GMS 23 snapshot can have only committed=0
    // flag rows. Select that version first, rather than merging rows across versions.
    private static final String ACTIVE_FLAGS_SQL =
            "SELECT f.name, f.intVal, f.boolVal, f.stringVal FROM Flags f"
            + " JOIN Packages p ON p.packageName = f.packageName"
            + " JOIN ApplicationStates a ON a.packageName = f.packageName AND a.user = f.user"
            + " WHERE f.packageName = ? AND f.user = '' AND p.isSynced = 1"
            + " AND f.version = a.version AND f.version = p.version"
            + " ORDER BY f.committed ASC, f.partitionId ASC";

    /** True when a synced ACS URL is available and not explicitly for a different SIM. */
    boolean isReadyFor(String simOperator) {
        return !TextUtils.isEmpty(acsUrl) && (TextUtils.isEmpty(mccMnc)
                || TextUtils.isEmpty(simOperator) || mccMnc.equals(simOperator));
    }

    /** True when the carrier verifies the number itself by SMS instead of through Google. */
    boolean usesCarrierOtp() {
        return upiKnown && !upiEnabled;
    }

    String describe() {
        String host = acsUrl;
        int s = host.indexOf("://");
        if (s >= 0) host = host.substring(s + 3);
        int slash = host.indexOf('/');
        if (slash >= 0) host = host.substring(0, slash);
        return "ACS server " + (TextUtils.isEmpty(host) ? "unknown" : host)
                + ", RCS " + (rcsEnabledKnown ? (rcsEnabled ? "enabled" : "disabled") : "unknown")
                + " for this carrier, number verification by "
                + (upiKnown ? (upiEnabled ? "Google" : "carrier SMS code") : "unknown")
                + (TextUtils.isEmpty(mccMnc) ? "" : ", carrier " + mccMnc)
                + " (" + rows + " settings" + (TextUtils.isEmpty(error) ? "" : "; " + error) + ")";
    }

    /** Reads the flags; returns an empty (not ready) instance when GMS has none yet. */
    static WaveRcsCarrierFlags read(Context ctx) {
        WaveRcsCarrierFlags out = new WaveRcsCarrierFlags();
        File dir = new File(ctx.getCacheDir(), "wave_phenotype");
        File db = new File(dir, "phenotype.db");
        File wal = new File(dir, "phenotype.db-wal");
        File shm = new File(dir, "phenotype.db-shm");
        SQLiteDatabase sdb = null;
        Cursor c = null;
        try {
            if (!dir.isDirectory() && !dir.mkdirs()) return out;
            shm.delete();
            // GMS writes this WAL database while we read it. Copying the live files can tear
            // (a malformed main file, or a WAL that no longer matches it and is silently
            // ignored), so take a root-side snapshot that two back-to-back copies agree on.
            if (!suSnapshot()) {
                out.error = "GMS settings database not available yet";
                return out;
            }
            try {
                if (!suCopy(STAGE + "/p.db", db)) {
                    out.error = "could not copy GMS settings database";
                    return out;
                }
                if (!suCopy(STAGE + "/p.db-wal", wal)) wal.delete();
            } finally {
                suRun("rm -rf " + STAGE);
            }
            sdb = SQLiteDatabase.openDatabase(db.getPath(), null, SQLiteDatabase.OPEN_READWRITE);
            c = sdb.rawQuery(ACTIVE_FLAGS_SQL, new String[]{CONFIG_PACKAGE});
            while (c.moveToNext()) {
                out.rows++;
                String name = c.getString(0);
                if (name == null) continue;
                switch (name) {
                    case "RcsFlags__acs_url":
                        out.acsUrl = c.isNull(3) ? "" : c.getString(3).trim();
                        break;
                    case "RcsFlags__rcs_enabled":
                        if (!c.isNull(2)) { out.rcsEnabled = c.getInt(2) != 0; out.rcsEnabledKnown = true; }
                        break;
                    case "RcsProvisioning__enable_upi":
                        if (!c.isNull(2)) { out.upiEnabled = c.getInt(2) != 0; out.upiKnown = true; }
                        break;
                    case "RcsFlags__mcc_mnc":
                        out.mccMnc = c.isNull(3) ? "" : c.getString(3).trim();
                        break;
                    case "RcsFlags__otp_pattern":
                        out.otpPattern = c.isNull(3) ? "" : c.getString(3);
                        break;
                    case "RcsFlags__otp_length":
                        if (!c.isNull(1)) out.otpLength = (int) c.getLong(1);
                        break;
                    default:
                        break;
                }
            }
        } catch (Throwable t) {
            Log.w(TAG, "reading carrier flags failed: " + t);
            out.error = t.getClass().getSimpleName() + ": " + t.getMessage();
        } finally {
            if (c != null) try { c.close(); } catch (Throwable ignored) {}
            if (sdb != null) try { sdb.close(); } catch (Throwable ignored) {}
            db.delete();
            wal.delete();
            shm.delete();
            new File(dir, "phenotype.db-journal").delete();
        }
        return out;
    }

    /** Copies db + WAL to a root staging dir until two consecutive copies are identical. */
    private static boolean suSnapshot() {
        String s = "S=" + STAGE + "; D=" + GMS_DB + "; [ -f $D ] || exit 1; rm -rf $S; mkdir -p $S || exit 1\n"
                + "snap() { cp $D $S/$1.db || return 1; if [ -f $D-wal ]; then cp $D-wal $S/$1.db-wal; else : > $S/$1.db-wal; fi; }\n"
                + "sum() { cat $S/$1.db $S/$1.db-wal | md5sum | cut -d' ' -f1; }\n"
                + "snap a || { rm -rf $S; exit 1; }\n"
                + "for i in 1 2 3; do\n"
                + "  snap b || { rm -rf $S; exit 1; }\n"
                + "  [ \"$(sum a)\" = \"$(sum b)\" ] && break\n"
                + "  mv $S/b.db $S/a.db; mv $S/b.db-wal $S/a.db-wal\n"
                + "done\n"
                // GMS writes continuously while syncing, so a stable pair may never appear; the
                // newest copy is then used anyway (a torn read fails to open and is retried).
                + "mv $S/a.db $S/p.db; mv $S/a.db-wal $S/p.db-wal; rm -f $S/b.*; echo OK\n";
        return suRun(s).contains("OK");
    }

    private static String suRun(String script) {
        Process p = null;
        try {
            p = new ProcessBuilder("su", "-c", "sh").redirectErrorStream(true).start();
            OutputStream cmd = p.getOutputStream();
            cmd.write((script + "\nexit\n").getBytes(StandardCharsets.UTF_8));
            cmd.close();
            InputStream in = p.getInputStream();
            StringBuilder sb = new StringBuilder();
            byte[] buf = new byte[4096];
            int n;
            while ((n = in.read(buf)) > 0) sb.append(new String(buf, 0, n, StandardCharsets.UTF_8));
            in.close();
            p.waitFor();
            return sb.toString();
        } catch (Throwable t) {
            return "";
        } finally {
            if (p != null) try { p.destroy(); } catch (Throwable ignored) {}
        }
    }

    /** Streams a root-only file into app storage (so it gets this app's owner and SELinux label). */
    private static boolean suCopy(String src, File dst) {
        Process p = null;
        try {
            p = new ProcessBuilder("su", "-c", "sh").start();
            OutputStream cmd = p.getOutputStream();
            cmd.write(("[ -f '" + src + "' ] && cat '" + src + "'\nexit\n").getBytes(StandardCharsets.UTF_8));
            cmd.close();
            long total = 0;
            InputStream in = p.getInputStream();
            FileOutputStream out = new FileOutputStream(dst);
            try {
                byte[] buf = new byte[65536];
                int n;
                while ((n = in.read(buf)) > 0) {
                    out.write(buf, 0, n);
                    total += n;
                }
            } finally {
                out.close();
                in.close();
            }
            p.waitFor();
            return total > 0;
        } catch (Throwable t) {
            Log.w(TAG, "copy " + src + " failed: " + t);
            return false;
        } finally {
            if (p != null) try { p.destroy(); } catch (Throwable ignored) {}
        }
    }
}
