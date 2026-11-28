package com.recipes.xp3;

import java.text.NumberFormat;
import java.util.Locale;

/**
 * One search result: enough to show a row and to ask the source for the
 * whole recipe by `id`.
 */
public final class Hit {

    public final String id;
    public final String title;
    public final String source;
    public final String time;
    /** Out of 5, or 0 when not rated. */
    public final double rating;
    public final int ratings;
    /** The recipe's picture as its source names it, or "" for none; see {@link Recipe#image}. */
    public final String image;

    public Hit(String id, String title, String source, String time, double rating, int ratings) {
        this(id, title, source, time, rating, ratings, "");
    }

    public Hit(String id, String title, String source, String time, double rating, int ratings, String image) {
        if (id == null || id.trim().length() == 0) throw new IllegalArgumentException("A result needs an id");
        this.id = id.trim();
        this.title = Recipe.clip(Recipe.oneLine(title), Recipe.MAX_TITLE);
        if (this.title.length() == 0) throw new IllegalArgumentException("A result needs a title");
        String named = Recipe.oneLine(source);
        this.source = named.length() > 0 ? named : "Unknown";
        this.time = Recipe.clip(Recipe.oneLine(time), 40);
        this.rating = rating > 0 && rating <= 5 ? rating : 0;
        this.ratings = this.rating > 0 && ratings > 0 ? ratings : 0;
        this.image = Recipe.oneLine(image);
    }

    /**
     * The muted line under the title: "★ 4.7 (1,250) · 40 min · Sample",
     * leaving out what isn't known. The star, when there is one, is the
     * first character, so the screen can colour it.
     */
    public String meta() {
        StringBuilder out = new StringBuilder();
        String stars = stars(rating, ratings);
        if (stars.length() > 0) out.append(stars);
        if (time.length() > 0) {
            if (out.length() > 0) out.append(" \u00b7 ");
            out.append(time);
        }
        if (out.length() > 0) out.append(" \u00b7 ");
        out.append(source);
        return out.toString();
    }

    /** "★ 4.7 (1,250)", "★ 4.7" without a count, or "" when not rated. */
    public static String stars(double rating, int ratings) {
        if (!(rating > 0)) return "";
        String value = String.format(Locale.US, "%.1f", Math.round(rating * 10) / 10.0);
        String out = "\u2605 " + value;
        if (ratings > 0) out += " (" + NumberFormat.getIntegerInstance(Locale.US).format(ratings) + ")";
        return out;
    }
}
