package com.books.xp3.book;

/** A word of a section's text, for the word cursor: where it is, and its gloss. */
public final class Word {

    public final int start;
    public final int end;
    /** What it means, or null if the book doesn't say. */
    public final String gloss;

    public Word(int start, int end, String gloss) {
        this.start = start;
        this.end = end;
        this.gloss = gloss;
    }

    Word shift(int by) {
        return new Word(start - by, end - by, gloss);
    }

    @Override
    public String toString() {
        return "Word(" + start + ".." + end + ", " + gloss + ")";
    }
}
