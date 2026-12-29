package com.dreamingspanish.xp3;

import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.os.SystemClock;
import android.text.Layout;
import android.text.StaticLayout;
import android.text.TextPaint;
import android.text.TextUtils;
import android.util.LruCache;
import android.view.KeyEvent;
import android.view.View;
import android.view.WindowInsets;
import android.view.accessibility.AccessibilityEvent;

import com.dreamingspanish.xp3.catalog.Video;
import com.dreamingspanish.xp3.look.Sky;

import java.util.ArrayList;
import java.util.List;

/**
 * The feed, drawn whole: the video under the d-pad is open, with its picture
 * and a number to read at arm's length; the one before it and the ones after
 * wait as bands, each in the colour of its difficulty. It reaches up behind
 * the status bar, which takes the first row's colour.
 *
 * Positions are indexes into the videos; -1 is the row for the easier ones
 * before them and size() the row for the ones after, while there are any.
 */
final class FeedView extends View {

    interface Listener {
        /** The d-pad landed on `position`. */
        void selected(int position);

        /** It has rested there a moment. */
        void settled(int position);

        void clicked(int position);
    }

    /** What an end of the list has to say: nothing more, more to come, or why it didn't. */
    static final String NONE = null;
    static final String MORE = "";

    private static final int ABOVE = 28;
    private static final int BELOW = 36;
    private static final int PICTURE = 135;
    private static final int BAND = 61;
    private static final int OPEN = PICTURE + BAND;
    private static final int PAD = 9;
    /** How fast rows follow the d-pad: this is the time to cover two thirds of what is left. */
    private static final float FOLLOW_MS = 45;
    private static final int SETTLE_MS = 140;
    private static final int FADE_MS = 160;

    private final float density = getResources().getDisplayMetrics().density;
    private final History history;
    private final Pictures pictures;
    private final Listener listener;
    private final Scene scene = new Scene();
    private List<Video> videos = new ArrayList<Video>();
    private String before = NONE;
    private String after = NONE;
    private int selected;
    /** Where the rows are, on their way to `selected`. */
    private float at;
    private long drawnAt;
    private String shownId;
    private long shownAt;

    private final Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint image = new Paint(Paint.FILTER_BITMAP_FLAG);
    private final TextPaint bigNumber;
    private final TextPaint number;
    private final TextPaint title;
    private final TextPaint rowTitle;
    private final TextPaint meta;
    private final TextPaint length;
    private final RectF box = new RectF();
    private final Rect source = new Rect();
    /** The words of the rows lately drawn, laid out once. */
    private final LruCache<String, StaticLayout> words = new LruCache<String, StaticLayout>(80);
    private final Runnable settle = new Runnable() {
        @Override
        public void run() {
            listener.settled(selected);
        }
    };

    FeedView(Context context, History history, Listener listener) {
        super(context);
        this.history = history;
        this.listener = listener;
        this.pictures = new Pictures(context, px(240), px(PICTURE), id -> {
            Video video = video(selected);
            if (video != null && video.id.equals(id)) shown(id);
            invalidate();
        });
        bigNumber = type(Type.extrabold(context), 48, -.05f);
        number = type(Type.extrabold(context), 20, -.03f);
        title = type(Type.semibold(context), 14, 0);
        rowTitle = type(Type.semibold(context), 12.5f, 0);
        meta = type(Type.regular(context), 11.5f, 0);
        length = type(Type.semibold(context), 11.5f, 0);
        setId(View.generateViewId());
        setFocusable(true);
        setClickable(true);
        setDefaultFocusHighlightEnabled(false);
        setOnClickListener(v -> listener.clicked(selected));
        setSystemUiVisibility(SYSTEM_UI_FLAG_LAYOUT_STABLE | SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN);
    }

    @Override
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        requestApplyInsets();
    }

    /** Room for the status bar, coloured here. */
    @Override
    public WindowInsets onApplyWindowInsets(WindowInsets insets) {
        setPadding(0, insets.getSystemWindowInsetTop(), 0, 0);
        return insets;
    }

    private TextPaint type(Typeface face, float size, float spacing) {
        TextPaint paint = new TextPaint(Paint.ANTI_ALIAS_FLAG);
        paint.setTypeface(face);
        paint.setTextSize(size * density);
        paint.setLetterSpacing(spacing);
        return paint;
    }

    private int px(float dp) {
        return Math.round(dp * density);
    }

    // ---- What it shows ------------------------------------------------------

    /** Starts over with these, the first of them selected. */
    void show(List<Video> list, String before, String after) {
        videos = list;
        this.before = before;
        this.after = after;
        selected = 0;
        clamp();
        at = selected;
        moved();
    }

    void ends(String before, String after) {
        this.before = before;
        this.after = after;
        clamp();
        describe(false);
        invalidate();
    }

    /** `count` videos were put before the ones here: whatever was selected still is. */
    void prepended(int count) {
        selected += count;
        at += count;
        moved();
    }

    /** `selected` may have become a video by a page arriving under it. */
    void appended() {
        moved();
    }

    int selected() {
        return selected;
    }

    void select(int position) {
        selected = position;
        clamp();
        at = selected;
        moved();
    }

    Video selectedVideo() {
        return video(selected);
    }

    void shutdown() {
        removeCallbacks(settle);
        pictures.shutdown();
    }

    private int first() {
        return before != NONE ? -1 : 0;
    }

    private int last() {
        return after != NONE ? videos.size() : videos.size() - 1;
    }

    private void clamp() {
        selected = Math.max(first(), Math.min(last(), selected));
        at = Math.max(first(), Math.min(Math.max(first(), last()), at));
    }

    private Video video(int position) {
        return position >= 0 && position < videos.size() ? videos.get(position) : null;
    }

    /** The difficulty whose colour a row wears: an end row takes its neighbour's. */
    private float difficulty(int position) {
        if (videos.isEmpty()) return 100;
        return videos.get(Math.max(0, Math.min(videos.size() - 1, position))).difficulty;
    }

    // ---- Keys ---------------------------------------------------------------

    @Override
    public boolean onKeyDown(int key, KeyEvent event) {
        if (key == KeyEvent.KEYCODE_DPAD_DOWN || key == KeyEvent.KEYCODE_DPAD_UP) {
            int to = selected + (key == KeyEvent.KEYCODE_DPAD_DOWN ? 1 : -1);
            if (to >= first() && to <= last()) {
                selected = to;
                moved();
            }
            return true;
        }
        return super.onKeyDown(key, event);
    }

    private void moved() {
        Video video = video(selected);
        shownId = null;
        if (video != null && pictures.get(video) != null) {
            shownId = video.id;
            shownAt = 0;
        }
        bar();
        describe(true);
        removeCallbacks(settle);
        postDelayed(settle, SETTLE_MS);
        listener.selected(selected);
        invalidate();
    }

    /** The feed has rested on a video: its picture, then its neighbours'. */
    void fetchPictures() {
        pictures.want(video(selected), video(selected + 1), video(selected - 1));
    }

    private void shown(String id) {
        shownId = id;
        shownAt = SystemClock.uptimeMillis();
    }

    /** Dark or light status icons, by the colour behind them. */
    private void bar() {
        boolean day = Sky.day(difficulty(Math.max(first(), selected - 1)));
        int now = getSystemUiVisibility();
        int next = day ? now | SYSTEM_UI_FLAG_LIGHT_STATUS_BAR : now & ~SYSTEM_UI_FLAG_LIGHT_STATUS_BAR;
        if (next != now) setSystemUiVisibility(next);
    }

    private void describe(boolean announce) {
        Video video = video(selected);
        String what;
        if (video != null) {
            what = video.difficulty + ". " + video.title + ". " + meta(video) + ". " + time(video)
                + (history.watched(video.id) ? ". Watched" : "");
        } else {
            what = failed(selected) ? edge(selected) + ". Try again" : "Loading";
        }
        if (TextUtils.equals(what, getContentDescription())) return;
        setContentDescription(what);
        if (announce) sendAccessibilityEvent(AccessibilityEvent.TYPE_VIEW_SELECTED);
    }

    // ---- Drawing ------------------------------------------------------------

    private void step() {
        long now = SystemClock.uptimeMillis();
        if (at != selected) {
            if (!ValueAnimator.areAnimatorsEnabled()) {
                at = selected;
            } else {
                // A held key can run ahead of the rows, but never out of sight.
                at = Math.max(selected - 2, Math.min(selected + 2, at));
                float passed = Math.min(50, drawnAt == 0 ? 16 : now - drawnAt);
                at += (selected - at) * (1 - (float) Math.exp(-passed / FOLLOW_MS));
                if (Math.abs(selected - at) < .008f) at = selected;
            }
        }
        drawnAt = at == selected ? 0 : now;
        if (at != selected) postInvalidateOnAnimation();
    }

    @Override
    protected void onDraw(Canvas canvas) {
        if (videos.isEmpty() && before == NONE && after == NONE) return;
        step();
        int bar = getPaddingTop();
        int from = (int) Math.floor(at);
        float part = at - from;
        float width = getWidth();

        // The row above slides out under the status bar as the next one opens.
        float top = bar + px(ABOVE) * (from > first() ? 1 - part : 0);
        int row = from;
        float y = top;
        if (from > first()) {
            row = from - 1;
            y = top - px(ABOVE);
        }
        canvas.save();
        canvas.clipRect(0, bar, width, getHeight());
        int lastDrawn = row;
        for (; row <= last() && y < getHeight(); row++) {
            float open = Math.max(0, 1 - Math.abs(row - at));
            float shut = row < at ? px(ABOVE) : px(BELOW);
            float height = Math.round(shut + (px(OPEN) - shut) * open);
            if (y + height > bar) row(canvas, row, y, width, height, open);
            y += height;
            lastDrawn = row;
        }
        if (y < getHeight()) {
            fill.setColor(back(lastDrawn));
            canvas.drawRect(0, y, width, getHeight(), fill);
        }
        canvas.restore();
        int above = Math.max(first(), from - 1);
        fill.setColor(from > first() ? Sky.mix(back(above), back(from), part) : back(from));
        canvas.drawRect(0, 0, width, bar, fill);
    }

    /** A row's colour: the open one's own sky, and further off paler or deeper. */
    private int back(int row) {
        float d = difficulty(row);
        float off = Math.abs(row - at);
        return off < 1 ? Sky.mix(Sky.color(d), Sky.far(d, 0), off) : Sky.far(d, off - 1);
    }

    private void row(Canvas canvas, int row, float y, float width, float height, float open) {
        canvas.save();
        canvas.translate(0, y);
        canvas.clipRect(0, 0, width, height);
        canvas.drawColor(back(row));
        float shown = Math.min(1, open * 1.6f);
        float shut = Math.max(0, 1 - open * 3);
        Video video = video(row);
        int ink = Sky.ink(difficulty(row));
        if (video == null) {
            edge(canvas, row, width, height, ink, open);
        } else {
            if (shown > 0) open(canvas, video, width, ink, shown);
            if (shut > 0) shut(canvas, video, row < at, width, height, ink, shut);
        }
        canvas.restore();
    }

    private void open(Canvas canvas, Video video, float width, int ink, float alpha) {
        int picture = px(PICTURE);
        Bitmap bitmap = pictures.get(video);
        float in = 1;
        if (bitmap != null && video.id.equals(shownId) && shownAt > 0) {
            in = Math.min(1, (SystemClock.uptimeMillis() - shownAt) / (float) FADE_MS);
            if (in < 1) postInvalidateOnAnimation();
        }
        if (bitmap == null || in < 1) scene.draw(canvas, video.difficulty, width, picture, .5f, -1);
        if (bitmap != null) {
            // Filled, cropping whichever way it is longer.
            float scale = Math.max(width / bitmap.getWidth(), picture / (float) bitmap.getHeight());
            int w = Math.round(width / scale);
            int h = Math.round(picture / scale);
            int left = (bitmap.getWidth() - w) / 2;
            int up = (bitmap.getHeight() - h) / 2;
            source.set(left, up, left + w, up + h);
            box.set(0, 0, width, picture);
            image.setAlpha(Math.round(255 * in));
            canvas.drawBitmap(bitmap, source, box, image);
        }

        int at = history.position(video.id);
        length.setColor(fade(0xFFFFFFFF, alpha));
        String time = time(video);
        float wide = length.measureText(time) + px(14);
        box.set(width - px(6) - wide, picture - px(23), width - px(6), picture - px(6));
        fill.setColor(fade(0xCC0D0818, alpha));
        canvas.drawRoundRect(box, px(8.5f), px(8.5f), fill);
        canvas.drawText(time, box.left + px(7), middle(length, box.centerY()), length);
        if (at > 0 && video.durationSeconds > 0) {
            fill.setColor(0x990D0818);
            canvas.drawRect(0, picture - px(3), width, picture, fill);
            fill.setColor(0xFFFFFFFF);
            canvas.drawRect(0, picture - px(3), width * Math.min(1, at / (float) video.durationSeconds), picture, fill);
        }

        // The band: the number, and beside it what it is and who with.
        float middle = picture + px(BAND) / 2f;
        String score = String.valueOf(video.difficulty);
        bigNumber.setColor(fade(ink, alpha));
        canvas.drawText(score, px(PAD - 1), middle(bigNumber, middle), bigNumber);
        float x = px(PAD - 1) + bigNumber.measureText(score) + px(10);
        boolean watched = history.watched(video.id);
        int room = Math.round(width - x - px(PAD));
        // A long title gets a third line, a size down, before it is cut.
        StaticLayout name = words("o:" + video.id, video.title, title, room, 2, 16);
        if (name.getEllipsisCount(name.getLineCount() - 1) > 0) {
            name = words("l:" + video.id, video.title, rowTitle, room, 3, 14);
        }
        String who = TextUtils.ellipsize(meta(video), meta, room - (watched ? px(19) : 0), TextUtils.TruncateAt.END).toString();
        float tall = name.getHeight() + px(16);
        float up = middle - tall / 2;
        draw(canvas, name, x, up, fade(ink, alpha));
        meta.setColor(fade(ink, alpha));
        float line = up + name.getHeight() + px(10);
        canvas.drawText(who, x, middle(meta, line), meta);
        if (watched) mark(canvas, video, x + meta.measureText(who) + px(12), line, ink, alpha);
    }

    private void shut(Canvas canvas, Video video, boolean oneLine, float width, float height, int ink, float alpha) {
        // Opening rows grow away from where they waited, so their words hold still.
        float middle = Math.min(height, px(oneLine ? ABOVE : BELOW)) / 2;
        number.setColor(fade(ink, alpha));
        canvas.drawText(String.valueOf(video.difficulty), px(PAD), middle(number, middle), number);
        boolean marked = history.watched(video.id) || history.position(video.id) > 0;
        float x = px(PAD + 36);
        int room = Math.round(width - x - px(PAD) - (marked ? px(22) : 0));
        StaticLayout name = words((oneLine ? "1:" : "2:") + marked + video.id, video.title, rowTitle, room, oneLine ? 1 : 2, 14);
        draw(canvas, name, x, middle - name.getHeight() / 2f, fade(ink, alpha));
        if (marked) mark(canvas, video, width - px(PAD + 7), middle, ink, alpha);
    }

    /** A tick for watched, a ring filled as far as it was watched otherwise. */
    private void mark(Canvas canvas, Video video, float x, float y, int ink, float alpha) {
        fill.setColor(fade(ink, alpha));
        if (history.watched(video.id)) {
            canvas.drawCircle(x, y, px(7), fill);
            fill.setStyle(Paint.Style.STROKE);
            fill.setStrokeWidth(1.7f * density);
            fill.setColor(fade(Sky.color(video.difficulty), alpha));
            canvas.drawLine(x - px(3), y + .3f * density, x - .8f * density, y + 2.4f * density, fill);
            canvas.drawLine(x - .8f * density, y + 2.4f * density, x + 3.2f * density, y - 2.1f * density, fill);
        } else {
            fill.setStyle(Paint.Style.STROKE);
            fill.setStrokeWidth(1.5f * density);
            fill.setColor(fade(ink, alpha * .5f));
            canvas.drawCircle(x, y, px(6), fill);
            fill.setStrokeWidth(2 * density);
            fill.setColor(fade(ink, alpha));
            float done = video.durationSeconds > 0 ? history.position(video.id) / (float) video.durationSeconds : 0;
            canvas.drawArc(x - px(6), y - px(6), x + px(6), y + px(6), -90, 360 * Math.min(1, done), false, fill);
        }
        fill.setStyle(Paint.Style.FILL);
    }

    /** The row before the first or after the last: coming, or didn't. */
    private void edge(Canvas canvas, int row, float width, float height, int ink, float open) {
        boolean failed = failed(row);
        if (open > 0) {
            float turn = failed ? -1 : SystemClock.uptimeMillis() % 1000 / 1000f;
            scene.draw(canvas, difficulty(row), width, px(PICTURE), .5f, turn);
            if (!failed) {
                postInvalidateOnAnimation();
                return;
            }
            float middle = px(PICTURE) + px(BAND) / 2f;
            rowTitle.setColor(ink);
            canvas.drawText(edge(row), px(PAD), middle(rowTitle, middle), rowTitle);
            float wide = title.measureText("Try again") + px(24);
            box.set(width - px(PAD) - wide, middle - px(16), width - px(PAD), middle + px(16));
            fill.setColor(ink);
            canvas.drawRoundRect(box, px(16), px(16), fill);
            title.setColor(Sky.day(difficulty(row)) ? 0xFFFFFFFF : Sky.color(difficulty(row)));
            canvas.drawText("Try again", box.left + px(12), middle(title, middle), title);
            return;
        }
        float middle = height / 2;
        if (failed) {
            rowTitle.setColor(ink);
            canvas.drawText(edge(row), (width - rowTitle.measureText(edge(row))) / 2, middle(rowTitle, middle), rowTitle);
            return;
        }
        // Three dots: more, once it is wanted.
        fill.setColor(ink);
        for (int i = -1; i <= 1; i++) canvas.drawCircle(width / 2 + i * px(9), middle, px(2), fill);
    }

    private String edge(int row) {
        return row < 0 ? before : after;
    }

    private boolean failed(int row) {
        String says = edge(row);
        return says != null && !says.isEmpty();
    }

    // ---- Words --------------------------------------------------------------

    private StaticLayout words(String key, String text, TextPaint paint, int width, int lines, int line) {
        StaticLayout made = words.get(key);
        if (made != null && made.getWidth() == width) return made;
        Paint.FontMetricsInt metrics = paint.getFontMetricsInt();
        made = StaticLayout.Builder.obtain(text, 0, text.length(), paint, Math.max(1, width))
            .setIncludePad(false)
            .setLineSpacing(px(line) - (metrics.descent - metrics.ascent), 1)
            .setMaxLines(lines)
            .setEllipsize(TextUtils.TruncateAt.END)
            .setEllipsizedWidth(Math.max(1, width))
            .setBreakStrategy(Layout.BREAK_STRATEGY_SIMPLE)
            .build();
        words.put(key, made);
        return made;
    }

    private static void draw(Canvas canvas, StaticLayout layout, float x, float y, int color) {
        layout.getPaint().setColor(color);
        canvas.save();
        canvas.translate(Math.round(x), Math.round(y));
        layout.draw(canvas);
        canvas.restore();
    }

    /** The baseline that centres capitals and figures on `y`. */
    private static float middle(TextPaint paint, float y) {
        return Math.round(y + paint.getTextSize() * .35f);
    }

    private static int fade(int color, float alpha) {
        return color & 0xFFFFFF | Math.round((color >>> 24) * alpha) << 24;
    }

    private String time(Video video) {
        int left = history.position(video.id);
        String whole = Look.time(video.durationSeconds);
        return left > 0 ? Look.time(left) + " of " + whole : whole;
    }

    private static String meta(Video video) {
        String level = Look.level(video.level);
        String guides = TextUtils.join(", ", video.guides);
        if (level == null) return guides;
        return guides.isEmpty() ? level : level + " \u00b7 " + guides;
    }
}
