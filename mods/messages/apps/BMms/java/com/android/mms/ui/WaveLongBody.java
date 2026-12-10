package com.android.mms.ui;

import android.graphics.Canvas;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.os.Process;
import android.text.Layout;
import android.text.Spannable;
import android.text.SpannableString;
import android.text.SpannedString;
import android.text.style.URLSpan;
import android.text.util.Linkify;
import android.util.Log;
import android.view.View;
import android.view.ViewTreeObserver;
import android.widget.TextView;

import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.regex.Matcher;

/**
 * PERF(long message): keeps an exceptionally long message body whole and inline in its bubble,
 * like any other message, without the work that made it lag. See docs/fixes/long-message.
 *
 * <ul>
 * <li>Links: stock autoLink ran Linkify (phone numbers through libphonenumber) on the whole body on
 * the main thread, again on every bind (twice per bind). A long body is shown at once and its
 * links are found once on a background thread, cached and added to the shown text when ready.
 * <li>Layout: autoLink made the text Spannable, so TextView built a DynamicLayout, which also
 * measures every line's glyph bounds. The body is shown as an immutable SpannedString instead
 * (a StaticLayout; the bubble's links aren't clickable, so nothing needs it Spannable).
 * <li>Measuring: a wrap_content TextView measured the width of every paragraph on each measure
 * pass. When one paragraph is already wider than the bubble, the body fills the bubble's maximum
 * width, so it is measured at that width exactly.
 * <li>Drawing: a recorded TextView holds every line of its layout; selecting the row or rebinding
 * it re-recorded hundreds of lines. A tall body records the lines near the screen only, and
 * records again before scrolling would reach the edge of what it recorded.
 * </ul>
 */
final class WaveLongBody {
    private WaveLongBody() {}

    private static final String TAG = "Mms";

    /** Bodies at least this long take the long paths; ordinary messages never do. */
    static final int LONG_CHARS = 2000;
    /** A body view taller than this records only the lines near the screen. */
    static final int TALL_PX = WaveTallBubble.TALL;

    static boolean isLong(CharSequence text) {
        return text != null && text.length() >= LONG_CHARS;
    }

    static boolean isBodyView(int id) {
        return id == 0x7f0f00d3 || id == 0x7f0f00d5; // text_top, text_bottom (received and sent rows)
    }

    /** URL spans found in a body: ranges and targets. */
    static final class Links {
        private final int[] ranges;
        private final String[] urls;

        Links(int[] ranges, String[] urls) {
            this.ranges = ranges;
            this.urls = urls;
        }

        int count() {
            return urls.length;
        }

        /** Linkify replaces the URL spans a text already has; so do we. */
        static void clear(Spannable s) {
            for (URLSpan old : s.getSpans(0, s.length(), URLSpan.class)) s.removeSpan(old);
        }

        void apply(Spannable s) {
            for (int i = 0; i < urls.length; i++) {
                if (s.getSpans(ranges[2 * i], ranges[2 * i + 1], URLSpan.class).length != 0) continue;
                s.setSpan(new URLSpan(urls[i]), ranges[2 * i], ranges[2 * i + 1],
                        Spannable.SPAN_EXCLUSIVE_EXCLUSIVE);
            }
        }
    }

    private static final class Key {
        final String body;
        final int mask;

        Key(String body, int mask) {
            this.body = body;
            this.mask = mask;
        }

        @Override public boolean equals(Object obj) {
            if (!(obj instanceof Key)) return false;
            Key other = (Key) obj;
            return mask == other.mask && body.equals(other.body);
        }

        @Override public int hashCode() {
            return 31 * body.hashCode() + mask;
        }
    }

    // Main thread only. In-flight work doesn't hold on to a recycled row or its activity.
    private static final int CACHE_SIZE = 8;
    private static final LinkedHashMap<Key, Links> CACHE =
            new LinkedHashMap<Key, Links>(CACHE_SIZE, 0.75f, true) {
                @Override protected boolean removeEldestEntry(Map.Entry<Key, Links> e) {
                    return size() > CACHE_SIZE;
                }
            };
    private static final HashMap<Key, ArrayList<WeakReference<WaveComposePerf.RowTextView>>> PENDING = new HashMap<>();
    private static ExecutorService sExecutor;
    private static final Handler MAIN = new Handler(Looper.getMainLooper());

    static Links cachedLinks(String body, int mask) {
        return CACHE.get(new Key(body, mask));
    }

    /** Find the links off the main thread; coalesce duplicate requests for the same body. */
    static void findLinks(WaveComposePerf.RowTextView view, String body, int mask) {
        Key key = new Key(body, mask);
        ArrayList<WeakReference<WaveComposePerf.RowTextView>> waiting = PENDING.get(key);
        if (waiting != null) {
            for (WeakReference<WaveComposePerf.RowTextView> ref : waiting) {
                if (ref.get() == view) return;
            }
            waiting.add(new WeakReference<>(view));
            return;
        }
        waiting = new ArrayList<>(2);
        waiting.add(new WeakReference<>(view));
        PENDING.put(key, waiting);
        executor().execute(() -> {
            Links found;
            try {
                found = computeLinks(key.body, key.mask);
            } catch (RuntimeException e) {
                Log.w(TAG, "long body links", e);
                found = new Links(new int[0], new String[0]);
            }
            final Links links = found;
            MAIN.post(() -> {
                CACHE.put(key, links);
                ArrayList<WeakReference<WaveComposePerf.RowTextView>> views = PENDING.remove(key);
                for (WeakReference<WaveComposePerf.RowTextView> ref : views) {
                    WaveComposePerf.RowTextView v = ref.get();
                    if (v != null) v.onLinks(key.body, key.mask, links);
                }
            });
        });
    }

    private static synchronized ExecutorService executor() {
        if (sExecutor == null) {
            sExecutor = Executors.newSingleThreadExecutor(r -> {
                Thread t = new Thread(() -> {
                    Process.setThreadPriority(Process.THREAD_PRIORITY_BACKGROUND);
                    r.run();
                }, "WaveLongBody");
                t.setDaemon(true);
                return t;
            });
        }
        return sExecutor;
    }

    /** What the row TextView's autoLink and street matching add (any thread). */
    static Links computeLinks(String text, int mask) {
        SpannableString s = new SpannableString(text);
        int linkify = mask & ~Linkify.MAP_ADDRESSES;
        if (linkify != 0) Linkify.addLinks(s, linkify);
        if ((mask & Linkify.MAP_ADDRESSES) != 0) {
            Matcher m = WaveStreetAddress.matches(text);
            while (m != null && m.find()) {
                int start = m.start(), end = m.end();
                if (s.getSpans(start, end, URLSpan.class).length != 0) continue;
                s.setSpan(new URLSpan("geo:0,0?q=" + Uri.encode(m.group())), start, end,
                        Spannable.SPAN_EXCLUSIVE_EXCLUSIVE);
            }
        }
        URLSpan[] spans = s.getSpans(0, s.length(), URLSpan.class);
        int[] ranges = new int[spans.length * 2];
        String[] urls = new String[spans.length];
        for (int i = 0; i < spans.length; i++) {
            ranges[2 * i] = s.getSpanStart(spans[i]);
            ranges[2 * i + 1] = s.getSpanEnd(spans[i]);
            urls[i] = spans[i].getURL();
        }
        return new Links(ranges, urls);
    }

    /** StaticLayout can shape the whole body without the extra glyph-bound work in DynamicLayout. */
    static CharSequence shown(CharSequence source, int mask, Links links) {
        if (links == null && !(source instanceof android.text.Spanned)) return source;
        SpannableString s = new SpannableString(source);
        if ((mask & ~Linkify.MAP_ADDRESSES) != 0) Links.clear(s);
        if (links != null) links.apply(s);
        return new SpannedString(s);
    }

    // --- Measuring ---

    /**
     * The width spec to measure a long body with: EXACTLY the width TextView would pick when a
     * paragraph is at least as wide as the space it may take (its maximum width or the parent's
     * limit), else the spec unchanged.
     */
    static int exactWidth(TextView tv, int spec, int suggestedMinWidth) {
        int mode = View.MeasureSpec.getMode(spec);
        if (mode == View.MeasureSpec.EXACTLY) return spec;
        int maxWidth = tv.getMaxWidth();
        int minWidth = tv.getMinWidth();
        if (maxWidth < 0 || minWidth < 0) return spec; // ems-based limits: leave it to TextView.
        // TextView.onMeasure's order: desired, then max, min, suggested minimum, parent limit.
        int width = maxWidth;
        width = Math.max(width, minWidth);
        width = Math.max(width, suggestedMinWidth);
        if (mode == View.MeasureSpec.AT_MOST) width = Math.min(width, View.MeasureSpec.getSize(spec));
        if (width <= 0 || width == Integer.MAX_VALUE) return spec;
        int avail = width - tv.getCompoundPaddingLeft() - tv.getCompoundPaddingRight();
        if (!widestParagraphReaches(tv.getText(), tv, avail)) return spec;
        return View.MeasureSpec.makeMeasureSpec(width, View.MeasureSpec.EXACTLY);
    }

    /** Whether the longest paragraph of text is at least avail px wide (measures that one only). */
    private static boolean widestParagraphReaches(CharSequence text, TextView tv, int avail) {
        if (avail <= 0) return true;
        int len = text.length(), bestStart = 0, bestEnd = 0;
        for (int start = 0; start < len; ) {
            int end = start;
            while (end < len && text.charAt(end) != '\n') end++;
            if (end - start > bestEnd - bestStart) {
                bestStart = start;
                bestEnd = end;
            }
            start = end + 1;
        }
        if (bestEnd <= bestStart) return false;
        float w = Layout.getDesiredWidth(text, bestStart, bestEnd, tv.getPaint());
        return Math.ceil(w) >= avail;
    }

    // --- Drawing ---

    /**
     * Records only the part of a tall body near the screen: the visible part plus one window
     * height above and below. A pre-draw check records again before scrolling shows anything
     * outside it, so the text always looks whole.
     */
    static final class Window implements ViewTreeObserver.OnPreDrawListener {
        private final TextView view;
        private final int[] loc = new int[2];
        private ViewTreeObserver observer;
        private int visibleTop, visibleBottom;
        private int drawnTop, drawnBottom;
        private int save;

        Window(TextView view) {
            this.view = view;
        }

        /** onDraw: true = clipped to the window (call restore after drawing). */
        boolean clip(Canvas canvas) {
            int h = view.getHeight();
            if (h <= TALL_PX || !canvas.isHardwareAccelerated()) {
                detach();
                return false;
            }
            if (!updateVisible()) return false;
            int margin = view.getRootView().getHeight();
            if (margin <= 0) margin = TALL_PX / 2;
            drawnTop = Math.max(0, visibleTop - margin);
            drawnBottom = Math.min(h, visibleBottom + margin);
            attach();
            save = canvas.save();
            canvas.clipRect(0, drawnTop, view.getWidth(), drawnBottom);
            return true;
        }

        void restore(Canvas canvas) {
            canvas.restoreToCount(save);
        }

        /** This view's rows inside its window, in its own coordinates. */
        private boolean updateVisible() {
            View root = view.getRootView();
            if (root == null || !view.isAttachedToWindow()) return false;
            view.getLocationInWindow(loc);
            int top = -loc[1], bottom = root.getHeight() - loc[1];
            int h = view.getHeight();
            visibleTop = Math.max(0, Math.min(h, top));
            visibleBottom = Math.max(visibleTop, Math.min(h, bottom));
            return true;
        }

        @Override
        public boolean onPreDraw() {
            if (updateVisible() && (visibleTop < drawnTop || visibleBottom > drawnBottom)) {
                view.invalidate(); // Recorded in this same frame, before anything outside shows.
            }
            return true;
        }

        private void attach() {
            ViewTreeObserver o = view.getViewTreeObserver();
            if (observer == o && o.isAlive()) return;
            detach();
            if (o.isAlive()) {
                o.addOnPreDrawListener(this);
                observer = o;
            }
        }

        void detach() {
            if (observer != null) {
                if (observer.isAlive()) observer.removeOnPreDrawListener(this);
                observer = null;
            }
        }
    }
}
