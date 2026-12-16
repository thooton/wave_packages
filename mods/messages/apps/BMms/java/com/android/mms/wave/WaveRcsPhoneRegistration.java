package com.android.mms.wave;

import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.util.Log;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.charset.StandardCharsets;

/**
 * Reads the Tachyon phone registration that the temporary Google Messages helper writes to the
 * settings table (key="2", sub_key=phone number, data=Lavbp proto) in its databases directory.
 * The bridge cannot perform initial Tachyon registration because Register requires an on-device
 * DroidGuard attestation; it can use the exported auth token and Curve25519 identity key to send
 * messages and renew the token with signed RegisterRefresh.
 */
final class WaveRcsPhoneRegistration {
    private static final String TAG = "WaveRcsPhoneReg";
    private static final String STAGE_NAME = "wave_bugle_settings.db";
    private static final String SETTINGS_KEY_TACHYON_PHONE = "2";

    private WaveRcsPhoneRegistration() {}

    static WaveRcsPhoneProto.Info readLatest(Context ctx) {
        File stage = new File(ctx.getCacheDir(), STAGE_NAME);
        String script =
                "DIR=/data/data/com.google.android.apps.messaging/databases; "
                + "DST='" + stage.getAbsolutePath() + "'; "
                + "rm -f \"$DST\" \"$DST-wal\" \"$DST-shm\" \"$DST-journal\" 2>/dev/null; "
                + "[ -d \"$DIR\" ] || exit 0; "
                + "FOUND=''; "
                + "for F in \"$DIR\"/*; do "
                + "  case \"$F\" in *-wal|*-shm|*-journal) continue;; esac; "
                + "  if grep -q 'CREATE TABLE settings' \"$F\" 2>/dev/null || "
                + "grep -q 'CREATE TABLE settings' \"$F-wal\" 2>/dev/null; then FOUND=\"$F\"; break; fi; "
                + "done; "
                + "[ -n \"$FOUND\" ] || exit 0; "
                + "cp \"$FOUND\" \"$DST\" 2>/dev/null || exit 0; "
                + "cp \"$FOUND-wal\" \"$DST-wal\" 2>/dev/null || true; "
                + "cp \"$FOUND-shm\" \"$DST-shm\" 2>/dev/null || true; "
                + "UID_N=$(stat -c %u /data/data/com.android.mms 2>/dev/null); "
                + "GID_N=$(stat -c %g /data/data/com.android.mms 2>/dev/null); "
                + "set -- $(ls -Zd /data/data/com.android.mms/cache 2>/dev/null); CTX=\"$1\"; "
                + "[ -n \"$UID_N\" ] && [ -n \"$GID_N\" ] && chown \"$UID_N:$GID_N\" \"$DST\"* 2>/dev/null || true; "
                + "chmod 600 \"$DST\"* 2>/dev/null || true; "
                + "[ -n \"$CTX\" ] && chcon \"$CTX\" \"$DST\"* 2>/dev/null || true; "
                + "echo COPIED";
        if (!runRoot(script).contains("COPIED")) {
            cleanup(stage);
            return null;
        }
        SQLiteDatabase db = null;
        Cursor c = null;
        try {
            db = SQLiteDatabase.openDatabase(stage.getAbsolutePath(), null,
                    SQLiteDatabase.OPEN_READWRITE);
            c = db.rawQuery(
                    "SELECT data FROM settings WHERE key=? AND data IS NOT NULL "
                            + "ORDER BY last_modified_timestamp DESC LIMIT 1",
                    new String[] {SETTINGS_KEY_TACHYON_PHONE});
            if (!c.moveToFirst() || c.isNull(0)) return null;
            WaveRcsPhoneProto.Info info = WaveRcsPhoneProto.parsePhoneData(c.getBlob(0));
            return info != null && info.token != null && info.token.length > 0 ? info : null;
        } catch (Throwable t) {
            Log.w(TAG, "could not read bugle settings: " + t.getMessage());
            return null;
        } finally {
            if (c != null) try { c.close(); } catch (Throwable ignored) {}
            if (db != null) try { db.close(); } catch (Throwable ignored) {}
            cleanup(stage);
        }
    }

    private static void cleanup(File stage) {
        try { stage.delete(); } catch (Throwable ignored) {}
        try { new File(stage.getAbsolutePath() + "-wal").delete(); } catch (Throwable ignored) {}
        try { new File(stage.getAbsolutePath() + "-shm").delete(); } catch (Throwable ignored) {}
        try { new File(stage.getAbsolutePath() + "-journal").delete(); } catch (Throwable ignored) {}
    }

    static String toBase64(byte[] bytes) {
        if (bytes == null || bytes.length == 0) return "";
        return android.util.Base64.encodeToString(bytes, android.util.Base64.NO_WRAP);
    }

    static String asUtf8(byte[] bytes) {
        if (bytes == null || bytes.length == 0) return "";
        try {
            String s = new String(bytes, StandardCharsets.UTF_8);
            for (int i = 0; i < s.length(); i++) {
                char ch = s.charAt(i);
                if (ch < 0x20 || ch > 0x7e) return "";
            }
            return s;
        } catch (Throwable ignored) {
            return "";
        }
    }

    private static String runRoot(String script) {
        Process p = null;
        try {
            p = new ProcessBuilder("su", "-c", "sh").redirectErrorStream(true).start();
            OutputStream os = p.getOutputStream();
            os.write((script + "\nexit\n").getBytes(StandardCharsets.UTF_8));
            os.flush();
            os.close();
            InputStream in = p.getInputStream();
            ByteArrayOutputStream out = new ByteArrayOutputStream();
            byte[] buf = new byte[1024];
            int n;
            while ((n = in.read(buf)) > 0) {
                out.write(buf, 0, n);
                if (out.size() > 16384) break;
            }
            p.waitFor();
            return new String(out.toByteArray(), StandardCharsets.UTF_8);
        } catch (Throwable t) {
            Log.w(TAG, "root copy failed: " + t.getMessage());
            return "";
        } finally {
            if (p != null) try { p.destroy(); } catch (Throwable ignored) {}
        }
    }
}
