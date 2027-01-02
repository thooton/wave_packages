package com.books.xp3.book;

/**
 * Where the bubble with a word's gloss goes: under the word, or over it if
 * there is no room there, centred on it as far as the screen's sides allow,
 * with a tip that points at the word.
 */
public final class Callout {

    /** Whether the bubble is under the word, its tip at the top. */
    public final boolean below;
    public final float left;
    public final float top;
    public final float right;
    public final float bottom;
    /** Where the tip is across the screen. */
    public final float tip;

    private Callout(boolean below, float left, float top, float right, float bottom, float tip) {
        this.below = below;
        this.left = left;
        this.top = top;
        this.right = right;
        this.bottom = bottom;
        this.tip = tip;
    }

    /** The same bubble with its far edge, the one away from the word, moved to `edge`. */
    public Callout to(float edge) {
        return new Callout(below, left, below ? top : edge, right, below ? edge : bottom, tip);
    }

    /** The tallest bubble there is room for, over or under a word from `wordTop` to `wordBottom`. */
    public static float room(float wordTop, float wordBottom, float height, float gap, float margin) {
        return Math.max(wordTop, height - wordBottom) - gap - margin;
    }

    /**
     * Places a bubble of `w` by `h`. The word can be broken over lines:
     * `first` and `last` are its first and last pieces, each as left, top,
     * right, bottom.
     *
     * @param gap from the word to the bubble, which the tip fills
     * @param side kept clear at the screen's sides
     * @param margin kept clear at its top and bottom
     * @param inset the closest the tip's middle comes to the bubble's sides
     */
    public static Callout place(float[] first, float[] last, float w, float h, float width, float height, float gap,
                                float side, float margin, float inset) {
        float under = height - margin - gap - last[3];
        float over = first[1] - gap - margin;
        boolean below = h <= under || under >= over;
        float[] at = below ? last : first;
        float middle = (at[0] + at[2]) / 2;
        float left = Math.round(clamp(middle - w / 2, side, width - side - w));
        float top = Math.round(below ? at[3] + gap : at[1] - gap - h);
        return new Callout(below, left, top, left + w, top + h, clamp(middle, left + inset, left + w - inset));
    }

    private static float clamp(float value, float low, float high) {
        return Math.max(low, Math.min(high, value));
    }
}
