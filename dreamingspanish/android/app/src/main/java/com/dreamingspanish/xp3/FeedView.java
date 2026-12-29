package com.dreamingspanish.xp3;

import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.os.SystemClock;
import android.text.StaticLayout;
import android.text.TextPaint;
import android.text.TextUtils;
import android.util.LruCache;
import android.view.KeyEvent;
import android.view.View;
import android.view.accessibility.AccessibilityEvent;

import com.dreamingspanish.xp3.catalog.Video;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/** A virtual vertical list. Focus moves the viewport, never the contents or size of a card. */
final class FeedView extends View {
    interface Listener {
        void selected(int position);
        void settled(int position);
        void clicked(int position);
    }

    // An end row (index -1 or size()) is absent, loading, or showing a retry message.
    static final String NONE = null;
    static final String MORE = "";
    private static final int LOOK_AHEAD = 4;
    private static final int LOOK_BACK = 3;
    private static final int FOLLOW_MS = 45;
    private static final int THUMB_WIDTH = 80;
    private static final int THUMB_HEIGHT = 45;

    private final float density = getResources().getDisplayMetrics().density;
    private final History history;
    private final Pictures pictures;
    private final Listener listener;
    private List<Video> videos = Collections.emptyList();
    private String before = NONE;
    private String after = NONE;
    private int selected;
    private float scroll;
    private float target;
    private long drawnAt;
    private int requestedFirst = -1;
    private int requestedLast = -1;
    private boolean down = true;

    private final Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint image = new Paint(Paint.FILTER_BITMAP_FLAG);
    private final TextPaint title = Look.text(this, 14, true);
    private final TextPaint meta = Look.text(this, 11, false);
    private final TextPaint length = Look.text(this, 10, true);
    private final TextPaint score = Look.text(this, 23, false);
    // Retain the existing score slot so changing its type size doesn't resize cards.
    private final TextPaint scoreSlot = Look.text(this, 25, Look.BOLD);
    private final RectF box = new RectF();
    private final Path shape = new Path();
    private final LruCache<String, CardText> words = new LruCache<>(80);
    private final Runnable settle = () -> settled();

    FeedView(Context context, History history, Listener listener) {
        super(context);
        this.history = history;
        this.listener = listener;
        pictures = new Pictures(context, px(THUMB_WIDTH), px(THUMB_HEIGHT), this::invalidate);
        title.setColor(context.getColor(R.color.text));
        score.setColor(context.getColor(R.color.text));
        length.setColor(0xFFFFFFFF);
        setBackgroundColor(context.getColor(R.color.surface));
        setId(View.generateViewId());
        setFocusable(true);
        setClickable(true);
        setDefaultFocusHighlightEnabled(false);
        setOnClickListener(v -> listener.clicked(selected));
    }

    private void settled() {
        listener.settled(selected);
    }

    private int px(float dp) {
        return Math.round(dp * density);
    }

    private int pad() { return px(8); }
    private int gap() { return px(4); }
    private int inset() { return px(5); }
    private int gutter() { return px(4); }
    private int width() { return Math.max(1, getWidth() - 2 * pad()); }
    private int detailsLeft() { return inset() + px(THUMB_WIDTH) + px(8); }
    private int titleWidth() { return Math.max(1, width() - detailsLeft() - inset()); }
    private int line() { return Math.max(px(16), title.getFontMetricsInt(null)); }
    private int statusHeight() { return meta.getFontMetricsInt(null); }
    private int scoreHeight() { return scoreSlot.getFontMetricsInt(null); }
    private int card() {
        int media = px(THUMB_HEIGHT) + px(1) + statusHeight();
        int details = 2 * line() + scoreHeight();
        return 2 * inset() + Math.max(media, details);
    }
    private int stride() { return card() + gap(); }
    private int edgeHeight() { return Math.max(px(54), 2 * line() + px(8)); }

    private int first() { return before != NONE ? -1 : 0; }
    private int last() { return after != NONE ? videos.size() : videos.size() - 1; }
    private boolean isEdge(int row) { return row < 0 || row >= videos.size(); }
    private int top(int row) {
        return gutter() + (row < 0 ? -edgeHeight() - gap() : row * stride());
    }
    private int bottom(int row) { return top(row) + (isEdge(row) ? edgeHeight() : card()); }
    private int rowAt(float y) { return (int) Math.floor((y - gutter()) / stride()); }

    private Video video(int row) { return isEdge(row) ? null : videos.get(row); }
    Video selectedVideo() { return video(selected); }

    void show(List<Video> list, String before, String after) {
        videos = list;
        this.before = before;
        this.after = after;
        down = true;
        select(videos.isEmpty() ? first() : 0);
    }

    void ends(String before, String after) {
        this.before = before;
        this.after = after;
        selected = Math.max(first(), Math.min(last(), selected));
        constrain();
        describe(false);
        invalidate();
    }

    /** Preserve the viewport when easier results arrive above it. */
    void prepended(int count, String before, String after) {
        this.before = before;
        this.after = after;
        boolean wasEdge = selected < 0;
        selected += count;
        scroll += count * stride();
        target += count * stride();
        constrain();
        if (wasEdge) reveal();
        moved();
    }

    void appended() {
        reveal(); // A loading row may now be a video card.
        moved();
    }

    void select(int position) {
        selected = Math.max(first(), Math.min(last(), position));
        scroll = target = top(selected) - gutter();
        constrain();
        moved();
    }

    void shutdown() {
        removeCallbacks(settle);
        pictures.shutdown();
    }

    @Override
    protected void onSizeChanged(int w, int h, int oldw, int oldh) {
        if (w != oldw) scroll = target = top(selected) - gutter();
        constrain();
        reveal();
        requestPictures();
    }

    private float bound(float y) {
        float min = top(first()) - gutter();
        float max = Math.max(min, bottom(last()) + gutter() - getHeight());
        return Math.max(min, Math.min(y, max));
    }

    private void constrain() {
        target = bound(target);
        scroll = bound(scroll);
    }

    private void reveal() {
        if (top(selected) < target + gutter()) target = top(selected) - gutter();
        else if (bottom(selected) > target + getHeight() - gutter()) {
            target = Math.min(top(selected) - gutter(), bottom(selected) + gutter() - getHeight());
        }
        target = bound(target);
    }

    @Override
    public boolean onKeyDown(int key, KeyEvent event) {
        if (key == KeyEvent.KEYCODE_DPAD_DOWN || key == KeyEvent.KEYCODE_DPAD_UP) {
            down = key == KeyEvent.KEYCODE_DPAD_DOWN;
            int to = selected + (down ? 1 : -1);
            if (to >= first() && to <= last()) {
                selected = to;
                reveal();
                moved();
            }
            return true;
        }
        return super.onKeyDown(key, event);
    }

    private void moved() {
        requestedFirst = requestedLast = -1;
        requestPictures();
        describe(true);
        removeCallbacks(settle);
        postDelayed(settle, 140);
        listener.selected(selected);
        invalidate();
    }

    private void describe(boolean announce) {
        Video video = selectedVideo();
        String what = video != null
            ? Look.score(video.difficulty) + ". " + video.title + ". " + time(video) +
                (history.watched(video.id) ? ". Watched" : "")
            : edgeText(selected) + (failed(selected) ? ". Try again" : "");
        if (TextUtils.equals(what, getContentDescription())) return;
        setContentDescription(what);
        if (announce) sendAccessibilityEvent(AccessibilityEvent.TYPE_VIEW_SELECTED);
    }

    /** Actual and destination viewports first, then a small rolling buffer on both sides. */
    private void requestPictures() {
        if (videos.isEmpty() || getWidth() == 0 || getHeight() == 0) return;
        int from = Math.max(0, rowAt(Math.min(scroll, target)));
        int to = Math.min(videos.size() - 1, rowAt(Math.max(scroll, target) + getHeight() - 1));
        if (from == requestedFirst && to == requestedLast) return;
        requestedFirst = from;
        requestedLast = to;
        List<Video> want = new ArrayList<>();
        for (int i = from; i <= to; i++) want.add(video(i));
        for (int i = 1; i <= LOOK_AHEAD; i++) {
            Video ahead = video(down ? to + i : from - i);
            Video behind = i > LOOK_BACK ? null : video(down ? from - i : to + i);
            if (ahead != null) want.add(ahead);
            if (behind != null) want.add(behind);
        }
        pictures.want(want);
    }

    private void step() {
        long now = SystemClock.uptimeMillis();
        if (scroll != target) {
            if (!ValueAnimator.areAnimatorsEnabled()) scroll = target;
            else {
                scroll = Math.max(target - 2 * stride(), Math.min(target + 2 * stride(), scroll));
                float passed = Math.min(50, drawnAt == 0 ? 16 : now - drawnAt);
                scroll += (target - scroll) * (1 - (float) Math.exp(-passed / FOLLOW_MS));
                if (Math.abs(target - scroll) < .5f) scroll = target;
            }
        }
        drawnAt = scroll == target ? 0 : now;
        if (scroll != target) postInvalidateOnAnimation();
    }

    @Override
    protected void onDraw(Canvas canvas) {
        step();
        requestPictures();
        for (int row = Math.max(first(), rowAt(scroll)); row <= last(); row++) {
            int y = top(row) - Math.round(scroll);
            if (y >= getHeight()) break;
            if (bottom(row) <= Math.round(scroll)) continue;
            canvas.save();
            canvas.translate(pad(), y);
            if (isEdge(row)) drawEdge(canvas, row);
            else drawCard(canvas, video(row), row == selected);
            canvas.restore();
        }
    }

    private void drawCard(Canvas canvas, Video video, boolean focused) {
        box.set(0, 0, width(), card());
        roundedClip(canvas, px(6));
        canvas.drawColor(color(focused ? R.color.selected : R.color.card_surface));
        CardText text = words.get(video.id);
        if (text == null || text.title.getWidth() != titleWidth()) {
            text = new CardText(video);
            words.put(video.id, text);
        }
        canvas.save();
        canvas.translate(inset(), inset());
        drawPicture(canvas, video, text.duration);
        canvas.restore();

        canvas.save();
        canvas.translate(detailsLeft(), inset());
        text.title.draw(canvas);
        canvas.restore();
        float scoreY = inset() + 2 * line() + scoreHeight() / 2f;
        canvas.drawText(text.score, detailsLeft(), Look.baseline(score, scoreY), score);
        meta.setColor(color(R.color.text_muted));
        float labelX = detailsLeft() + score.measureText(text.score) + px(5);
        String label = TextUtils.ellipsize("Difficulty", meta, Math.max(0, width() - inset() - labelX),
            TextUtils.TruncateAt.END).toString();
        canvas.drawText(label, labelX, Look.baseline(meta, scoreY), meta);

        String status = history.watched(video.id) ? "✓ Watched"
            : history.position(video.id) > 0 ? time(video) : "";
        if (!status.isEmpty()) {
            float y = inset() + px(THUMB_HEIGHT) + px(1) + statusHeight() / 2f;
            canvas.drawText(TextUtils.ellipsize(status, meta, px(THUMB_WIDTH),
                TextUtils.TruncateAt.END).toString(), inset(), Look.baseline(meta, y), meta);
        }
        if (focused) outline(canvas, card());
    }

    private void drawPicture(Canvas canvas, Video video, String time) {
        int width = px(THUMB_WIDTH);
        int height = px(THUMB_HEIGHT);
        Bitmap bitmap = pictures.get(video);
        box.set(0, 0, width, height);
        roundedClip(canvas, px(3));
        if (bitmap != null) {
            canvas.drawBitmap(bitmap, null, box, image);
        } else {
            fill.setColor(color(R.color.tile));
            canvas.drawRect(0, 0, width, height, fill);
            float x = width / 2f;
            float y = height / 2f;
            shape.rewind();
            shape.moveTo(x - px(5), y - px(8));
            shape.lineTo(x + px(8), y);
            shape.lineTo(x - px(5), y + px(8));
            shape.close();
            fill.setColor(color(R.color.text_muted));
            canvas.drawPath(shape, fill);
        }
        if (video.durationSeconds > 0) {
            float w = length.measureText(time) + px(8);
            int base = height - px(3);
            int badge = length.getFontMetricsInt(null) + px(2);
            box.set(width - px(3) - w, base - badge, width - px(3), base);
            fill.setColor(0xDD181A1D);
            canvas.drawRoundRect(box, px(2), px(2), fill);
            canvas.drawText(time, box.left + px(4), Look.baseline(length, box.centerY()), length);
            int resume = history.position(video.id);
            if (resume > 0) {
                fill.setColor(0x99181A1D);
                canvas.drawRect(0, height - px(3), width, height, fill);
                fill.setColor(color(R.color.progress));
                canvas.drawRect(0, height - px(3), width * Math.min(1, resume / (float) video.durationSeconds), height, fill);
            }
        }
    }

    private void drawEdge(Canvas canvas, int row) {
        box.set(0, 0, width(), edgeHeight());
        roundedClip(canvas, px(6));
        canvas.drawColor(color(row == selected ? R.color.selected : R.color.tile));
        String label = edgeText(row);
        float middle = edgeHeight() / 2f;
        float y = middle - (failed(row) ? px(8) : 0);
        canvas.drawText(label, (width() - title.measureText(label)) / 2f, Look.baseline(title, y), title);
        if (failed(row)) {
            meta.setColor(color(R.color.accent));
            canvas.drawText("Try again", (width() - meta.measureText("Try again")) / 2f,
                Look.baseline(meta, middle + px(10)), meta);
        }
        if (row == selected) outline(canvas, edgeHeight());
    }

    private void roundedClip(Canvas canvas, int radius) {
        shape.rewind();
        shape.addRoundRect(box, radius, radius, Path.Direction.CW);
        canvas.clipPath(shape);
    }

    private void outline(Canvas canvas, int height) {
        float half = px(2) / 2f;
        box.set(half, half, width() - half, height - half);
        fill.setColor(color(R.color.accent));
        fill.setStyle(Paint.Style.STROKE);
        fill.setStrokeWidth(2 * half);
        canvas.drawRoundRect(box, px(6) - half, px(6) - half, fill);
        fill.setStyle(Paint.Style.FILL);
    }

    private boolean failed(int row) { return !TextUtils.isEmpty(row < 0 ? before : after); }
    private String edgeText(int row) {
        return failed(row) ? (row < 0 ? before : after) : row < 0 ? "Loading easier…" : "Loading more…";
    }

    private int color(int resource) { return getContext().getColor(resource); }

    private String time(Video video) {
        int at = history.position(video.id);
        String duration = Look.time(video.durationSeconds);
        return at > 0 ? Look.time(at) + " of " + duration : duration;
    }

    private final class CardText {
        final StaticLayout title;
        final String score;
        final String duration;

        CardText(Video video) {
            title = StaticLayout.Builder.obtain(video.title, 0, video.title.length(), FeedView.this.title,
                titleWidth())
                .setIncludePad(false)
                .setLineSpacing(line() - FeedView.this.title.getFontMetricsInt(null), 1)
                .setMaxLines(2)
                .setEllipsize(TextUtils.TruncateAt.END)
                .build();
            score = String.valueOf(video.difficulty);
            duration = Look.time(video.durationSeconds);
        }
    }
}
