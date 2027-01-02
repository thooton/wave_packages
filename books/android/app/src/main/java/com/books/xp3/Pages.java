package com.books.xp3;

import android.content.res.AssetManager;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.text.GetChars;
import android.text.Layout;
import android.text.SpannableString;
import android.text.Spanned;
import android.text.StaticLayout;
import android.text.TextPaint;
import android.text.style.AlignmentSpan;
import android.text.style.CharacterStyle;
import android.text.style.LeadingMarginSpan;
import android.text.style.LineHeightSpan;
import android.text.style.MetricAffectingSpan;
import android.text.style.RelativeSizeSpan;
import android.text.style.ReplacementSpan;
import android.text.style.UpdateAppearance;

import com.books.xp3.book.Dashes;
import com.books.xp3.book.Paragraph;
import com.books.xp3.book.Run;
import com.books.xp3.book.Section;
import com.books.xp3.book.Word;
import com.books.xp3.book.WordGrid;

import java.util.ArrayList;
import java.util.BitSet;
import java.util.List;
import java.util.Locale;

/**
 * One section of a book laid out for the screen and cut into pages.
 *
 * The section is set as a single StaticLayout, justified and hyphenated, and
 * a page is a run of whole lines that fits the screen's height. Nothing is
 * reflowed per page, so turning a page is only a matter of drawing a
 * different slice of the same layout.
 *
 * Built off the main thread: nothing here touches a View. The paint is the
 * layout's own and is only recoloured afterwards, for Night Shift.
 */
final class Pages {

    /** Space above and below the text block, in pixels; the percentage sits in the bottom one. */
    static final int TOP = 9;
    static final int BOTTOM = 17;
    /** The most a justified line's spaces are widened by, in the type size; past it the line is left ragged. */
    private static final float MOST_STRETCH = 0.5f;

    final Section section;
    final String key;
    final int left;
    final int top;
    private final TextPaint paint;
    private final Typeset text;
    private final StaticLayout layout;
    /** The first line of each page. */
    private final int[] starts;
    private final boolean justify;
    /** The colour scene breaks are drawn in; set with the text colour. */
    int dimColor;
    /** The section's words, found when the word cursor first asks. */
    private List<Word> words;
    /** The pages whose loose lines have been looked for, and the lines found. */
    private final BitSet settled = new BitSet();
    private final BitSet loose = new BitSet();

    private Pages(Section section, String key, TextPaint paint, Typeset text, StaticLayout layout, int[] starts,
                  boolean justify, int left, int top) {
        this.section = section;
        this.key = key;
        this.paint = paint;
        this.text = text;
        this.layout = layout;
        this.starts = starts;
        this.justify = justify;
        this.left = left;
        this.top = top;
    }

    int count() {
        return starts.length;
    }

    /** The page that shows `offset`, an offset into the section's text. */
    int pageOf(int offset) {
        int line = layout.getLineForOffset(Math.max(0, Math.min(offset, section.length())));
        int low = 0;
        int high = starts.length - 1;
        while (low < high) {
            int middle = (low + high + 1) >>> 1;
            if (starts[middle] <= line) low = middle;
            else high = middle - 1;
        }
        return low;
    }

    /** The offset in the section's text that `page` starts at. */
    int startOf(int page) {
        return layout.getLineStart(starts[Math.max(0, Math.min(page, starts.length - 1))]);
    }

    void draw(Canvas canvas, int page, int color, int dim) {
        if (page < 0 || page >= starts.length) return;
        settle(page);
        paint.setColor(color);
        dimColor = dim;
        int first = starts[page];
        int last = page + 1 < starts.length ? starts[page + 1] : layout.getLineCount();
        int from = layout.getLineTop(first);
        int to = layout.getLineTop(last);
        canvas.save();
        // The clip is the page's own lines, so the layout draws only those.
        canvas.clipRect(0, top, canvas.getWidth(), top + (to - from));
        canvas.translate(left, top - from);
        layout.draw(canvas);
        canvas.restore();
    }

    /**
     * Keeps the spaces of `page`'s loose lines as they are. The platform
     * justifies a line however few spaces it has, so one that ends before a
     * long word would have gaps wider than its words. Done as a page is first
     * needed: measuring every line would slow a section's layout down.
     */
    private void settle(int page) {
        if (!justify || settled.get(page)) return;
        settled.set(page);
        for (int line = starts[page]; line <= lastLine(page); line++) {
            if (!stretched(line) || stretch(line) <= MOST_STRETCH * paint.getTextSize()) continue;
            loose.set(line);
            int end = layout.getLineVisibleEnd(line);
            for (int i = layout.getLineStart(line); i < end; i++) {
                if (isSpace(text.charAt(i))) text.setSpan(new FixedSpace(), i, i + 1);
            }
        }
    }

    // ------------------------------------------------------------------
    // Words, for the word cursor
    // ------------------------------------------------------------------

    /**
     * The words of `page` in rows as they are on the screen. A word broken
     * over two lines is in the row it starts in, or in the page's first row
     * if it starts on the page before.
     */
    WordGrid grid(int page) {
        settle(page);
        if (words == null) words = section.words();
        WordGrid grid = new WordGrid();
        int first = starts[page];
        int last = lastLine(page);
        int from = layout.getLineStart(first);
        int to = layout.getLineEnd(last);
        int offset = layout.getLineTop(first) - top;
        for (Word word : words) {
            if (word.end <= from) continue;
            if (word.start >= to) break;
            int line = Math.max(first, layout.getLineForOffset(word.start));
            grid.add(word, x(line, Math.max(word.start, from)), x(line, word.end), layout.getLineBaseline(line) - offset);
        }
        return grid;
    }

    /** Where `word` is on `page`: a box for each line it is on. */
    List<RectF> boxes(int page, Word word) {
        settle(page);
        List<RectF> out = new ArrayList<RectF>();
        int first = starts[page];
        int offset = layout.getLineTop(first) - top;
        int end = Math.min(lastLine(page), layout.getLineForOffset(word.end - 1));
        for (int line = Math.max(first, layout.getLineForOffset(word.start)); line <= end; line++) {
            float size = typeSize(line);
            float from = x(line, word.start);
            float to = x(line, word.end);
            if (hyphenated(line) && word.end > layout.getLineEnd(line)) to += paint.measureText("-");
            float baseline = layout.getLineBaseline(line) - offset;
            out.add(new RectF(from - room(word.start - 1), baseline - size * 0.86f,
                to + room(word.end), baseline + size * 0.3f));
        }
        return out;
    }

    /** How far a word's box goes past it: less where a mark, rather than a space, is at `offset` beside it. */
    private float room(int offset) {
        return offset < 0 || offset >= text.length() || Character.isWhitespace(text.charAt(offset)) ? 2.5f : 0.5f;
    }

    /**
     * A height near `y` on the screen that runs between two lines of `page`
     * and through none: `y` itself if it does, else back by at most `back`,
     * else on, which is down or up.
     */
    float betweenLines(int page, float y, boolean down, float back) {
        int offset = layout.getLineTop(starts[page]) - top;
        for (int line = starts[page]; line <= lastLine(page); line++) {
            float size = typeSize(line);
            float baseline = layout.getLineBaseline(line) - offset;
            // Where its letters reach, tails and accents included, and a pixel clear of them.
            float over = (float) Math.floor(baseline - size * 0.76f) - 1;
            float under = (float) Math.ceil(baseline + size * 0.27f) + 1;
            if (y <= over || y >= under) continue;
            float near = down ? over : under;
            return Math.abs(y - near) <= back ? near : down ? under : over;
        }
        return y;
    }

    /** The type size `line` is set in: a heading's is larger than the page's. */
    private float typeSize(int line) {
        Paragraph p = paragraphAt(section, layout.getLineStart(line));
        float size = paint.getTextSize();
        return p != null && p.kind == Paragraph.HEADING ? size * headingScale(p.level) : size;
    }

    private int lastLine(int page) {
        return (page + 1 < starts.length ? starts[page + 1] : layout.getLineCount()) - 1;
    }

    /**
     * Where `offset` is across the screen on `line`, held to the line's own
     * text. Android 8.1 draws a justified line stretched, but measures it as
     * if it weren't, so what each space is widened by is added here.
     */
    private float x(int line, int offset) {
        int start = layout.getLineStart(line);
        int end = layout.getLineVisibleEnd(line);
        offset = Math.max(start, Math.min(offset, end));
        // Asked for at the line's very end, a position can be the next line's.
        float at = offset < end ? layout.getPrimaryHorizontal(offset) : natural(line, end);
        return left + at + (stretched(line) ? spaces(start, offset) * stretch(line) : 0);
    }

    /** Whether the platform justifies the line: not a paragraph's last, nor one left loose. */
    private boolean stretched(int line) {
        int end = layout.getLineEnd(line);
        return justify && end < text.length() && text.charAt(end - 1) != '\n' && !loose.get(line);
    }

    /**
     * What the platform adds to each space of a justified line, or takes off
     * in a tight one. It shares out the room left over one space more than
     * the line has (Android 8.1's TextLine counts the line's first character
     * as one), which is why justified lines stop a little short of the margin.
     * Where it measures the stretch too, in later versions, there is no room left.
     */
    private float stretch(int line) {
        int end = layout.getLineVisibleEnd(line);
        int spaces = spaces(layout.getLineStart(line), end);
        if (spaces == 0) return 0;
        float room = layout.getWidth() - natural(line, end);
        if (hyphenated(line)) room -= paint.measureText("-");
        return room / (spaces + 1);
    }

    private int spaces(int from, int to) {
        int spaces = 0;
        for (int i = from; i < to; i++) if (isSpace(text.charAt(i))) spaces++;
        return spaces;
    }

    /** The spaces justification widens. */
    private static boolean isSpace(char c) {
        return c == ' ' || c == '\u00A0';
    }

    /** Where the platform says the line's text ends. */
    private float natural(int line, int end) {
        int last = end - 1;
        while (last > layout.getLineStart(line) && Character.isLowSurrogate(section.text.charAt(last))) last--;
        float at = layout.getPrimaryHorizontal(last);
        TextPaint own = new TextPaint(paint);
        for (MetricAffectingSpan span : text.getSpans(last, end, MetricAffectingSpan.class)) {
            span.updateMeasureState(own);
        }
        return at + own.measureText(section.text, last, end);
    }

    /** Whether the line ends inside a word, and so is drawn with a hyphen that isn't in the text. */
    private boolean hyphenated(int line) {
        int end = layout.getLineEnd(line);
        return end > 0 && end < section.length() && Character.isLetter(section.text.charAt(end - 1))
            && Character.isLetter(section.text.charAt(end));
    }

    // ------------------------------------------------------------------
    // Building
    // ------------------------------------------------------------------

    static Pages build(AssetManager assets, Section section, String language, String key, int font, int size, boolean justify,
                       float spacing, int margin, int width, int height) {
        TextPaint paint = new TextPaint(Paint.ANTI_ALIAS_FLAG | Paint.SUBPIXEL_TEXT_FLAG);
        paint.setTypeface(Fonts.face(assets, font, 0));
        paint.setTextSize(size);
        paint.setHinting(Paint.HINTING_ON);
        // The language whose rules words are hyphenated by.
        if (language != null) paint.setTextLocale(new Locale(language));

        int textWidth = Math.max(40, width - 2 * margin);
        int textHeight = Math.max(40, height - TOP - BOTTOM);
        float line = size * spacing;
        // Line spacing as a fixed multiple of the size, whatever the font's
        // own line height: so "Normal" means the same in every font.
        Paint.FontMetricsInt metrics = paint.getFontMetricsInt();
        int natural = metrics.descent - metrics.ascent;
        int lineAdd = Math.max(-natural / 4, Math.round(line - natural));

        Pages[] self = new Pages[1];
        SpannableString styled = styled(assets, section, section.text, font, size, line, paint, self);
        // Justification spreads every line but a paragraph's last, centred
        // ones too: so a centred paragraph's lines are each made a paragraph
        // of their own, the spaces they break at turned into newlines.
        if (justify) {
            String broken = breakCentred(styled, section, paint, textWidth);
            if (broken != null) styled = styled(assets, section, broken, font, size, line, paint, self);
        }
        Typeset text = new Typeset(styled);
        text.standIn();
        StaticLayout.Builder builder = StaticLayout.Builder.obtain(text, 0, text.length(), paint, textWidth)
            .setAlignment(Layout.Alignment.ALIGN_NORMAL)
            .setIncludePad(false)
            .setLineSpacing(lineAdd, 1f)
            .setBreakStrategy(justify ? Layout.BREAK_STRATEGY_HIGH_QUALITY : Layout.BREAK_STRATEGY_BALANCED)
            .setHyphenationFrequency(Layout.HYPHENATION_FREQUENCY_NORMAL);
        if (justify) builder.setJustificationMode(Layout.JUSTIFICATION_MODE_INTER_WORD);
        StaticLayout layout = builder.build();
        text.restore();

        Pages pages = new Pages(section, key, paint, text, layout, paginate(layout, section, textHeight),
            justify, margin, TOP);
        self[0] = pages;
        return pages;
    }

    /** The first line of each page: as many whole lines as fit, headings kept with what follows. */
    static int[] paginate(StaticLayout layout, Section section, int height) {
        List<Integer> starts = new ArrayList<Integer>();
        int lines = layout.getLineCount();
        int start = 0;
        starts.add(Integer.valueOf(0));
        for (int line = 1; line < lines; line++) {
            if (layout.getLineBottom(line) - layout.getLineTop(start) <= height) continue;
            int cut = line;
            // A heading or scene break at the foot of a page goes over with
            // the text it introduces, if the page has anything else on it.
            Paragraph before = paragraphAt(section, layout.getLineStart(line - 1));
            if (before != null && (before.kind == Paragraph.HEADING || before.kind == Paragraph.BREAK)) {
                int headingLine = layout.getLineForOffset(before.start);
                // Headings in a row ("Chapter 1" over its title) move together.
                Paragraph previous = paragraphAt(section, before.start - 1);
                if (previous != null && previous.kind == Paragraph.HEADING && before.kind == Paragraph.HEADING) {
                    headingLine = layout.getLineForOffset(previous.start);
                }
                if (headingLine > start) cut = headingLine;
            }
            starts.add(Integer.valueOf(cut));
            start = cut;
            line = cut;
        }
        int[] out = new int[starts.size()];
        for (int i = 0; i < out.length; i++) out[i] = starts.get(i).intValue();
        return out;
    }

    private static Paragraph paragraphAt(Section section, int offset) {
        if (offset < 0) return null;
        List<Paragraph> paragraphs = section.paragraphs;
        int low = 0;
        int high = paragraphs.size() - 1;
        while (low < high) {
            int middle = (low + high + 1) >>> 1;
            if (paragraphs.get(middle).start <= offset) low = middle;
            else high = middle - 1;
        }
        return paragraphs.isEmpty() ? null : paragraphs.get(low);
    }

    /**
     * The text with each centred paragraph (headings, scene breaks) broken
     * into lines where an unjustified layout breaks it, or null if none
     * wraps. Space becomes newline, so every offset stays where it was.
     */
    private static String breakCentred(SpannableString text, Section section, TextPaint paint, int width) {
        char[] chars = null;
        for (Paragraph p : section.paragraphs) {
            if (!p.centered && p.kind != Paragraph.HEADING && p.kind != Paragraph.BREAK) continue;
            if (p.end <= p.start) continue;
            CharSequence one = text.subSequence(p.start, p.end);
            StaticLayout measured = StaticLayout.Builder.obtain(one, 0, one.length(), paint, width)
                .setIncludePad(false)
                .setHyphenationFrequency(Layout.HYPHENATION_FREQUENCY_NONE)
                .build();
            for (int l = 0; l < measured.getLineCount() - 1; l++) {
                int end = measured.getLineEnd(l);
                if (end < 1 || one.charAt(end - 1) != ' ') continue;
                if (chars == null) chars = section.text.toCharArray();
                chars[p.start + end - 1] = '\n';
            }
        }
        return chars == null ? null : new String(chars);
    }

    private static float headingScale(int level) {
        return level <= 1 ? 1.4f : level == 2 ? 1.28f : level == 3 ? 1.15f : 1.05f;
    }

    private static SpannableString styled(AssetManager assets, Section section, String raw, int font, int size,
                                          float line, TextPaint paint, Pages[] owner) {
        SpannableString text = new SpannableString(raw);
        int length = raw.length();
        int indent = Math.round(size * 1.25f);
        List<Paragraph> paragraphs = section.paragraphs;

        for (int i = 0; i < paragraphs.size(); i++) {
            Paragraph p = paragraphs.get(i);
            // Paragraph styles run to just past the paragraph's newline.
            int end = Math.min(length, p.end + 1);
            if (p.start >= end) continue;
            int above = p.spaced ? Math.round(line * 0.8f) : 0;
            int below = 0;
            float scale = 1f;
            switch (p.kind) {
                case Paragraph.HEADING: {
                    scale = headingScale(p.level);
                    text.setSpan(new RelativeSizeSpan(scale), p.start, p.end, Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
                    text.setSpan(new FaceSpan(Fonts.face(assets, font, Run.BOLD)), p.start, p.end, Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
                    boolean follows = i > 0 && paragraphs.get(i - 1).kind == Paragraph.HEADING;
                    above = Math.max(above, follows ? Math.round(line * 0.15f) : Math.round(line * 0.9f));
                    // A chapter opens a little way down its first page, as in print.
                    if (i == 0 && section.opensChapter()) above = Math.round(line * 2.2f);
                    boolean nextHeading = i + 1 < paragraphs.size() && paragraphs.get(i + 1).kind == Paragraph.HEADING;
                    below = nextHeading ? 0 : Math.round(line * 0.7f);
                    break;
                }
                case Paragraph.BREAK:
                    text.setSpan(new DimSpan(owner), p.start, p.end, Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
                    above = Math.round(line * 0.45f);
                    below = Math.round(line * 0.45f);
                    break;
                case Paragraph.QUOTE:
                    text.setSpan(new LeadingMarginSpan.Standard(indent, indent), p.start, end, Spanned.SPAN_PARAGRAPH);
                    break;
                case Paragraph.ITEM: {
                    int space = raw.indexOf('\u00A0', p.start);
                    int hang = space > p.start && space - p.start < 8
                        ? Math.round(paint.measureText(raw, p.start, space + 1)) : indent;
                    text.setSpan(new LeadingMarginSpan.Standard(indent / 2, indent / 2 + hang), p.start, end, Spanned.SPAN_PARAGRAPH);
                    break;
                }
                case Paragraph.PRE:
                    text.setSpan(new RelativeSizeSpan(0.92f), p.start, p.end, Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
                    break;
                default:
                    if (!p.opening && !p.centered) {
                        text.setSpan(new LeadingMarginSpan.Standard(indent, 0), p.start, end, Spanned.SPAN_PARAGRAPH);
                    }
                    break;
            }
            if (p.centered || p.kind == Paragraph.BREAK) {
                text.setSpan(new AlignmentSpan.Standard(Layout.Alignment.ALIGN_CENTER), p.start, end, Spanned.SPAN_PARAGRAPH);
            }
            if (above > 0 || below > 0) {
                Paint.FontMetricsInt base = paint.getFontMetricsInt();
                text.setSpan(new SpaceSpan(above, below, Math.round(base.ascent * scale), Math.round(base.descent * scale)),
                    p.start, end, Spanned.SPAN_PARAGRAPH);
            }
        }

        // Italic and bold, set after the headings' bold so that they win; in
        // a heading they keep its weight.
        int at = 0;
        for (Run run : section.runs) {
            while (at + 1 < paragraphs.size() && paragraphs.get(at + 1).start <= run.start) at++;
            int style = run.style;
            if (!paragraphs.isEmpty() && paragraphs.get(at).kind == Paragraph.HEADING) style |= Run.BOLD;
            text.setSpan(new FaceSpan(Fonts.face(assets, font, style)), run.start, Math.min(run.end, length),
                Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
        }
        return text;
    }

    // ------------------------------------------------------------------
    // The text as the platform sees it
    // ------------------------------------------------------------------

    /**
     * A section's styled text, which a StaticLayout reads twice: once to
     * break it into lines, and then each time it draws or measures them.
     * While it is broken, dashes have stand-ins that keep them with the word
     * they belong to (see Dashes), set as wide as the dashes themselves.
     */
    private static final class Typeset implements Spanned, GetChars {
        private final SpannableString styled;
        private final String text;
        private String seen;
        private final List<Object> standIns = new ArrayList<Object>();

        Typeset(SpannableString styled) {
            this.styled = styled;
            text = styled.toString();
            seen = text;
        }

        void standIn() {
            char[] chars = Dashes.forBreaking(text);
            if (chars == null) return;
            seen = new String(chars);
            for (int i = 0; i < chars.length; i++) {
                if (chars[i] == text.charAt(i)) continue;
                Object span = new WidthSpan(text.substring(i, i + 1), seen.substring(i, i + 1));
                setSpan(span, i, i + 1);
                standIns.add(span);
            }
        }

        void restore() {
            seen = text;
            // The last first: each then leaves the others where they are.
            for (int i = standIns.size() - 1; i >= 0; i--) styled.removeSpan(standIns.get(i));
            standIns.clear();
        }

        void setSpan(Object span, int start, int end) {
            styled.setSpan(span, start, end, Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
        }

        @Override
        public int length() {
            return seen.length();
        }

        @Override
        public char charAt(int index) {
            return seen.charAt(index);
        }

        @Override
        public void getChars(int start, int end, char[] into, int at) {
            seen.getChars(start, end, into, at);
        }

        @Override
        public CharSequence subSequence(int start, int end) {
            return styled.subSequence(start, end);
        }

        @Override
        public String toString() {
            return seen;
        }

        @Override
        public <T> T[] getSpans(int start, int end, Class<T> type) {
            return styled.getSpans(start, end, type);
        }

        @Override
        public int getSpanStart(Object span) {
            return styled.getSpanStart(span);
        }

        @Override
        public int getSpanEnd(Object span) {
            return styled.getSpanEnd(span);
        }

        @Override
        public int getSpanFlags(Object span) {
            return styled.getSpanFlags(span);
        }

        @Override
        public int nextSpanTransition(int start, int limit, Class type) {
            return styled.nextSpanTransition(start, limit, type);
        }
    }

    // ------------------------------------------------------------------
    // Spans
    // ------------------------------------------------------------------

    /** Sets a stand-in as wide as what it stands for, in whatever face the spans before it chose. */
    static final class WidthSpan extends MetricAffectingSpan {
        private final String original;
        private final String standIn;

        WidthSpan(String original, String standIn) {
            this.original = original;
            this.standIn = standIn;
        }

        @Override
        public void updateMeasureState(TextPaint paint) {
            float width = paint.measureText(standIn);
            if (width > 0) paint.setTextScaleX(paint.getTextScaleX() * paint.measureText(original) / width);
        }

        @Override
        public void updateDrawState(TextPaint paint) {
            updateMeasureState(paint);
        }
    }

    /** A space that justification leaves as wide as it is. */
    static final class FixedSpace extends ReplacementSpan {
        @Override
        public int getSize(Paint paint, CharSequence text, int start, int end, Paint.FontMetricsInt metrics) {
            return Math.round(paint.measureText(" "));
        }

        @Override
        public void draw(Canvas canvas, CharSequence text, int start, int end, float x, int top, int y, int bottom,
                         Paint paint) {
        }
    }

    /** Sets a run in one of the book font's real faces. */
    static final class FaceSpan extends MetricAffectingSpan {
        private final Typeface face;

        FaceSpan(Typeface face) {
            this.face = face;
        }

        @Override
        public void updateMeasureState(TextPaint paint) {
            paint.setTypeface(face);
        }

        @Override
        public void updateDrawState(TextPaint paint) {
            paint.setTypeface(face);
        }
    }

    /**
     * Space above a paragraph's first line and below its last.
     *
     * It sets each line's height outright, from the paragraph's own type
     * size, rather than adding to the metrics it is handed: StaticLayout can
     * hand a later line the metrics an earlier line's call left behind, and
     * adding would then pile the space onto every line of the paragraph.
     */
    static final class SpaceSpan implements LineHeightSpan {
        private final int above;
        private final int below;
        private final int ascent;
        private final int descent;

        SpaceSpan(int above, int below, int ascent, int descent) {
            this.above = above;
            this.below = below;
            this.ascent = ascent;
            this.descent = descent;
        }

        @Override
        public void chooseHeight(CharSequence text, int start, int end, int spanStartV, int lineHeight,
                                 Paint.FontMetricsInt fm) {
            Spanned spanned = (Spanned) text;
            fm.ascent = ascent - (start == spanned.getSpanStart(this) ? above : 0);
            fm.descent = descent + (end >= spanned.getSpanEnd(this) ? below : 0);
            fm.top = fm.ascent;
            fm.bottom = fm.descent;
        }
    }

    /** The muted colour of a scene break, which follows Night Shift. */
    static final class DimSpan extends CharacterStyle implements UpdateAppearance {
        private final Pages[] owner;

        DimSpan(Pages[] owner) {
            this.owner = owner;
        }

        @Override
        public void updateDrawState(TextPaint paint) {
            if (owner[0] != null) paint.setColor(owner[0].dimColor);
        }
    }
}
