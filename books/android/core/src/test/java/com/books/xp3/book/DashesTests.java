package com.books.xp3.book;

import com.xp3.common.Check;

/** Which side of a dash a line may be broken on. */
public final class DashesTests {

    public static void run(final Check check) {
        check.run("dashes", () -> dashes(check));
    }

    private static void dashes(Check check) {
        is(check, "speech and its aside", "\u2014\u00A1Nunca... \u2014grit\u00F3\u2014 \u00A1No se r\u00EDa!",
            "(\u00A1Nunca... (grit\u00F3} \u00A1No se r\u00EDa!");
        is(check, "an aside closed before a stop", "\u2014Hola \u2014dijo Juan\u2014. Adi\u00F3s.", "(Hola (dijo Juan}. Adi\u00F3s.");
        is(check, "each paragraph's own", "Uno\n\u2014Dos\u2014\n\u2014Tres", "Uno\n(Dos}\n(Tres");
        is(check, "a question", "\u2014\u00BFQui\u00E9n? \u2014\u00BFY t\u00FA?", "(\u00BFQui\u00E9n? (\u00BFY t\u00FA?");
        is(check, "inside a quotation", "\u00AB\u2014Hola\u2014\u00BB", "\u00AB(Hola}\u00BB");
        is(check, "between words, as in English", "word\u2014word, 1914\u20131918", "word}word, 1914}1918");
        check.ok("one spaced on both sides is left alone", Dashes.forBreaking("a \u2014 b \u2013 c \u2014") == null);
        check.ok("hyphens are left alone", Dashes.forBreaking("NO-SE-R\u00CDA-DE-MI-SOMBRERO") == null);
    }

    private static void is(Check check, String what, String text, String expected) {
        char[] out = Dashes.forBreaking(text);
        check.same(what, expected, out == null ? null : new String(out));
    }
}
