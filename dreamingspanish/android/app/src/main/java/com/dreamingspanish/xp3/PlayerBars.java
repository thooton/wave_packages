package com.dreamingspanish.xp3;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.text.StaticLayout;
import android.text.TextPaint;
import android.text.TextUtils;
import android.view.View;

import com.dreamingspanish.xp3.catalog.Video;

/** Title, difficulty, progress and time on the player's neutral chrome. */
final class PlayerBars extends View {
    private Video video;
    private final Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final TextPaint title = Look.text(this, 14, true);
    private final TextPaint clock = Look.text(this, 12, false);
    private final int panel;
    private final int progress;
    private StaticLayout words;
    private int at;
    private int duration;
    private boolean paused;

    PlayerBars(Context context) {
        super(context);
        panel = context.getColor(R.color.player_panel);
        progress = context.getColor(R.color.progress);
        title.setColor(context.getColor(R.color.on_dark));
        clock.setColor(context.getColor(R.color.on_dark_muted));
    }

    void video(Video video) {
        if (video == this.video) return;
        this.video = video;
        words = null;
        this.duration = -1;
        invalidate();
    }

    void time(int at, int duration, boolean paused) {
        if (at / 500 == this.at / 500 && duration == this.duration && paused == this.paused) return;
        this.at = at;
        this.duration = duration;
        this.paused = paused;
        setContentDescription(video.title + ". " + Look.score(video.difficulty) + ". " + clock() + " of " + Look.time(duration / 1000));
        invalidate();
    }

    private String clock() { return Look.time(at / 1000) + (paused ? " · Paused" : ""); }
    private float dp(float value) { return value * getResources().getDisplayMetrics().density; }

    @Override
    protected void onDraw(Canvas canvas) {
        float width = getWidth();
        float height = getHeight();
        float x = dp(10);
        int room = Math.max(1, Math.round(width - 2 * x));
        if (words == null || words.getWidth() != room) {
            words = StaticLayout.Builder.obtain(video.title, 0, video.title.length(), title, room)
                .setIncludePad(false).setMaxLines(2).setEllipsize(TextUtils.TruncateAt.END)
                .build();
        }
        float scoreY = dp(10) + words.getHeight() + dp(10);
        float top = scoreY + dp(16);
        float foot = height - dp(44);
        fill.setColor(panel);
        canvas.drawRect(0, 0, width, top, fill);
        canvas.drawRect(0, foot, width, height, fill);
        canvas.save();
        canvas.translate(x, dp(10));
        words.draw(canvas);
        canvas.restore();
        canvas.drawText(Look.score(video.difficulty), x, Look.baseline(clock, scoreY), clock);
        fill.setColor(0xFF454A51);
        canvas.drawRect(x, foot + dp(8), width - x, foot + dp(11), fill);
        if (duration > 0 && at > 0) {
            fill.setColor(progress);
            canvas.drawRect(x, foot + dp(8), x + room * Math.min(1, at / (float) duration), foot + dp(11), fill);
        }
        float line = Look.baseline(clock, foot + dp(26));
        canvas.drawText(clock(), x, line, clock);
        String whole = Look.time(duration / 1000);
        canvas.drawText(whole, width - x - clock.measureText(whole), line, clock);
    }
}
