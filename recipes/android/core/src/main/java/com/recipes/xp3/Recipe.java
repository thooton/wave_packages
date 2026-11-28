package com.recipes.xp3;

import java.text.Normalizer;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Locale;

/**
 * One recipe as a source gives it, to read and cook from: a title, where it
 * comes from and who wrote it, how many it serves (0 when the source doesn't
 * say as a number) or what it makes, how long it takes, its rating, and its
 * ingredients and steps one line each.
 *
 * Immutable. Built from data off the web, so it repairs rather than refuses:
 * text is made one line, blank lines go, overlong text is cut, and numbers
 * out of range read as not given. Only a recipe with no id or no title is
 * refused, since there is nothing to show for it.
 */
public final class Recipe {

    public static final int MAX_TITLE = 160;
    public static final int MAX_LINE = 2000;
    public static final int MAX_LINES = 200;
    public static final int MAX_TEXT = 4000;
    public static final int MAX_SERVES = 99;

    /** The id the app asks the source for: the source's key, a colon, and the source's own id. */
    public final String id;
    public final String title;
    /** The site's name as shown ("Sample"); never empty. */
    public final String source;
    public final String author;
    /** The page the recipe came from, or "" for one with no page (the samples). */
    public final String url;
    public final String description;
    public final int serves;
    /** What the recipe makes when that isn't servings ("24 cookies", "1 loaf"), else "". */
    public final String yield;
    /** How long it takes, written out ("1 hr 10 min"), or "". */
    public final String time;
    /** Out of 5, or 0 when not rated. */
    public final double rating;
    /** How many ratings `rating` is the average of; 0 when not known. */
    public final int ratings;
    /**
     * The recipe's picture as its source names it ("sample:curry"), or ""
     * for none: the app asks the source for it with {@link Source#image}.
     */
    public final String image;
    public final List<String> ingredients;
    public final List<String> steps;

    private Recipe(Builder b) {
        if (b.id == null || b.id.trim().length() == 0) throw new IllegalArgumentException("A recipe needs an id");
        id = b.id.trim();
        title = clip(oneLine(b.title), MAX_TITLE);
        if (title.length() == 0) throw new IllegalArgumentException("A recipe needs a title");
        String named = clip(oneLine(b.source), 60);
        source = named.length() > 0 ? named : "Unknown";
        author = clip(oneLine(b.author), 120);
        url = oneLine(b.url);
        description = clip(paragraphs(b.description), MAX_TEXT);
        serves = b.serves > 0 && b.serves <= MAX_SERVES ? b.serves : 0;
        yield = clip(oneLine(b.yield), 60);
        time = clip(oneLine(b.time), 40);
        rating = b.rating > 0 && b.rating <= 5 ? b.rating : 0;
        ratings = rating > 0 && b.ratings > 0 ? b.ratings : 0;
        image = oneLine(b.image);
        ingredients = lines(b.ingredients);
        steps = lines(b.steps);
    }

    /** Collects a recipe's parts, in any order, then {@link #build}s it. */
    public static final class Builder {
        public String id;
        public String title;
        public String source;
        public String author;
        public String url;
        public String description;
        public int serves;
        public String yield;
        public String time;
        public double rating;
        public int ratings;
        public String image;
        public final List<String> ingredients = new ArrayList<String>();
        public final List<String> steps = new ArrayList<String>();

        public Builder(String id, String title, String source) {
            this.id = id;
            this.title = title;
            this.source = source;
        }

        public Recipe build() {
            return new Recipe(this);
        }
    }

    /** What the search list shows for this recipe. */
    public Hit hit() {
        return new Hit(id, title, source, time, rating, ratings, image);
    }

    /** Whether every word of the query is in the title, the description or an ingredient, ignoring case and accents. */
    public boolean matches(String query) {
        String folded = fold(query).trim();
        if (folded.length() == 0) return false;
        StringBuilder haystack = new StringBuilder(fold(title)).append('\n').append(fold(description));
        for (String line : ingredients) haystack.append('\n').append(fold(line));
        String text = haystack.toString();
        for (String word : folded.split("\\s+")) {
            if (!text.contains(word)) return false;
        }
        return true;
    }

    // ---- Text ---------------------------------------------------------------

    /** Everything as one line: surrounding space trimmed, runs of whitespace made one space. */
    public static String oneLine(String text) {
        return text == null ? "" : text.replaceAll("[\\s\u00a0]+", " ").trim();
    }

    /** Text kept in paragraphs: each line made one line, blank lines between paragraphs kept single. */
    static String paragraphs(String text) {
        if (text == null) return "";
        StringBuilder out = new StringBuilder();
        for (String raw : text.split("\r\n|\r|\n")) {
            String line = oneLine(raw);
            if (line.length() == 0) continue;
            if (out.length() > 0) out.append('\n');
            out.append(line);
        }
        return out.toString();
    }

    /** At most `max` characters, the cut marked with an ellipsis. */
    static String clip(String text, int max) {
        if (text.length() <= max) return text;
        int end = max - 1;
        if (Character.isHighSurrogate(text.charAt(end - 1))) end--;
        return text.substring(0, end).trim() + "\u2026";
    }

    private static List<String> lines(List<String> raw) {
        List<String> out = new ArrayList<String>();
        for (String line : raw) {
            String clean = clip(oneLine(line), MAX_LINE);
            if (clean.length() == 0) continue;
            out.add(clean);
            if (out.size() == MAX_LINES) break;
        }
        return Collections.unmodifiableList(out);
    }

    /** Lower case without accents, for comparing. */
    public static String fold(String text) {
        if (text == null) return "";
        String plain = Normalizer.normalize(text, Normalizer.Form.NFD).replaceAll("\\p{M}+", "");
        return plain.toLowerCase(Locale.ROOT);
    }
}
