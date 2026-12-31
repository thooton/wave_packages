package com.books.xp3.book;

import java.util.ArrayList;
import java.util.List;

/**
 * A piece of a chapter small enough to lay out at once.
 *
 * Laying text out is the slow part of paging on the phone, and a long chapter
 * (or a plain text file with no headings at all) can run to hundreds of
 * thousands of characters. So chapters are cut, between paragraphs and where
 * the text pauses if it can, into sections of a few dozen pages each.
 */
public final class Section {

    /** The paragraphs' text, joined by '\n'. */
    public final String text;
    public final List<Paragraph> paragraphs;
    public final List<Run> runs;
    /** The words the book gives a meaning for, in order; most books have none. */
    final List<Word> glosses;
    /** Which chapter (spine document) this is part of. */
    public final int chapter;
    /** Where it starts in the book, counted in characters of section text. */
    public final long start;
    /** Where it starts in its chapter's text. */
    final int chapterStart;

    Section(String text, List<Paragraph> paragraphs, List<Run> runs, List<Word> glosses, int chapter, long start,
            int chapterStart) {
        this.text = text;
        this.paragraphs = paragraphs;
        this.runs = runs;
        this.glosses = glosses;
        this.chapter = chapter;
        this.start = start;
        this.chapterStart = chapterStart;
    }

    public int length() {
        return text.length();
    }

    /**
     * Every word, in order, for the word cursor: those with a gloss as the
     * book marks them (a phrase glossed as one is one), and the rest as runs
     * of letters and digits. A soft hyphen, an apostrophe or a hyphen
     * between letters doesn't end a word.
     */
    public List<Word> words() {
        List<Word> out = new ArrayList<Word>();
        int at = 0;
        for (Word gloss : glosses) {
            plainWords(at, gloss.start, out);
            out.add(gloss);
            at = gloss.end;
        }
        plainWords(at, text.length(), out);
        return out;
    }

    private void plainWords(int from, int to, List<Word> out) {
        int start = -1;
        for (int i = from; i < to; ) {
            int c = text.codePointAt(i);
            int next = i + Character.charCount(c);
            boolean inside = isLetter(c) || start >= 0 && joins(c) && next < to && isLetter(text.codePointAt(next));
            if (inside && start < 0) start = i;
            if (!inside && start >= 0) {
                out.add(new Word(start, i, null));
                start = -1;
            }
            i = next;
        }
        if (start >= 0) out.add(new Word(start, to, null));
    }

    private static boolean isLetter(int c) {
        int type = Character.getType(c);
        return Character.isLetterOrDigit(c) || type == Character.NON_SPACING_MARK
            || type == Character.COMBINING_SPACING_MARK;
    }

    private static boolean joins(int c) {
        return c == '\'' || c == '\u2019' || c == '-' || c == '\u2010' || c == '\u2011' || c == '\u00AD';
    }

    /** Whether this is the first section of its chapter. */
    public boolean opensChapter() {
        return chapterStart == 0;
    }
}
