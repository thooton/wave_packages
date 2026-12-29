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
    private final TextPaint length = Look.text(this, 11, true);
    private final RectF box = new RectF();
    private final Path shape = new Path();
    private final LruCache<String, CardText> words = new LruCache<>(80);
    private final Runnable settle = () -> settled();

    FeedView(Context context, History history, Listener listener) {
        super(context);
        this.history = history;
        this.listener = listener;
        pictures = new Pictures(context, px(224), px(126), this::invalidate);
        title.setColor(context.getColor(R.color.text));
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
    private int gap() { return px(8); }
    private int gutter() { return px(4); }
    private int width() { return Math.max(1, getWidth() - 2 * pad()); }
    private int picture() { return Math.round(width() * 9f / 16); }
    private int line() { return Math.max(px(16), title.getFontMetricsInt(null)); }
    private int badge() { return meta.getFontMetricsInt(null) + px(4); }
    private int card() { return picture() + 2 * line() + badge() + px(12); }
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
        roundedClip(canvas);
        if (focused) canvas.drawColor(color(R.color.selected));
        CardText text = words.get(video.id);
        if (text == null || text.title.getWidth() != width() - 2 * pad()) {
            text = new CardText(video);
            words.put(video.id, text);
        }
        drawPicture(canvas, video, text.duration);
        float labelY = picture() + px(5);
        canvas.save();
        canvas.translate(pad(), labelY);
        text.title.draw(canvas);
        canvas.restore();
        float y = labelY + 2 * line() + px(2);
        float right = pad() + meta.measureText(text.score) + px(10);
        box.set(pad(), y, right, y + badge());
        fill.setColor(color(R.color.tile));
        canvas.drawRoundRect(box, px(3), px(3), fill);
        meta.setColor(color(R.color.score_ink));
        canvas.drawText(text.score, pad() + px(5), Look.baseline(meta, box.centerY()), meta);
        String status = history.watched(video.id) ? "✓ Watched"
            : history.position(video.id) > 0 ? time(video) : "";
        if (!status.isEmpty()) {
            meta.setColor(color(R.color.text_muted));
            float x = right + px(6);
            canvas.drawText(TextUtils.ellipsize(status, meta, Math.max(0, width() - x - pad()),
                TextUtils.TruncateAt.END).toString(), x, Look.baseline(meta, box.centerY()), meta);
        }
        if (focused) outline(canvas, card());
    }

    private void drawPicture(Canvas canvas, Video video, String time) {
        int width = width();
        int height = picture();
        Bitmap bitmap = pictures.get(video);
        if (bitmap != null) {
            box.set(0, 0, width, height);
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
            int base = height - px(6);
            box.set(width - px(6) - w, base - badge(), width - px(6), base);
            fill.setColor(0xDD181A1D);
            canvas.drawRoundRect(box, px(3), px(3), fill);
            length.setColor(0xFFFFFFFF);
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
        roundedClip(canvas);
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

    private void roundedClip(Canvas canvas) {
        shape.rewind();
        shape.addRoundRect(box, px(6), px(6), Path.Direction.CW);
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
                Math.max(1, width() - 2 * pad()))
                .setIncludePad(false)
                .setLineSpacing(line() - FeedView.this.title.getFontMetricsInt(null), 1)
                .setMaxLines(2)
                .setEllipsize(TextUtils.TruncateAt.END)
                .build();
            score = Look.score(video.difficulty);
            duration = Look.time(video.durationSeconds);
        }
    }
}
