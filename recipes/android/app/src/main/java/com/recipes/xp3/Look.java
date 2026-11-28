package com.recipes.xp3;

import android.content.Context;
import android.graphics.Typeface;

/**
 * The type: a light serif for recipe titles and the page's prose, a
 * grotesque for everything read at a glance, and a slab in spaced
 * capitals for section labels ("INGREDIENTS", "STEP 2"). All three are
 * under the SIL Open Font License (OFL.txt).
 *
 * Sizes are in sp, drawn for the XP3's 240x320 mdpi panel, where a sp is
 * a pixel: the step the user picked over the family's sizes, so a recipe
 * reads at arm's length on the counter.
 */
final class Look {

    /** Recipe titles on the page. */
    static final float TITLE = 25f;
    /** Empty and failed states. */
    static final float STATE = 22f;
    /** The search box, a result's title, ingredients and steps, the page's description. */
    static final float BODY = 15f;
    static final float LINE = 14.5f;
    static final float FACTS = 13.5f;
    /** Grey lines under a title; credits. */
    static final float META = 12.5f;
    /** Section labels in the slab. */
    static final float LABEL = 12f;
    static final float STEP_LABEL = 11f;

    private static Look instance;

    final Typeface serifLight;
    final Typeface serif;
    final Typeface sans;
    final Typeface sansMedium;
    final Typeface sansBold;
    final Typeface slab;

    private Look(Context context) {
        serifLight = context.getResources().getFont(R.font.serif_light);
        serif = context.getResources().getFont(R.font.serif_regular);
        sans = context.getResources().getFont(R.font.sans_regular);
        sansMedium = context.getResources().getFont(R.font.sans_medium);
        sansBold = context.getResources().getFont(R.font.sans_bold);
        slab = context.getResources().getFont(R.font.slab_bold);
    }

    static synchronized Look get(Context context) {
        if (instance == null) instance = new Look(context.getApplicationContext());
        return instance;
    }
}
