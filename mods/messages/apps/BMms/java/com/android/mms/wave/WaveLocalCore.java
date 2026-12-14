package com.android.mms.wave;

import android.content.Context;
import android.text.TextUtils;
import android.util.Log;

import com.android.mms.wave.mm.Body;
import com.android.mms.wave.mm.MediaClient;

import org.json.JSONObject;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.util.UUID;

/**
 * FEAT(imessage, rcs): On-device native `mm-core` JNI host (`libmm_core.so`).
 *
 * Runs Apple iMessage and/or Google RCS (Tachygram) directly on the XP3800 without requiring
 * a separate bridge server, while routing wakeup alarms and brief partial wakelocks through
 * Android's AlarmManager / WakeupClock for deep-sleep battery preservation.
 */
public final class WaveLocalCore implements MediaClient.LocalBackend {
    private static final String TAG = "WaveLocalCore";
    private static final String SYSTEM_LIB_PATH = "/system/priv-app/BMms/lib/arm/libmm_core.so";

    private static volatile boolean sLoadAttempted;
    private static volatile boolean sAvailable;
    private static volatile String sLoadError = "";
    private static volatile String sVersion = "";

    public interface Callback {
        void onLocalBody(Body body);
        void onLocalScheduleWakeup(String key, long delayMs);
        void onLocalCancelWakeup(String key);
        void onLocalAcquireWakeLock(String holder, long maxMs);
        void onLocalReleaseWakeLock(String holder);
    }

    private final Context ctx;
    private final Callback callback;
    private final Object lock = new Object();
    private long handle = 0L;
    private boolean appleEnabled = false;
    private boolean rcsEnabled = false;

    public WaveLocalCore(Context ctx, Callback callback) {
        this.ctx = ctx.getApplicationContext();
        this.callback = callback;
    }

    /** Loads `libmm_core.so` once; returns true if the on-device native core is usable. */
    public static boolean isAvailable() {
        ensureLoaded();
        return sAvailable;
    }

    public static String getLoadError() {
        ensureLoaded();
        return sLoadError;
    }

    public static String getVersion() {
        ensureLoaded();
        return sVersion;
    }

    private static synchronized void ensureLoaded() {
        if (sLoadAttempted) return;
        sLoadAttempted = true;
        try {
            File f = new File(SYSTEM_LIB_PATH);
            if (f.isFile()) {
                System.load(SYSTEM_LIB_PATH);
            } else {
                System.loadLibrary("mm_core");
            }
            sVersion = nativeVersion();
            sAvailable = !TextUtils.isEmpty(sVersion);
            sLoadError = "";
            Log.i(TAG, "loaded native core: " + sVersion);
        } catch (Throwable t) {
            sAvailable = false;
            sVersion = "";
            sLoadError = t.getMessage() != null ? t.getMessage() : t.getClass().getSimpleName();
            Log.w(TAG, "native libmm_core.so unavailable: " + sLoadError);
        }
    }

    public boolean isRunning() {
        synchronized (lock) {
            return handle != 0L;
        }
    }

    public boolean isAppleEnabled() {
        synchronized (lock) {
            return handle != 0L && appleEnabled;
        }
    }

    public boolean isRcsEnabled() {
        synchronized (lock) {
            return handle != 0L && rcsEnabled;
        }
    }

    /** Starts (or restarts) the native core runtime for the requested on-device services. */
    public boolean start(boolean enableApple, boolean enableRcs,
                         String relayHost, String relayCode, int rcsSleepPollSecs) {
        if (!isAvailable()) {
            Log.w(TAG, "cannot start local core: " + getLoadError());
            return false;
        }
        if (!enableApple && !enableRcs) {
            stop();
            return false;
        }
        File baseDir = WaveMmFiles.get(ctx.getFilesDir(), "mm_local", "imsg_local");
        if (!baseDir.exists()) baseDir.mkdirs();

        synchronized (lock) {
            if (handle != 0L) {
                nativeStop(handle);
                handle = 0L;
                appleEnabled = false;
                rcsEnabled = false;
            }
            long h = nativeStart(
                    baseDir.getAbsolutePath(),
                    enableApple,
                    enableRcs,
                    relayHost == null ? "" : relayHost.trim(),
                    relayCode == null ? "" : relayCode.trim(),
                    Math.max(30, rcsSleepPollSecs),
                    this);
            if (h == 0L) {
                Log.e(TAG, "nativeStart returned 0");
                return false;
            }
            handle = h;
            appleEnabled = enableApple;
            rcsEnabled = enableRcs;
            Log.i(TAG, "started local core (apple=" + enableApple + ", rcs=" + enableRcs
                    + ", rcsSleepPollS=" + rcsSleepPollSecs + ")");
            return true;
        }
    }

    public void stop() {
        synchronized (lock) {
            if (handle != 0L) {
                long h = handle;
                handle = 0L;
                appleEnabled = false;
                rcsEnabled = false;
                try {
                    nativeStop(h);
                } catch (Throwable t) {
                    Log.w(TAG, "nativeStop failed", t);
                }
            }
        }
    }

    public boolean sendBody(Body body) {
        if (body == null) return false;
        byte[] encoded;
        try {
            encoded = body.encode();
        } catch (IOException e) {
            Log.w(TAG, "sendBody encode failed", e);
            return false;
        }
        synchronized (lock) {
            if (handle == 0L) return false;
            return nativeSendBody(handle, encoded);
        }
    }

    public void setScreenInteractive(boolean interactive) {
        synchronized (lock) {
            if (handle != 0L) {
                nativeSetScreenInteractive(handle, interactive);
            }
        }
    }

    public void onWakeupTick(String key) {
        synchronized (lock) {
            if (handle != 0L) {
                nativeOnWakeupTick(handle, key == null ? "" : key);
            }
        }
    }

    // -----------------------------------------------------------------------------------------
    // MediaClient.LocalBackend

    @Override
    public MediaClient.Result download(String id, boolean full, File dest) throws IOException {
        if (TextUtils.isEmpty(id) || dest == null) return null;
        String metaJson;
        synchronized (lock) {
            if (handle == 0L) return null;
            metaJson = nativeGetMediaVariant(handle, id, full);
        }
        if (TextUtils.isEmpty(metaJson)) return null;
        try {
            JSONObject obj = new JSONObject(metaJson);
            String srcPath = obj.optString("path", "");
            String mime = obj.optString("mime", "application/octet-stream");
            String name = obj.optString("name", "attachment");
            long len = obj.optLong("len", 0L);
            if (TextUtils.isEmpty(srcPath)) return null;
            File src = new File(srcPath);
            if (!src.isFile()) return null;
            File part = new File(dest.getPath() + ".part");
            copyFile(src, part);
            if (dest.exists() && !dest.delete()) {
                throw new IOException("Cannot replace " + dest);
            }
            if (!part.renameTo(dest)) {
                throw new IOException("Cannot finalize local media " + dest);
            }
            return new MediaClient.Result(dest, mime, name, len > 0L ? len : dest.length());
        } catch (IOException ioe) {
            throw ioe;
        } catch (Throwable t) {
            throw new IOException("Local media error: " + t.getMessage(), t);
        }
    }

    @Override
    public String upload(MediaClient.UploadSource source, long length, MediaClient.Progress progress)
            throws IOException {
        if (source == null) throw new IOException("Null upload source");
        File tmp = new File(ctx.getCacheDir(), "local_up_" + UUID.randomUUID().toString() + ".tmp");
        try {
            long written = 0L;
            try (InputStream in = source.open(); OutputStream out = new FileOutputStream(tmp)) {
                if (in == null) throw new IOException("Could not open attachment stream");
                byte[] buf = new byte[16 * 1024];
                int n;
                while ((n = in.read(buf)) > 0) {
                    out.write(buf, 0, n);
                    written += n;
                    if (progress != null) progress.onProgress(written, length);
                }
                out.flush();
            }
            String uploadId;
            synchronized (lock) {
                if (handle == 0L) throw new IOException("On-device messaging core is not running");
                uploadId = nativeStageUpload(handle, tmp.getAbsolutePath());
            }
            if (TextUtils.isEmpty(uploadId)) {
                throw new IOException("Failed to stage local attachment");
            }
            return uploadId;
        } finally {
            try {
                if (tmp.exists()) tmp.delete();
            } catch (Throwable ignored) {}
        }
    }

    private static void copyFile(File src, File dst) throws IOException {
        try (InputStream in = new FileInputStream(src); OutputStream out = new FileOutputStream(dst)) {
            byte[] buf = new byte[16 * 1024];
            int n;
            while ((n = in.read(buf)) > 0) {
                out.write(buf, 0, n);
            }
            out.flush();
        }
    }

    // -----------------------------------------------------------------------------------------
    // Callbacks invoked from native Rust threads via JNI

    @SuppressWarnings("unused")
    private void onNativeBody(byte[] raw) {
        if (raw == null || raw.length == 0 || callback == null) return;
        try {
            Body body = Body.decode(raw);
            callback.onLocalBody(body);
        } catch (Throwable t) {
            Log.w(TAG, "onNativeBody decode/dispatch failed", t);
        }
    }

    @SuppressWarnings("unused")
    private void onNativeScheduleWakeup(String key, long delayMs) {
        if (callback != null) {
            callback.onLocalScheduleWakeup(key, delayMs);
        }
    }

    @SuppressWarnings("unused")
    private void onNativeCancelWakeup(String key) {
        if (callback != null) {
            callback.onLocalCancelWakeup(key);
        }
    }

    @SuppressWarnings("unused")
    private void onNativeAcquireWakeLock(String holder, long maxMs) {
        if (callback != null) {
            callback.onLocalAcquireWakeLock(holder, maxMs);
        }
    }

    @SuppressWarnings("unused")
    private void onNativeReleaseWakeLock(String holder) {
        if (callback != null) {
            callback.onLocalReleaseWakeLock(holder);
        }
    }

    // -----------------------------------------------------------------------------------------
    // Native JNI entry points (crates/mm-android/src/lib.rs)

    private static native String nativeVersion();

    private static native long nativeStart(
            String stateDir,
            boolean enableApple,
            boolean enableRcs,
            String relayHost,
            String relayCode,
            int rcsSleepPollSecs,
            Object callback);

    private static native void nativeStop(long handle);

    private static native boolean nativeSendBody(long handle, byte[] body);

    private static native void nativeSetScreenInteractive(long handle, boolean interactive);

    private static native void nativeOnWakeupTick(long handle, String key);

    private static native String nativeGetMediaVariant(long handle, String mediaId, boolean full);

    private static native String nativeStageUpload(long handle, String srcPath);
}
