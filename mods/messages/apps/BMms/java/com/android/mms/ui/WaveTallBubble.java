package com.android.mms.ui;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.DrawableWrapper;
import android.util.AttributeSet;
import android.widget.LinearLayout;

/**
 * PERF(long message): keeps the bubble of an exceptionally long message drawn.
 *
 * The stock bubble is a {@code <shape>} with three rounded corners. A shape with per-corner radii
 * is a path, which HWUI rasterizes into a GPU texture; a path taller than the texture limit
 * (4096 px on the XP3800) is dropped with "Shape too large to be rendered into a texture", so a
 * very long message lost its bubble and showed light text on the grey list background.
 *
 * The rows' message block ({@link Block}) wraps its background in {@link Sliced} while it is
 * taller than {@link #TALL}: the same drawable is then drawn as clipped horizontal slices, each
 * small enough for one texture. The rounded ends come from the top and bottom slices; the slices
 * in between only show the straight sides, so it looks the same as the stock bubble. Shorter
 * blocks keep the stock drawable itself.
 */
public final class WaveTallBubble {
    private WaveTallBubble() {}

    /** Taller than this, the background is drawn in slices (well under the 4096 px limit). */
    static final int TALL = 2048;
    /** Height of each slice. */
    static final int SLICE = 1024;
    /** Hidden overlap past each slice edge: more than any bubble corner radius or stroke. */
    static final int OVERHANG = 128;

    private static int sBlockId = -1;

    /** The rows' message_block id, or 0. */
    static int blockId(Context c) {
        int id = sBlockId;
        if (id < 0) {
            try {
                id = c.getResources().getIdentifier("message_block", "id", c.getPackageName());
            } catch (RuntimeException e) {
                id = 0;
            }
            sBlockId = id;
        }
        return id;
    }

    /** For the row inflater: a message_block LinearLayout becomes a {@link Block}. */
    static boolean isBlock(Context c, AttributeSet a) {
        if (a == null) return false;
        int id = blockId(c);
        return id != 0 && a.getAttributeResourceValue("http://schemas.android.com/apk/res/android", "id", 0) == id;
    }

    /** The background a block of this height should have. */
    static Drawable adjust(Drawable d, int height) {
        if (d instanceof Sliced) {
            return height > TALL ? d : ((Sliced) d).getDrawable();
        }
        return d != null && height > TALL ? new Sliced(d) : d;
    }

    /** The message block: an ordinary vertical LinearLayout whose tall background is sliced. */
    public static class Block extends LinearLayout {
        public Block(Context c, AttributeSet a) {
            super(c, a);
        }

        @Override
        @SuppressWarnings("deprecation")
        public void setBackgroundDrawable(Drawable d) {
            // Called by View's constructor too, before this class's fields exist; uses none.
            Drawable want = adjust(d, getHeight());
            super.setBackgroundDrawable(want);
            if (want instanceof Sliced) ((Sliced) want).reattach();
        }

        @Override
        protected void onSizeChanged(int w, int h, int oldw, int oldh) {
            super.onSizeChanged(w, h, oldw, oldh);
            Drawable bg = getBackground();
            Drawable want = adjust(bg, h);
            if (want != bg) setBackgroundDrawable(want);
        }
    }

    /**
     * Draws a tall background as clipped slices of the wrapped drawable itself, so its tint,
     * state and alpha stay exactly the row's. The drawable is drawn at three slice-sized bounds
     * (top, middle and bottom) while its callback is detached, so the bounds changes don't
     * invalidate the row again. A recorded frame keeps each path, so HWUI caches its texture.
     */
    static final class Sliced extends DrawableWrapper {
        Sliced(Drawable d) {
            super(d);
        }

        /** View.setBackgroundDrawable clears the old background's callback, which was this one's. */
        void reattach() {
            Drawable d = getDrawable();
            if (d != null && d.getCallback() != this) d.setCallback(this);
        }

        @Override
        public void draw(Canvas canvas) {
            Drawable d = getDrawable();
            if (d == null) return;
            Rect r = getBounds();
            if (r.height() <= TALL) {
                d.draw(canvas);
                return;
            }
            Callback cb = d.getCallback();
            d.setCallback(null);
            try {
                int l = r.left, w = r.right, t = r.top, b = r.bottom, midEnd = b - SLICE;
                d.setBounds(l, t, w, t + SLICE + OVERHANG);
                slice(canvas, d, l, t, w, t + SLICE, 0);
                d.setBounds(l, 0, w, SLICE + 2 * OVERHANG);
                for (int y = t + SLICE; y < midEnd; y += SLICE) {
                    slice(canvas, d, l, y, w, Math.min(y + SLICE, midEnd), y - OVERHANG);
                }
                d.setBounds(l, b - SLICE - OVERHANG, w, b);
                slice(canvas, d, l, midEnd, w, b, 0);
            } finally {
                d.setBounds(r);
                d.setCallback(cb);
            }
        }

        private static void slice(Canvas canvas, Drawable d, int l, int t, int r, int b, int dy) {
            int save = canvas.save();
            canvas.clipRect(l, t, r, b);
            if (dy != 0) canvas.translate(0, dy);
            d.draw(canvas);
            canvas.restoreToCount(save);
        }
    }
}
