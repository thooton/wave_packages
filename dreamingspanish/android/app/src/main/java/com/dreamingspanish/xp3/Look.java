package com.dreamingspanish.xp3;

import android.content.Context;
import android.graphics.drawable.GradientDrawable;
import android.view.Gravity;
import android.widget.TextView;

import com.xp3.common.ui.Family;
import com.xp3.common.ui.Ui;

import java.util.Locale;

/** Text and the score chip, shared by the feed and the player. */
final class Look {

    static final float LEAD = 13.5f;
    static final float META = 11.5f;

    private Look() {}

    /** "9:44", or "1:02:05" for an hour or more. */
    static String time(int seconds) {
        if (seconds < 0) seconds = 0;
        int h = seconds / 3600;
        int m = seconds / 60 % 60;
        int s = seconds % 60;
        return h > 0 ? String.format(Locale.US, "%d:%02d:%02d", h, m, s)
            : String.format(Locale.US, "%d:%02d", m, s);
    }

    /** The video's difficulty, 0 to 100, as a rounded chip: the accent on its wash. */
    static TextView chip(Context context, int fill, int ink) {
        TextView chip = new TextView(context);
        chip.setTextSize(15);
        chip.setTypeface(Family.MEDIUM);
        chip.setTextColor(ink);
        chip.setGravity(Gravity.CENTER);
        chip.setIncludeFontPadding(false);
        chip.setSingleLine(true);
        GradientDrawable back = new GradientDrawable();
        back.setColor(fill);
        back.setCornerRadius(Ui.dp(context, 8));
        chip.setBackground(back);
        return chip;
    }

    /** "Superbeginner" for "superbeginner"; null stays null. */
    static String level(String level) {
        if (level == null || level.isEmpty()) return null;
        return Character.toUpperCase(level.charAt(0)) + level.substring(1).toLowerCase(Locale.US);
    }
}
