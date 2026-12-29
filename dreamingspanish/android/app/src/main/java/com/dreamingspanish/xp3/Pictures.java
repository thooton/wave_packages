package com.dreamingspanish.xp3;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.util.LruCache;

import com.dreamingspanish.xp3.catalog.Video;
import com.xp3.common.Http;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.URI;
import java.util.Arrays;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/** Bounded thumbnail cache. Visible and nearby rows replace the queue; work already running can finish. */
final class Pictures {
    private static final int WORKERS = 2;
    private static final int MOST_BYTES = 2 * 1024 * 1024;
    private static final long DISK_BYTES = 12L * 1024 * 1024;
    private static final long RETRY_MS = 60000;

    private final Http http = new Http();
    private final ExecutorService worker = Executors.newFixedThreadPool(WORKERS);
    private final Handler main = new Handler(Looper.getMainLooper());
    private final LruCache<String, Bitmap> memory = new LruCache<String, Bitmap>(3 * 1024 * 1024) {
        @Override
        protected int sizeOf(String id, Bitmap bitmap) {
            return bitmap.getByteCount();
        }
    };
    private final Set<String> inFlight = new HashSet<>();
    private List<Video> wanted;
    private boolean closed;
    private final Map<String, Long> failed = new HashMap<String, Long>();
    private final File folder;
    private final int width;
    private final int height;
    private final Runnable arrived;

    Pictures(Context context, int width, int height, Runnable arrived) {
        this.folder = new File(context.getCacheDir(), "pictures");
        this.width = width;
        this.height = height;
        this.arrived = arrived;
    }

    Bitmap get(Video video) {
        return memory.get(video.id);
    }

    /** The first pictures are most urgent. Only hand jobs to idle workers. */
    void want(List<Video> videos) {
        wanted = videos;
        pump();
    }

    private void pump() {
        if (closed || wanted == null) return;
        long now = SystemClock.uptimeMillis();
        final boolean fixture = Source.fixtureMode() != null;
        for (Video video : wanted) {
            if (inFlight.size() >= WORKERS) return;
            if (memory.get(video.id) != null || inFlight.contains(video.id)) continue;
            Long when = failed.get(video.id);
            if (when != null && now - when < RETRY_MS) continue;
            inFlight.add(video.id);
            worker.execute(() -> {
                Bitmap bitmap = null;
                try {
                    bitmap = fixture ? sample(video) : load(video);
                } catch (Exception | OutOfMemoryError ignored) {
                    // The fixed-size placeholder stays.
                }
                if (bitmap != null) bitmap.prepareToDraw();
                Bitmap got = bitmap;
                main.post(() -> {
                    if (closed) return;
                    inFlight.remove(video.id);
                    if (got == null) failed.put(video.id, SystemClock.uptimeMillis());
                    else {
                        failed.remove(video.id);
                        memory.put(video.id, got);
                        arrived.run();
                    }
                    pump();
                });
            });
        }
    }

    void shutdown() {
        closed = true;
        worker.shutdownNow();
        main.removeCallbacksAndMessages(null);
    }

    /** Synthetic thumbnails let QA exercise this path without publishing any real catalog captures. */
    private Bitmap sample(Video video) {
        Bitmap bitmap = Bitmap.createBitmap(width, height, Bitmap.Config.RGB_565);
        Canvas canvas = new Canvas(bitmap);
        Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        int n = Integer.parseInt(video.id.substring(video.id.length() - 3));
        int[] colors = {0xFF245758, 0xFF744736, 0xFF3A517B, 0xFF64507E, 0xFF3C5C42};
        canvas.drawColor(colors[n % colors.length]);
        paint.setColor(0x30FFFFFF);
        canvas.drawCircle(width * .85f, height * .38f, height * .55f, paint);
        canvas.drawCircle(width * .70f, height * .90f, height * .38f, paint);
        paint.setColor(0xFFFFFFFF);
        paint.setTextSize(height * .32f);
        paint.setTypeface(Look.MEDIUM);
        canvas.drawText(String.valueOf(n + 1), width * .10f, height * .65f, paint);
        return bitmap;
    }

    private Bitmap load(Video video) throws IOException, InterruptedException {
        File file = new File(folder, video.id + ".jpg");
        if (file.isFile()) {
            Bitmap kept = decode(file);
            if (kept != null) {
                file.setLastModified(System.currentTimeMillis());
                return kept;
            }
            file.delete();
        }
        byte[] bytes = fetch(video.thumbnailUrl);
        if (!folder.mkdirs() && !folder.isDirectory()) throw new IOException("No cache");
        File part = new File(folder, video.id + ".part");
        try {
            try (FileOutputStream out = new FileOutputStream(part)) {
                out.write(bytes);
            }
            if (!part.renameTo(file)) throw new IOException("Not kept");
        } finally {
            part.delete();
        }
        Bitmap decoded = decode(file);
        trim();
        return decoded;
    }

    private byte[] fetch(String url) throws IOException, InterruptedException {
        try (Http.Stream response = http.stream(Http.Request.to(URI.create(url)).identity().timeout(15000))) {
            Http.requireSuccess(response.status(), "Picture");
            if (response.length() > MOST_BYTES) throw new IOException("Picture too large");
            InputStream in = response.stream();
            ByteArrayOutputStream out = new ByteArrayOutputStream();
            byte[] buffer = new byte[8192];
            for (int count; (count = in.read(buffer)) >= 0; ) {
                out.write(buffer, 0, count);
                if (out.size() > MOST_BYTES) throw new IOException("Picture too large");
            }
            return out.toByteArray();
        }
    }

    /** The oldest go once there are too many. */
    private synchronized void trim() {
        File[] files = folder.listFiles();
        if (files == null) return;
        files = Arrays.stream(files).filter(file -> file.getName().endsWith(".jpg")).toArray(File[]::new);
        long total = 0;
        for (File file : files) total += file.length();
        if (total <= DISK_BYTES) return;
        final Map<File, Long> used = new HashMap<File, Long>();
        for (File file : files) used.put(file, file.lastModified());
        Arrays.sort(files, (a, b) -> Long.compare(used.get(a), used.get(b)));
        for (File file : files) {
            if (total <= DISK_BYTES * 3 / 4) return;
            total -= file.length();
            file.delete();
        }
    }

    private Bitmap decode(File file) {
        BitmapFactory.Options options = new BitmapFactory.Options();
        options.inJustDecodeBounds = true;
        BitmapFactory.decodeFile(file.getPath(), options);
        if (options.outWidth <= 0 || options.outHeight <= 0) return null;
        int sample = 1;
        while ((options.outWidth / (sample * 2) >= width && options.outHeight / (sample * 2) >= height)
            || options.outWidth / sample > 4 * width || options.outHeight / sample > 4 * height) sample *= 2;
        options.inJustDecodeBounds = false;
        options.inSampleSize = sample;
        options.inPreferredConfig = Bitmap.Config.RGB_565;
        Bitmap decoded = BitmapFactory.decodeFile(file.getPath(), options);
        if (decoded == null) return null;
        // Cache exactly the drawn thumbnail size; a rolling window always fits in memory.
        if (decoded.getWidth() == width && decoded.getHeight() == height) return decoded;
        Bitmap cropped = Bitmap.createBitmap(width, height, Bitmap.Config.RGB_565);
        float scale = Math.max(width / (float) decoded.getWidth(), height / (float) decoded.getHeight());
        float left = (width - scale * decoded.getWidth()) / 2;
        float top = (height - scale * decoded.getHeight()) / 2;
        new Canvas(cropped).drawBitmap(decoded, null, new RectF(left, top, width - left, height - top),
            new Paint(Paint.FILTER_BITMAP_FLAG));
        decoded.recycle();
        return cropped;
    }
}
