package com.dreamingspanish.xp3;

import android.graphics.Paint;
import android.graphics.Typeface;
import android.text.TextPaint;
import android.util.TypedValue;
import android.view.View;

import java.util.Locale;

/** Android system Roboto and labels shared by the feed and player. */
final class Look {
    private static final Typeface REGULAR = Typeface.create("sans-serif", Typeface.NORMAL);
    static final Typeface BOLD = Typeface.create("sans-serif", Typeface.BOLD);
    static final Typeface MEDIUM = Typeface.create("sans-serif-medium", Typeface.NORMAL);

    private Look() {}

    static TextPaint text(View view, float sp, boolean medium) {
        return text(view, sp, medium ? MEDIUM : REGULAR);
    }

    static TextPaint text(View view, float sp, Typeface typeface) {
        TextPaint paint = new TextPaint(Paint.ANTI_ALIAS_FLAG);
        paint.setTypeface(typeface);
        paint.setTextSize(TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_SP, sp,
            view.getResources().getDisplayMetrics()));
        return paint;
    }

    static float baseline(Paint paint, float center) {
        return Math.round(center - (paint.ascent() + paint.descent()) / 2);
    }

    static String score(int difficulty) { return "Difficulty " + difficulty; }

    /** "9:44", or "1:02:05" for an hour or more. */
    static String time(int seconds) {
        if (seconds < 0) seconds = 0;
        int h = seconds / 3600;
        int m = seconds / 60 % 60;
        int s = seconds % 60;
        return h > 0 ? String.format(Locale.US, "%d:%02d:%02d", h, m, s)
            : String.format(Locale.US, "%d:%02d", m, s);
    }
}
