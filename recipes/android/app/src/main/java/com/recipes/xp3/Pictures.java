package com.recipes.xp3;

import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.os.Handler;
import android.os.Looper;
import android.util.LruCache;
import android.widget.ImageView;

import com.xp3.common.ui.Ui;

import java.util.concurrent.ExecutorService;

/**
 * Pictures asked of the source in the background, decoded no larger than
 * the view needs, and kept in memory while the app runs.
 *
 * A view asks with the picture's name; the view is tagged with it, so a
 * list row reused for another recipe by the time the picture comes is left
 * alone. A picture that doesn't come leaves the view as it was: the empty
 * square, or no photo at all, says enough.
 */
final class Pictures {

    private static final ExecutorService WORKERS = Ui.workers("recipes-pictures", 2);
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    /** About five megabytes: a few pages of thumbnails and the photos of the recipes open lately. */
    private static final LruCache<String, Bitmap> CACHE = new LruCache<String, Bitmap>(5 * 1024 * 1024) {
        @Override
        protected int sizeOf(String key, Bitmap value) {
            return value.getByteCount();
        }
    };

    private Pictures() {}

    interface Shown {
        void shown(boolean ok);
    }

    /**
     * Shows picture `ref` in `view`, decoded to at least `width` by `height`
     * pixels (it is cropped to fill); `whenShown`, if any, runs once it is
     * there, or with false if it never comes.
     */
    static void show(final ImageView view, final String ref, final int width, final int height, final Shown whenShown) {
        final String key = ref + "@" + width + "x" + height;
        view.setTag(key);
        Bitmap cached = ref.isEmpty() ? null : CACHE.get(key);
        if (cached != null) {
            view.setImageBitmap(cached);
            if (whenShown != null) whenShown.shown(true);
            return;
        }
        view.setImageDrawable(null);
        if (ref.isEmpty()) {
            if (whenShown != null) whenShown.shown(false);
            return;
        }
        final Source source = Backend.get(view.getContext()).source();
        WORKERS.execute(() -> {
            Bitmap bitmap = CACHE.get(key);
            if (bitmap == null) {
                try {
                    bitmap = decode(source.image(ref), width, height);
                    if (bitmap != null) CACHE.put(key, bitmap);
                } catch (Exception | OutOfMemoryError e) {
                    bitmap = null;
                }
            }
            final Bitmap result = bitmap;
            MAIN.post(() -> {
                if (!key.equals(view.getTag())) return;
                if (result != null) view.setImageBitmap(result);
                if (whenShown != null) whenShown.shown(result != null);
            });
        });
    }

    /** The bytes as a bitmap, halved while it stays at least width by height. */
    static Bitmap decode(byte[] bytes, int width, int height) {
        BitmapFactory.Options bounds = new BitmapFactory.Options();
        bounds.inJustDecodeBounds = true;
        BitmapFactory.decodeByteArray(bytes, 0, bytes.length, bounds);
        if (bounds.outWidth <= 0 || bounds.outHeight <= 0) return null;
        int sample = 1;
        while (bounds.outWidth / (sample * 2) >= width && bounds.outHeight / (sample * 2) >= height) sample *= 2;
        BitmapFactory.Options options = new BitmapFactory.Options();
        options.inSampleSize = sample;
        options.inPreferredConfig = Bitmap.Config.RGB_565;
        return BitmapFactory.decodeByteArray(bytes, 0, bytes.length, options);
    }
}
