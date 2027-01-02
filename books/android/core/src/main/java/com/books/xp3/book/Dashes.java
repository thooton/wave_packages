package com.books.xp3.book;

/**
 * Which word a dash belongs to, for breaking lines: "\u2014Hola \u2014dijo Juan\u2014. Adi\u00F3s."
 *
 * The platform would break a line on either side of any dash, leaving one
 * that opens speech alone at a line's end, or one that closes it at the
 * start of the next.
 */
public final class Dashes {

    /** Stand for a dash to the line breaker: it treats these as a dash should be. */
    public static final char OPENING = '(';
    public static final char CLOSING = '}';

    private Dashes() {
    }

    /**
     * `text` as the line breaker should see it, as long as the text itself:
     * a dash that holds to the word after it replaced by an opening bracket,
     * one that holds to the word before it by a closing brace. One with
     * space on both sides is left alone. Null if there is none to replace.
     */
    public static char[] forBreaking(String text) {
        char[] out = null;
        for (int i = 0; i < text.length(); i++) {
            if (!isDash(text.charAt(i))) continue;
            boolean opens = i == 0 || opensAfter(text.charAt(i - 1));
            if (opens && (i + 1 == text.length() || isSpace(text.charAt(i + 1)))) continue;
            if (out == null) out = text.toCharArray();
            out[i] = opens ? OPENING : CLOSING;
        }
        return out;
    }

    private static boolean isDash(char c) {
        return c == '\u2014' || c == '\u2013' || c == '\u2015';
    }

    private static boolean isSpace(char c) {
        return Character.isWhitespace(c) || c == '\u00A0' || c == '\u202F';
    }

    /** Whether a dash after `c` is at the start of something: after a space, or a mark that opens. */
    private static boolean opensAfter(char c) {
        return isSpace(c) || "([{\u00AB\u201C\u2018\u00BF\u00A1".indexOf(c) >= 0;
    }
}
