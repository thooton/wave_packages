package com.dreamingspanish.xp3;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.text.Layout;
import android.text.StaticLayout;
import android.text.TextPaint;
import android.text.TextUtils;
import android.view.View;

import com.dreamingspanish.xp3.catalog.Video;
import com.dreamingspanish.xp3.look.Sky;

/**
 * Over and under a playing video, in its sky's colour: the number and the
 * title; how far in, and how long. They leave a 16:9 picture whole between
 * them.
 */
final class PlayerBars extends View {

    private static final int TOP = 78;
    private static final int FOOT = 56;

    private final Video video;
    private final Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final TextPaint number = new TextPaint(Paint.ANTI_ALIAS_FLAG);
    private final TextPaint title = new TextPaint(Paint.ANTI_ALIAS_FLAG);
    private final TextPaint clock = new TextPaint(Paint.ANTI_ALIAS_FLAG);
    private final RectF box = new RectF();
    private StaticLayout words;
    private int at;
    private int duration;
    private boolean paused;

    PlayerBars(Context context, Video video) {
        super(context);
        this.video = video;
        int ink = Sky.ink(video.difficulty);
        number.setTypeface(Type.extrabold(context));
        number.setTextSize(dp(50));
        number.setLetterSpacing(-.05f);
        number.setColor(ink);
        title.setTypeface(Type.semibold(context));
        title.setTextSize(dp(14));
        title.setColor(ink);
        clock.setTypeface(Type.semibold(context));
        clock.setTextSize(dp(13));
        clock.setColor(ink);
    }

    /** In milliseconds. Only a change the eye could see draws again. */
    void time(int at, int duration, boolean paused) {
        if (at / 500 == this.at / 500 && duration == this.duration && paused == this.paused) return;
        this.at = at;
        this.duration = duration;
        this.paused = paused;
        setContentDescription(video.title + ". " + clock() + " of " + Look.time(duration / 1000));
        invalidate();
    }

    private String clock() {
        return Look.time(at / 1000) + (paused ? " \u00b7 Paused" : "");
    }

    private float dp(float value) {
        return value * getResources().getDisplayMetrics().density;
    }

    @Override
    protected void onDraw(Canvas canvas) {
        float width = getWidth();
        float height = getHeight();
        int back = Sky.color(video.difficulty);
        int ink = Sky.ink(video.difficulty);

        fill.setColor(back);
        canvas.drawRect(0, 0, width, dp(TOP), fill);
        String score = String.valueOf(video.difficulty);
        float middle = dp(TOP) / 2;
        canvas.drawText(score, dp(9), middle + number.getTextSize() * .35f, number);
        float x = dp(9) + number.measureText(score) + dp(10);
        int room = Math.max(1, Math.round(width - x - dp(10)));
        if (words == null || words.getWidth() != room) {
            Paint.FontMetricsInt metrics = title.getFontMetricsInt();
            words = StaticLayout.Builder.obtain(video.title, 0, video.title.length(), title, room)
                .setIncludePad(false)
                .setLineSpacing(dp(16) - (metrics.descent - metrics.ascent), 1)
                .setMaxLines(3)
                .setEllipsize(TextUtils.TruncateAt.END)
                .setBreakStrategy(Layout.BREAK_STRATEGY_SIMPLE)
                .build();
        }
        canvas.save();
        canvas.translate(x, Math.round(middle - words.getHeight() / 2f));
        words.draw(canvas);
        canvas.restore();

        float foot = height - dp(FOOT);
        fill.setColor(back);
        canvas.drawRect(0, foot, width, height, fill);
        box.set(dp(12), foot + dp(13), width - dp(12), foot + dp(21));
        fill.setColor(ink & 0xFFFFFF | 0x40000000);
        canvas.drawRoundRect(box, dp(4), dp(4), fill);
        if (duration > 0 && at > 0) {
            box.right = box.left + Math.max(dp(8), box.width() * Math.min(1, at / (float) duration));
            fill.setColor(ink);
            canvas.drawRoundRect(box, dp(4), dp(4), fill);
        }
        float line = foot + dp(41);
        canvas.drawText(clock(), dp(12), line, clock);
        String whole = Look.time(duration / 1000);
        canvas.drawText(whole, width - dp(12) - clock.measureText(whole), line, clock);
    }
}
