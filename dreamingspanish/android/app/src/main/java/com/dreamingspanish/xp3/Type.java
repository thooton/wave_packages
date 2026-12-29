package com.dreamingspanish.xp3;

import android.content.Context;
import android.graphics.Typeface;

/** Bricolage Grotesque, in the three weights the app is set in. */
final class Type {

    private static Typeface regular;
    private static Typeface semibold;
    private static Typeface extrabold;

    private Type() {}

    static Typeface regular(Context context) {
        if (regular == null) regular = context.getResources().getFont(R.font.bricolage_regular);
        return regular;
    }

    static Typeface semibold(Context context) {
        if (semibold == null) semibold = context.getResources().getFont(R.font.bricolage_semibold);
        return semibold;
    }

    static Typeface extrabold(Context context) {
        if (extrabold == null) extrabold = context.getResources().getFont(R.font.bricolage_extrabold);
        return extrabold;
    }
}
