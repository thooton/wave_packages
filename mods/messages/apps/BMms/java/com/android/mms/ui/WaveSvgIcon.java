package com.android.mms.ui;

import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PixelFormat;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;

/**
 * FEAT(rcs): a filled 24x24 Material icon drawn from its SVG path data, for the RCS setup screens
 * (the overlay can't add vector resources). Supports the path commands those icons use:
 * M L H V C S Z, absolute and relative.
 */
final class WaveSvgIcon extends Drawable {
    /** Material "warning" (outlined). */
    static final String WARNING = "M12 5.99L19.53 19H4.47L12 5.99M12 2L1 21h22L12 2zm1 14h-2v2h2v-2zm0-6h-2v4h2v-4z";
    /** Material "chat_bubble_outline". */
    static final String CHAT = "M20 2H4c-1.1 0-1.99.9-1.99 2L2 22l4-4h14c1.1 0 2-.9 2-2V4c0-1.1-.9-2-2-2zm0 14H6l-2 2V4h16v12z";
    /** Apple silhouette for iMessage setup. */
    static final String APPLE = "M15.65 4.66c.86-1 1.41-2.37 1.25-3.66-1.22.05-2.65.84-3.52 1.83"
            + "-.79.88-1.48 2.26-1.3 3.57 1.34.1 2.71-.69 3.57-1.74zM19.72 12.48"
            + "c-.03-2.72 2.23-4.04 2.34-4.1-1.28-1.87-3.27-2.13-3.98-2.16-1.69-.18-3.32.99-4.18.99"
            + "-.87 0-2.2-.97-3.62-.94-1.85.03-3.58 1.08-4.53 2.74-1.93 3.35-.49 8.29 1.4 11.01"
            + ".93 1.34 2.03 2.84 3.47 2.79 1.4-.05 1.94-.91 3.62-.91 1.69 0 2.17.91 3.65.88"
            + "1.5-.02 2.45-1.36 3.37-2.7 1.07-1.55 1.51-3.04 1.53-3.12-.03-.01-2.94-1.13-2.97-4.48z";
    /** Material "check". */
    static final String CHECK = "M9 16.17L4.83 12l-1.42 1.41L9 19 21 7l-1.41-1.41z";
    /** Material "sync". */
    static final String SYNC = "M12 4V1L8 5l4 4V6c3.31 0 6 2.69 6 6 0 1.01-.25 1.97-.7 2.8l1.46 1.46C19.54 15.03 20 "
            + "13.57 20 12c0-4.42-3.58-8-8-8zm0 14c-3.31 0-6-2.69-6-6 0-1.01.25-1.97.7-2.8L5.24 7.74C4.46 8.97 4 "
            + "10.43 4 12c0 4.42 3.58 8 8 8v3l4-4-4-4v3z";
    /** Material "check_circle" (outlined). */
    static final String CHECK_CIRCLE = "M12 2C6.48 2 2 6.48 2 12s4.48 10 10 10 10-4.48 10-10S17.52 2 12 2zm0 18c-4.41 "
            + "0-8-3.59-8-8s3.59-8 8-8 8 3.59 8 8-3.59 8-8 8zm4.59-12.42L10 14.17l-2.59-2.58L6 13l4 4 8-8z";
    /** Material "close". */
    static final String CLOSE = "M19 6.41L17.59 5 12 10.59 6.41 5 5 6.41 10.59 12 5 17.59 6.41 19 12 13.41 17.59 19 "
            + "19 17.59 13.41 12z";

    private final Path source;
    private final Path scaled = new Path();
    private final Matrix matrix = new Matrix();
    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final int sizePx;

    WaveSvgIcon(String pathData, int color, int sizePx) {
        this.source = parse(pathData);
        this.sizePx = sizePx;
        paint.setStyle(Paint.Style.FILL);
        paint.setColor(color);
    }

    @Override
    protected void onBoundsChange(Rect b) {
        matrix.setScale(b.width() / 24f, b.height() / 24f);
        matrix.postTranslate(b.left, b.top);
        source.transform(matrix, scaled);
    }

    @Override
    public void draw(Canvas canvas) {
        canvas.drawPath(scaled, paint);
    }

    @Override
    public int getIntrinsicWidth() {
        return sizePx;
    }

    @Override
    public int getIntrinsicHeight() {
        return sizePx;
    }

    @Override
    public void setAlpha(int alpha) {
        paint.setAlpha(alpha);
        invalidateSelf();
    }

    @Override
    public void setColorFilter(ColorFilter cf) {
        paint.setColorFilter(cf);
        invalidateSelf();
    }

    @Override
    public int getOpacity() {
        return PixelFormat.TRANSLUCENT;
    }

    // -----------------------------------------------------------------------------------------
    // Path data parser

    static Path parse(String d) {
        Path p = new Path();
        int[] pos = {0};
        char cmd = 0;
        float x = 0, y = 0, startX = 0, startY = 0, ctrlX = 0, ctrlY = 0;
        while (true) {
            skipSeparators(d, pos);
            if (pos[0] >= d.length()) break;
            char ch = d.charAt(pos[0]);
            if (Character.isLetter(ch)) {
                cmd = ch;
                pos[0]++;
                if (cmd == 'Z' || cmd == 'z') {
                    p.close();
                    x = startX;
                    y = startY;
                    ctrlX = x;
                    ctrlY = y;
                    continue;
                }
            } else if (cmd == 0) {
                throw new IllegalArgumentException("path data must start with a command: " + d);
            }
            boolean rel = Character.isLowerCase(cmd);
            float ox = rel ? x : 0, oy = rel ? y : 0;
            switch (Character.toUpperCase(cmd)) {
                case 'M': {
                    x = ox + num(d, pos);
                    y = oy + num(d, pos);
                    p.moveTo(x, y);
                    startX = x;
                    startY = y;
                    cmd = rel ? 'l' : 'L'; // further pairs are line-tos
                    ctrlX = x;
                    ctrlY = y;
                    break;
                }
                case 'L':
                    x = ox + num(d, pos);
                    y = oy + num(d, pos);
                    p.lineTo(x, y);
                    ctrlX = x;
                    ctrlY = y;
                    break;
                case 'H':
                    x = ox + num(d, pos);
                    p.lineTo(x, y);
                    ctrlX = x;
                    ctrlY = y;
                    break;
                case 'V':
                    y = oy + num(d, pos);
                    p.lineTo(x, y);
                    ctrlX = x;
                    ctrlY = y;
                    break;
                case 'C': {
                    float x1 = ox + num(d, pos), y1 = oy + num(d, pos);
                    float x2 = ox + num(d, pos), y2 = oy + num(d, pos);
                    x = ox + num(d, pos);
                    y = oy + num(d, pos);
                    p.cubicTo(x1, y1, x2, y2, x, y);
                    ctrlX = x2;
                    ctrlY = y2;
                    break;
                }
                case 'S': {
                    float x1 = 2 * x - ctrlX, y1 = 2 * y - ctrlY;
                    float x2 = ox + num(d, pos), y2 = oy + num(d, pos);
                    x = ox + num(d, pos);
                    y = oy + num(d, pos);
                    p.cubicTo(x1, y1, x2, y2, x, y);
                    ctrlX = x2;
                    ctrlY = y2;
                    break;
                }
                default:
                    throw new IllegalArgumentException("unsupported path command " + cmd + " in " + d);
            }
        }
        return p;
    }

    private static void skipSeparators(String d, int[] pos) {
        while (pos[0] < d.length()) {
            char ch = d.charAt(pos[0]);
            if (ch != ' ' && ch != ',' && ch != '\n' && ch != '\t') break;
            pos[0]++;
        }
    }

    /** Reads one number: "-.25", "1.01" and "1.99.9" (two numbers) as SVG allows. */
    private static float num(String d, int[] pos) {
        skipSeparators(d, pos);
        int start = pos[0];
        int i = start;
        if (i < d.length() && (d.charAt(i) == '-' || d.charAt(i) == '+')) i++;
        boolean dot = false;
        while (i < d.length()) {
            char ch = d.charAt(i);
            if (ch >= '0' && ch <= '9') {
                i++;
            } else if (ch == '.' && !dot) {
                dot = true;
                i++;
            } else {
                break;
            }
        }
        if (i == start) throw new IllegalArgumentException("expected a number at " + start + " in " + d);
        pos[0] = i;
        return Float.parseFloat(d.substring(start, i));
    }
}
