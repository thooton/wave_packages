package com.android.mms.ui;

import java.util.ArrayList;
import java.util.List;

/**
 * PERF(long message): where to cut an exceptionally long message body. Plain Java (no Android
 * types) so the host test can run it.
 *
 * <p>A message row is one ListView child, so a very long body made a bubble taller than the GPU's
 * 4096 px texture limit: the rounded bubble background could no longer be drawn ("Shape too large
 * to be rendered into a texture"), the bubble lost its fill and every frame redrew a multi-screen
 * text layout. Long bodies are shown as a preview in the conversation and read in full, page by
 * page, in {@link WaveLongMessage}.
 *
 * <p>Sizes are estimated in display rows: each line break starts a row and a line wraps every
 * {@code cols} width units (one per character, two for wide CJK characters and emoji pairs).
 */
final class WaveLongText {
    private WaveLongText() {}

    /** Stock body size; row widths below are for this size and scale with the zoom setting. */
    static final int BASE_SP = 14;
    /** Characters per row inside a received/sent bubble at 14 sp (204 px bubble on the XP3). */
    static final int BUBBLE_COLS = 26;
    /** Characters per row in the full-screen reader at 14 sp. */
    static final int READER_COLS = 32;
    /** A body taller than this many estimated bubble rows is "long" (about 1,500 characters). */
    static final int LONG_ROWS = 60;
    /** Rows of a long body shown in its bubble. */
    static final int PREVIEW_ROWS = 12;
    /** Rows per reader page. */
    static final int PAGE_ROWS = 40;

    /** Characters per row at body text size {@code sp}. */
    static int cols(int baseCols, int sp) {
        if (sp <= 0) sp = BASE_SP;
        return Math.max(8, baseCols * BASE_SP / sp);
    }

    static boolean isLong(CharSequence s, int cols) {
        if (s == null) return false;
        int n = s.length();
        if (n < LONG_ROWS) return false; // Every row needs a character (a line break at least).
        return rowsExceed(s, 0, n, cols, LONG_ROWS);
    }

    /** Estimated rows of {@code s[from, to)}. */
    static int rows(CharSequence s, int from, int to, int cols) {
        int rows = 1, col = 0;
        for (int i = from; i < to; i++) {
            char c = s.charAt(i);
            if (c == '\n') {
                rows++;
                col = 0;
                continue;
            }
            int w = width(c);
            if (col + w > cols) {
                rows++;
                col = 0;
            }
            col += w;
        }
        return rows;
    }

    private static boolean rowsExceed(CharSequence s, int from, int to, int cols, int limit) {
        int rows = 1, col = 0;
        for (int i = from; i < to; i++) {
            char c = s.charAt(i);
            if (c == '\n') {
                if (++rows > limit) return true;
                col = 0;
                continue;
            }
            int w = width(c);
            if (col + w > cols) {
                if (++rows > limit) return true;
                col = 0;
            }
            col += w;
        }
        return false;
    }

    private static int width(char c) {
        if (c < 0x1100) return 1;
        // CJK, Hangul, fullwidth forms: about two Latin characters. Emoji are surrogate pairs.
        if (c >= 0x1100 && c <= 0x115F) return 2;
        if (c >= 0x2E80 && c <= 0xA4CF) return 2;
        if (c >= 0xAC00 && c <= 0xD7A3) return 2;
        if (c >= 0xF900 && c <= 0xFAFF) return 2;
        if (c >= 0xFF00 && c <= 0xFF60) return 2;
        return 1;
    }

    /**
     * End of a chunk that starts at {@code from} and fits in {@code maxRows}: after the last line
     * break that fits if it fills at least two thirds of the rows, else at the last space (so a link
     * or a word is not split), else at the row limit (for an unbroken token that fills the chunk).
     */
    static int cut(CharSequence s, int from, int maxRows, int cols) {
        int n = s.length();
        int rows = 1, col = 0;
        int lastBreak = -1, lastSpace = -1, breakRows = 0;
        int i = from;
        for (; i < n; i++) {
            char c = s.charAt(i);
            if (c == '\n') {
                if (rows + 1 > maxRows) break;
                rows++;
                col = 0;
                lastBreak = i + 1;
                breakRows = rows;
                continue;
            }
            int w = width(c);
            if (col + w > cols) {
                if (rows + 1 > maxRows) break;
                rows++;
                col = 0;
            }
            col += w;
            if (isBoundary(c)) lastSpace = i + 1;
        }
        if (i >= n) return n;
        int end;
        if (lastBreak > from && breakRows * 3 >= maxRows * 2) {
            end = lastBreak;
        } else if (lastSpace > from && lastSpace > lastBreak) {
            end = lastSpace;
        } else if (lastBreak > from) {
            end = lastBreak;
        } else {
            end = i;
        }
        if (end <= from) end = Math.min(n, from + 1);
        // Never split a surrogate pair.
        if (end < n && end > from + 1 && Character.isLowSurrogate(s.charAt(end))
                && Character.isHighSurrogate(s.charAt(end - 1))) {
            end--;
        }
        return end;
    }

    /** End of the preview shown in the bubble, trailing white space trimmed. */
    static int previewEnd(CharSequence s, int cols) {
        int end = cut(s, 0, PREVIEW_ROWS, cols);
        while (end > 0 && isBoundary(s.charAt(end - 1))) end--;
        return end;
    }

    /** Page boundaries {start, end} covering all of {@code s}, in order and without gaps. */
    static List<int[]> pages(CharSequence s, int cols) {
        List<int[]> out = new ArrayList<>();
        int n = s.length();
        int start = 0;
        while (start < n) {
            int end = cut(s, start, PAGE_ROWS, cols);
            out.add(new int[]{start, end});
            start = end;
        }
        if (out.isEmpty()) out.add(new int[]{0, 0});
        return out;
    }

    private static boolean isBoundary(char c) {
        // Line breaks and ordinary whitespace; NBSP is deliberately kept inside a word.
        return Character.isWhitespace(c);
    }

    static boolean splitsWord(CharSequence s, int at) {
        return at > 0 && at < s.length() && !isBoundary(s.charAt(at - 1)) && !isBoundary(s.charAt(at));
    }

    static int firstBoundary(CharSequence s) {
        int i = 0;
        while (i < s.length() && !isBoundary(s.charAt(i))) i++;
        return i;
    }

    static int lastBoundary(CharSequence s) {
        int i = s.length();
        while (i > 0 && !isBoundary(s.charAt(i - 1))) i--;
        return i;
    }
}
