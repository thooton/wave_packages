package com.dreamingspanish.xp3;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.os.Handler;
import android.os.Looper;
import android.util.LruCache;

import com.dreamingspanish.xp3.catalog.Video;
import com.xp3.common.Http;
import com.xp3.common.ui.Ui;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.URI;
import java.util.Arrays;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Future;

/**
 * The videos' pictures, from Dreaming's public image host: plain requests
 * that carry nothing of the guest or the account. The feed asks only for the
 * video it has settled on and its neighbours, so holding a key down fetches
 * nothing. Kept as sent in the cache directory, and decoded in memory at
 * about the size drawn. One that doesn't come leaves the scene.
 */
final class Pictures {

    interface Arrived {
        void arrived(String id);
    }

    private static final int MOST_BYTES = 2 * 1024 * 1024;
    private static final long DISK_BYTES = 12L * 1024 * 1024;
    private static final long RETRY_MS = 60000;

    private final Http http = new Http();
    private final ExecutorService worker = Ui.worker("dreaming-pictures");
    private final Handler main = new Handler(Looper.getMainLooper());
    private final LruCache<String, Bitmap> memory = new LruCache<String, Bitmap>(3 * 1024 * 1024) {
        @Override
        protected int sizeOf(String id, Bitmap bitmap) {
            return bitmap.getByteCount();
        }
    };
    private final Map<String, Future<?>> waiting = new HashMap<String, Future<?>>();
    private final Map<String, Long> failed = new HashMap<String, Long>();
    private final File folder;
    private final int width;
    private final int height;
    private final Arrived arrived;

    Pictures(Context context, int width, int height, Arrived arrived) {
        this.folder = new File(context.getCacheDir(), "pictures");
        this.width = width;
        this.height = height;
        this.arrived = arrived;
    }

    Bitmap get(Video video) {
        return memory.get(video.id);
    }

    /** Asks for these, the first first, and forgets whatever was asked for before and hasn't started. */
    void want(Video... videos) {
        // Made-up videos have no pictures.
        if (Source.fixtureMode() != null) return;
        Set<String> wanted = new HashSet<String>();
        for (Video video : videos) if (video != null) wanted.add(video.id);
        for (String id : waiting.keySet().toArray(new String[0])) {
            if (!wanted.contains(id) && waiting.get(id).cancel(false)) waiting.remove(id);
        }
        for (final Video video : videos) {
            if (video == null || waiting.containsKey(video.id) || memory.get(video.id) != null) continue;
            Long when = failed.get(video.id);
            if (when != null && System.currentTimeMillis() - when < RETRY_MS) continue;
            waiting.put(video.id, worker.submit(() -> {
                Bitmap bitmap = null;
                try {
                    bitmap = load(video);
                } catch (Exception | OutOfMemoryError e) {
                    // The scene stays.
                }
                final Bitmap got = bitmap;
                main.post(() -> {
                    waiting.remove(video.id);
                    if (got == null) {
                        failed.put(video.id, System.currentTimeMillis());
                        return;
                    }
                    failed.remove(video.id);
                    memory.put(video.id, got);
                    arrived.arrived(video.id);
                });
            }));
        }
    }

    void shutdown() {
        worker.shutdownNow();
        main.removeCallbacksAndMessages(null);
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
        if (!folder.isDirectory() && !folder.mkdirs()) throw new IOException("No cache");
        File part = new File(folder, video.id + ".part");
        try {
            try (FileOutputStream out = new FileOutputStream(part)) {
                out.write(bytes);
            }
            if (!part.renameTo(file)) throw new IOException("Not kept");
        } finally {
            part.delete();
        }
        trim();
        return decode(file);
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
    private void trim() {
        File[] files = folder.listFiles();
        if (files == null) return;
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
        while (options.outWidth / (sample * 2) >= width && options.outHeight / (sample * 2) >= height) sample *= 2;
        options.inJustDecodeBounds = false;
        options.inSampleSize = sample;
        options.inPreferredConfig = Bitmap.Config.RGB_565;
        Bitmap bitmap = BitmapFactory.decodeFile(file.getPath(), options);
        if (bitmap != null) bitmap.prepareToDraw();
        return bitmap;
    }
}
