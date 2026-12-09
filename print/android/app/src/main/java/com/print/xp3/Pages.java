package com.print.xp3;

import android.content.ContentProviderClient;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Color;
import android.graphics.Matrix;
import android.graphics.pdf.PdfRenderer;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.RemoteException;
import android.util.LruCache;
import java.io.File;
import java.io.IOException;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Future;

/**
 * Reads PDFs with the phone's own renderer: how many pages a file has, its
 * pages drawn small (list thumbnails, the page strip) or to fit the
 * preview. The selected document has its own worker so that browsing
 * thumbnails cannot hold up Preview. A file is first opened by
 * {@link PdfCheck}, in its own process, and only drawn once it opened there.
 */
final class Pages {

    private Pages() {}

    /** Told on the main thread; `bitmap` is null when the file can't be read. */
    interface Drawn {
        void drawn(Bitmap bitmap);
    }

    interface Counted {
        /** The page count, or {@link #LOCKED} or {@link #BROKEN}. */
        void counted(int pages);
    }

    static final int LOCKED = -2;
    static final int BROKEN = -3;

    private static final ExecutorService THUMBNAILS = com.xp3.common.ui.Ui.worker("thumbnails");
    private static final ExecutorService PREVIEWS = com.xp3.common.ui.Ui.worker("preview");
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final Map<String, Integer> COUNTS = new HashMap<String, Integer>();
    private static final LruCache<String, Bitmap> SMALL = new LruCache<String, Bitmap>(4 << 20) {
        @Override
        protected int sizeOf(String key, Bitmap value) {
            return value.getByteCount();
        }
    };

    private static Context context;

    /** Before anything else is asked: from the activity and the service. */
    static void start(Context c) {
        context = c.getApplicationContext();
    }

    private static String key(File file) {
        return file.getPath() + "@" + file.lastModified() + ":" + file.length();
    }

    /** The count if already known, else -1. */
    static synchronized int known(File file) {
        Integer count = COUNTS.get(key(file));
        return count == null ? -1 : count;
    }

    private static synchronized void keep(File file, int count) {
        COUNTS.put(key(file), count);
    }

    /** Off the main thread. */
    static int countNow(File file) {
        int known = known(file);
        if (known != -1) return known;
        int count = check(file);
        keep(file, count);
        return count;
    }

    /** Asks {@link PdfCheck}, starting it afresh when it ended after a bad file. */
    private static int check(File file) {
        for (int attempt = 0; attempt < 5; attempt++) {
            if (attempt > 0) android.os.SystemClock.sleep(50);
            ContentProviderClient client = context.getContentResolver().acquireUnstableContentProviderClient(PdfCheck.uri(context));
            if (client == null) break;
            try {
                Bundle answer = client.call(PdfCheck.PAGES, file.getPath(), null);
                if (answer != null) return answer.getInt(PdfCheck.PAGES, BROKEN);
            } catch (RemoteException | RuntimeException e) {
                // That process ended: the next attempt starts another.
            } finally {
                client.release();
            }
        }
        return BROKEN;
    }

    /** Page `index` of `file`, to fit `width` x `height` pixels (kept small ones are reused). */
    static void draw(final File file, final int index, final int width, final int height, final Drawn answer) {
        final String key = key(file) + "#" + index + "@" + width + "x" + height;
        Bitmap kept = SMALL.get(key);
        if (kept != null) {
            answer.drawn(kept);
            return;
        }
        THUMBNAILS.execute(() -> {
            // List thumbnails are just a file cue. Don't parse or rewrite all the forms in a folder.
            Bitmap bitmap = index < countNow(file)
                ? render(file, index, width, height, PdfRenderer.Page.RENDER_MODE_FOR_DISPLAY) : null;
            if (bitmap != null && width * height <= 64 * 64) SMALL.put(key, bitmap);
            MAIN.post(() -> answer.drawn(bitmap));
        });
    }

    /** One screen's print-ready source; open it once, even when the user flips through pages. */
    static final class Preview {
        private final File file;
        // Accessed only on PREVIEWS.
        private PdfSource source;
        // Accessed only on the main thread.
        private Future<?> pending;
        private int request;
        private boolean closed;

        Preview(File file) {
            this.file = file;
        }

        void count(Counted answer) {
            int known = known(file);
            if (known != -1) {
                answer.counted(known);
                return;
            }
            pending = PREVIEWS.submit(() -> {
                int pages = countNow(file);
                MAIN.post(() -> { if (!closed) answer.counted(pages); });
            });
        }

        void draw(int index, int width, int height, Drawn answer) {
            if (closed) return;
            int id = ++request;
            if (pending != null) pending.cancel(false);
            pending = PREVIEWS.submit(() -> {
                Bitmap bitmap = drawPrepared(index, width, height);
                MAIN.post(() -> {
                    if (!closed && request == id) answer.drawn(bitmap);
                    else if (bitmap != null) bitmap.recycle();
                });
            });
        }

        private Bitmap drawPrepared(int index, int width, int height) {
            try {
                if (source == null) source = PdfSource.open(context, file);
                // The flattened copy still contains any optional-content layers.
                // Use their print visibility here, just as for a raster job.
                return render(source.file, index, width, height, PdfRenderer.Page.RENDER_MODE_FOR_PRINT);
            } catch (IOException | RuntimeException | OutOfMemoryError e) {
                return null;
            }
        }

        void close() {
            closed = true;
            if (pending != null) pending.cancel(false);
            PREVIEWS.execute(() -> {
                if (source != null) source.close();
            });
        }
    }

    private static Bitmap render(File file, int index, int width, int height, int mode) {
        Bitmap bitmap = null;
        try (PdfRenderer renderer = PdfDocument.openRenderer(file)) {
            if (index >= renderer.getPageCount()) return null;
            try (PdfRenderer.Page page = renderer.openPage(index)) {
                if (page.getWidth() <= 0 || page.getHeight() <= 0) return null;
                float scale = Math.min(width / (float) page.getWidth(), height / (float) page.getHeight());
                int w = Math.max(1, Math.round(page.getWidth() * scale));
                int h = Math.max(1, Math.round(page.getHeight() * scale));
                bitmap = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888);
                bitmap.eraseColor(Color.WHITE);
                Matrix matrix = new Matrix();
                matrix.setScale(scale, scale);
                page.render(bitmap, null, matrix, mode);
                return bitmap;
            }
        } catch (IOException | RuntimeException | OutOfMemoryError e) {
            if (bitmap != null) bitmap.recycle();
            return null;
        }
    }
}
