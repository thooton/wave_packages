package com.dreamingspanish.xp3;

import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Shader;

import com.dreamingspanish.xp3.look.Sky;

/**
 * The sky at a difficulty, over two hills: the sun goes down until 50, then
 * a moon comes up and fills out among stars. It stands where a video's
 * picture will be, and behind the difficulty card and the states.
 */
final class Scene {

    private static final int STARS = 26;

    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint sky = new Paint();
    private final Path back = new Path();
    private final Path front = new Path();
    private final Path moon = new Path();
    /** Star places as fractions, the same sky every time. */
    private final float[] stars = new float[STARS * 2];
    private float hillWidth = -1;
    private float hillHeight = -1;
    private float skyAt = -1;
    private float skyHeight = -1;

    Scene() {
        int seed = 11;
        for (int i = 0; i < stars.length; i++) {
            seed = (seed * 73 + 41) % 997;
            stars[i] = seed / 997f;
        }
    }

    /** Draws from 0,0 with the sun or moon at `at` of the width. `turn` (0 to 1) puts a waiting arc round it; -1 for none. */
    void draw(Canvas canvas, float difficulty, float width, float height, float at, float turn) {
        float d = Math.max(0, Math.min(100, difficulty));
        boolean day = Sky.day(d);
        int color = Sky.color(d);
        float horizon = height * .78f;
        if (skyAt != d || skyHeight != height) {
            int low = day ? Sky.mix(color, 0xFFFFF3CF, .55f)
                : Sky.mix(color, 0xFFFF9A7A, d < 62 ? .42f : .42f * (1 - (d - 62) / 60));
            sky.setShader(new LinearGradient(0, 0, 0, height * .8f, color, low, Shader.TileMode.CLAMP));
            skyAt = d;
            skyHeight = height;
        }
        canvas.drawRect(0, 0, width, height, sky);
        if (d > 46) stars(canvas, d, width, horizon);

        float x = width * at;
        float y;
        float r;
        paint.setStyle(Paint.Style.FILL);
        if (d < 50) {
            y = height * .28f + (horizon + 4 - height * .28f) * (d / 50);
            r = Math.min(height * .2f, 30);
            paint.setColor(Sky.mix(0xFFFFF7DA, 0xFFFFB347, d / 50));
            canvas.drawCircle(x, y, r, paint);
        } else {
            float f = (d - 50) / 50;
            r = Math.min(height * .17f, 26);
            y = horizon - 4 - (horizon - 4 - height * .3f) * Math.min(1, f * 1.5f);
            canvas.save();
            canvas.translate(x, y);
            canvas.rotate(-24);
            paint.setColor(Sky.mix(color, 0xFFFFFFFF, .14f));
            canvas.drawCircle(0, 0, r, paint);
            paint.setColor(0xFFFFF1C4);
            lit(.12f + .88f * f, r);
            canvas.drawPath(moon, paint);
            canvas.restore();
        }
        if (turn >= 0) {
            paint.setStyle(Paint.Style.STROKE);
            paint.setStrokeWidth(3);
            paint.setStrokeCap(Paint.Cap.ROUND);
            paint.setColor(0xFFFFFFFF);
            canvas.drawArc(x - r - 9, y - r - 9, x + r + 9, y + r + 9, turn * 360 - 100, 94, false, paint);
            paint.setStyle(Paint.Style.FILL);
        }

        if (hillWidth != width || hillHeight != height) {
            hill(back, width, height, horizon, 1, .7f);
            hill(front, width, height, height * .88f, 4, .55f);
            hillWidth = width;
            hillHeight = height;
        }
        paint.setColor(day ? Sky.mix(color, 0xFF7A2338, .38f) : Sky.mix(color, 0xFF080A24, .45f));
        canvas.drawPath(back, paint);
        paint.setColor(day ? Sky.mix(color, 0xFF4A1029, .62f) : Sky.mix(color, 0xFF05061A, .68f));
        canvas.drawPath(front, paint);
    }

    private void stars(Canvas canvas, float d, float width, float horizon) {
        float up = Math.min(1, (d - 46) / 22);
        paint.setStyle(Paint.Style.FILL);
        for (int i = 0; i < STARS; i++) {
            paint.setColor(0xFFFFFF | Math.round(255 * Math.min(1, up * (.4f + i % 6 / 10f))) << 24);
            float x = (int) (stars[i * 2] * width);
            float y = (int) (stars[i * 2 + 1] * horizon * .8f);
            int size = i % 4 == 0 ? 2 : 1;
            canvas.drawRect(x, y, x + size, y + size, paint);
        }
    }

    /** The lit part of a moon, `f` of it, from the right. */
    private void lit(float f, float r) {
        moon.rewind();
        moon.addArc(-r, -r, r, r, -90, 180);
        float k = Math.abs(1 - 2 * f) * r;
        // The far edge of the light: through the right half until half full, then the left.
        moon.arcTo(-k, -r, k, r, 90, f < .5f ? -180 : 180, false);
        moon.close();
    }

    private static void hill(Path path, float width, float height, float y, float a, float k) {
        float scale = Math.min(height, 150);
        path.rewind();
        path.moveTo(0, height);
        for (int i = 0; i <= 40; i++) {
            double t = i * .3 * k;
            path.lineTo(i * width / 40, (float) (y + Math.sin(t + a) * scale * .05 + Math.sin(t * 2.3 + a) * scale * .022));
        }
        path.lineTo(width, height);
        path.close();
    }
}
