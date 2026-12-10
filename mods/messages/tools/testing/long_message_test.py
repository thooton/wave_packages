#!/usr/bin/env python3
"""Exceptionally long message bodies: preview in the bubble, full text in a paged reader.

Runs WaveLongText (pure Java) against synthetic bodies: ordinary messages must not be touched;
long ones must get a bounded preview and pages that cover the whole text, keeping ordinary
links intact. Then checks the hooks that use it. See docs/fixes/long-message/README.md.
"""
import re
import subprocess
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
UI = ROOT / "apps/BMms/java/com/android/mms/ui"
SMALI = ROOT / "apps/BMms/apktool/smali/com/android/mms/ui"

TEST = r'''
package com.android.mms.ui;
import java.util.List;

public class LongTextTest {
    static int failures;

    static void check(String name, boolean ok, String detail) {
        if (!ok) { failures++; System.out.println("FAIL " + name + ": " + detail); }
    }

    static String repeat(String s, int n) {
        StringBuilder b = new StringBuilder();
        for (int i = 0; i < n; i++) b.append(s);
        return b.toString();
    }

    /** A long reply like the reported one: sections, bullets and many links. */
    static String linkHeavy(int sections) {
        StringBuilder b = new StringBuilder("Here is a summary of the notes you asked for.\n");
        for (int s = 1; s <= sections; s++) {
            b.append("\nSection ").append(s).append(": the tenant may request a written statement.\n");
            b.append(repeat("The landlord should respond within a reasonable period under the rules. ", 4)).append('\n');
            b.append("Sources:\n");
            for (int k = 0; k < 4; k++) {
                b.append("    \u2022    Rule ").append(s).append('-').append(1000 + k)
                 .append(", example provision (https://www.example.org/rules/").append(s).append('/')
                 .append(10000 + k).append(".htm)\n");
            }
        }
        return b.toString();
    }

    static void covers(String name, String text, int cols) {
        List<int[]> pages = WaveLongText.pages(text, cols);
        int at = 0;
        for (int[] p : pages) {
            check(name + " contiguous", p[0] == at && p[1] > p[0], "page " + p[0] + ".." + p[1] + " at " + at);
            int rows = WaveLongText.rows(text, p[0], p[1], cols);
            check(name + " page rows", rows <= WaveLongText.PAGE_ROWS + 1, "rows=" + rows);
            at = p[1];
        }
        check(name + " complete", at == text.length(), "ends at " + at + " of " + text.length());
        java.util.regex.Matcher m = java.util.regex.Pattern.compile("https://\\S+").matcher(text);
        while (m.find()) {
            boolean whole = false;
            for (int[] p : pages) whole |= p[0] <= m.start() && m.end() <= p[1];
            check(name + " link kept whole", whole, m.group());
        }
    }

    public static void main(String[] a) {
        int bubble = WaveLongText.cols(WaveLongText.BUBBLE_COLS, 14);
        int reader = WaveLongText.cols(WaveLongText.READER_COLS, 14);

        // Ordinary messages stay as they are.
        check("short", !WaveLongText.isLong("On my way, see you at 6", bubble), "");
        check("empty", !WaveLongText.isLong("", bubble), "");
        check("null", !WaveLongText.isLong(null, bubble), "");
        String sms10 = repeat("Long text messages are split into segments by the carrier. ", 26);
        check("1500-char SMS", !WaveLongText.isLong(sms10.substring(0, 1200), bubble), "len=1200");
        check("30 lines", !WaveLongText.isLong(repeat("line\n", 30), bubble), "");
        check("link list", !WaveLongText.isLong(linkHeavy(1), bubble), "len=" + linkHeavy(1).length());

        // Exceptionally long ones get a preview.
        String big = linkHeavy(12);
        check("link heavy", WaveLongText.isLong(big, bubble), "len=" + big.length());
        check("many short lines", WaveLongText.isLong(repeat("ok\n", 80), bubble), "");
        check("long prose", WaveLongText.isLong(repeat("word ", 600), bubble), "");
        check("cjk counts double", WaveLongText.isLong(repeat("\u4f60\u597d", 500), bubble), "");
        check("cjk short", !WaveLongText.isLong(repeat("\u4f60\u597d", 100), bubble), "");

        int end = WaveLongText.previewEnd(big, bubble);
        check("preview bounded", WaveLongText.rows(big, 0, end, bubble) <= WaveLongText.PREVIEW_ROWS,
                "rows=" + WaveLongText.rows(big, 0, end, bubble));
        check("preview useful", end > 150, "end=" + end);
        check("preview trimmed", !Character.isWhitespace(big.charAt(end - 1)), "");
        check("preview word boundary", end == big.length() || !Character.isLetterOrDigit(big.charAt(end))
                || Character.isWhitespace(big.charAt(end - 1)) || big.charAt(end - 1) == '\n'
                || big.charAt(end) == ' ' || big.charAt(end) == '\n', big.substring(end - 10, end + 10));

        covers("link heavy", big, reader);
        covers("prose", repeat("word ", 3000), reader);
        covers("one token", repeat("x", 5000), reader);
        covers("blank lines", repeat("\n", 300), reader);
        covers("emoji", repeat("\uD83D\uDE00", 3000), reader);
        for (int[] p : WaveLongText.pages(repeat("\uD83D\uDE00", 3000), reader)) {
            check("surrogate pair kept", p[1] % 2 == 0, "end=" + p[1]);
        }
        check("pages", WaveLongText.pages(big, reader).size() > 3, "n=" + WaveLongText.pages(big, reader).size());
        check("one page", WaveLongText.pages("hi", reader).size() == 1, "");

        // Zoom: a larger body text wraps sooner, so less text counts as long.
        int zoomed = WaveLongText.cols(WaveLongText.BUBBLE_COLS, 28);
        check("zoom cols", zoomed == 13, "cols=" + zoomed);
        check("zoom long", WaveLongText.isLong(sms10.substring(0, 1200), zoomed), "");
        check("zoom floor", WaveLongText.cols(WaveLongText.BUBBLE_COLS, 200) == 8, "");

        check("blank preview", WaveLongText.previewEnd(repeat("\n", 300), bubble) == 0, "");
        String token = "https://example.org/" + repeat("x", 6000);
        List<int[]> tokenPages = WaveLongText.pages(token, reader);
        check("huge URL stays bounded", tokenPages.size() > 1
                && WaveLongText.splitsWord(token, tokenPages.get(0)[1]), "");
        check("linkify skips first fragment", WaveLongText.firstBoundary("fragment https://example.org") == 8, "");
        check("linkify skips last fragment", WaveLongText.lastBoundary("word fragment") == 5, "");

        if (failures > 0) { System.out.println(failures + " failure(s)"); System.exit(1); }
        System.out.println("long message: ok");
    }
}
'''


def hooks():
    item = (SMALI / "MessageListItem.smali").read_text()
    click = item.split(".method public onMessageListItemClick()V", 1)[1].split(".end method", 1)[0]
    assert "WaveLongMessage;->onItemClick" in click.split("iget-object", 1)[0], "click hook must run first"
    copy = item.split(".method private startSelectableCopyActivity()V", 1)[1].split(".end method", 1)[0]
    assert "WaveLongMessage;->fullText" in copy and "->getText()" not in copy, "select-text copies the preview"
    list_click = (SMALI / "ComposeMessageActivity$79.smali").read_text()
    assert list_click.index("WaveLongMessage;->onItemClick") < list_click.index("WaveTapbacks;->onItemClick")
    perf = (UI / "WaveComposePerf.java").read_text()
    row = perf.split("class RowTextView", 1)[1]
    set_text = row.split("public void setText(CharSequence text, BufferType type)", 1)[1]
    assert set_text.index("WaveLongMessage.preview") < set_text.index("super.setText"), "preview before layout"
    assert "WaveLongMessage.isBodyView(getId())" in set_text, "only paginate body views"
    reader = (UI / "WaveLongMessage.java").read_text()
    preview = reader.split("static CharSequence preview(", 1)[1].split("static boolean isBodyView", 1)[0]
    assert "WaveLongText.pages" not in preview, "no whole-body pagination work on row bind"
    assert re.search(r"private CharSequence waveFull;", row), "field must stay zero-initialized"
    ui = (UI / "WaveMessageUi.java").read_text()
    assert "rawCs = bodyTv != null ? WaveLongMessage.fullText(bodyTv)" in ui, "row styling must parse the full body"


def main():
    hooks()
    with tempfile.TemporaryDirectory() as tmp:
        src = Path(tmp) / "src/com/android/mms/ui"
        src.mkdir(parents=True)
        (src / "WaveLongText.java").write_text((UI / "WaveLongText.java").read_text())
        (src / "LongTextTest.java").write_text(TEST)
        out = Path(tmp) / "out"
        subprocess.run(["javac", "-nowarn", "-source", "8", "-target", "8", "-d", str(out),
                        *map(str, src.glob("*.java"))], check=True, stderr=subprocess.DEVNULL)
        subprocess.run(["java", "-cp", str(out), "com.android.mms.ui.LongTextTest"], check=True)


if __name__ == "__main__":
    main()
