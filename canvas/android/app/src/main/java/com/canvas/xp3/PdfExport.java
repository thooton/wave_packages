package com.canvas.xp3;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.pdf.PdfDocument;
import android.text.Layout;
import android.text.SpannableStringBuilder;
import android.text.Spanned;
import android.text.TextUtils;
import android.text.style.ForegroundColorSpan;
import android.text.style.RelativeSizeSpan;
import android.util.TypedValue;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.TextView;

import com.canvas.xp3.data.Assignment;
import com.canvas.xp3.data.Course;
import com.canvas.xp3.data.Detail;
import com.canvas.xp3.data.Printout;
import com.xp3.common.ui.Markdown;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.net.URI;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Comparator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.TreeSet;

/**
 * An assignment as a PDF to read on the tablet: the title, the facts the
 * page shows in pills and pieces, the instructions in full, the teacher's
 * files, the rubric, and every link's address.
 *
 * The tablet is a reMarkable 2, so the page is its screen's shape (3:4,
 * about 6.2 by 8.3 inches) and the type is black and grey on white: shown
 * full screen, 11pt reads at 11pt, with no colour for e-ink to turn into
 * a muddy grey.
 *
 * The page is laid out with the same views the phone uses (the shared
 * Markdown renderer for the instructions) at the page's width, then cut
 * into pages only between lines of text or between blocks, never through
 * a line, and never straight after a heading.
 */
final class PdfExport {

    /** The page in PostScript points, the unit PdfDocument works in. */
    static final int PAGE_WIDTH = 447;
    static final int PAGE_HEIGHT = 596;
    private static final int SIDE = 36;
    private static final int TOP = 36;
    private static final int BOTTOM = 44;
    /** A runaway document stops here rather than filling the phone. */
    private static final int MAX_PAGES = 150;

    private static final int INK = 0xFF000000;
    private static final int BODY = 0xFF1A1A1A;
    private static final int MUTED = 0xFF555555;
    private static final int RULE = 0xFF999999;

    /** Marks a view that must start the same page as whatever follows it. */
    private static final Object KEEP = new Object();

    private final Context context;
    /** Layout pixels per point: the views are laid out in pixels and drawn scaled down. */
    private final float px;
    private final Typeface regular;
    private final Typeface semibold;
    private final Typeface bold;
    private final Typeface heavy;

    private PdfExport(Context context) {
        this.context = context;
        px = context.getResources().getDisplayMetrics().density;
        regular = context.getResources().getFont(R.font.bricolage_regular);
        semibold = context.getResources().getFont(R.font.bricolage_semibold);
        bold = context.getResources().getFont(R.font.bricolage_bold);
        heavy = context.getResources().getFont(R.font.bricolage_extrabold);
    }

    /**
     * Draws the PDF. Views are made and drawn here, so this runs on the main
     * thread; writing the finished document out is the caller's, on a worker.
     */
    static PdfDocument draw(Context context, Assignment work, Course course, Detail detail, String status,
                            URI base) {
        return new PdfExport(context).document(work, course, detail, status, base);
    }

    /**
     * Where the PDF is written before it is copied into Download: the app's
     * own cache folder on the SD card, which needs no grant, so making a PDF
     * doesn't wear the phone's flash either. The phone's cache only if the
     * card has none (the save then fails anyway, for want of a card).
     */
    static File scratch(Context context) {
        File card = com.xp3.common.ui.Card.root(context);
        File[] caches = context.getExternalCacheDirs();
        File folder = context.getCacheDir();
        if (card != null && caches != null) {
            for (File dir : caches) {
                if (dir != null && dir.getAbsolutePath().startsWith(card.getAbsolutePath() + "/")
                    && (dir.isDirectory() || dir.mkdirs())) {
                    folder = dir;
                }
            }
        }
        return new File(folder, "assignment-" + System.nanoTime() + ".pdf");
    }

    /** Writes a drawn document to `file` and closes it. */
    static void write(PdfDocument pdf, File file) throws IOException {
        try {
            OutputStream out = new FileOutputStream(file);
            try {
                pdf.writeTo(out);
            } finally {
                out.close();
            }
        } finally {
            pdf.close();
        }
    }

    private PdfDocument document(Assignment work, Course course, Detail detail, String status, URI base) {
        LinearLayout content = column();
        String className = Printout.facts(work, course, detail, null).get(0).value;
        TextView kicker = text(className.toUpperCase(java.util.Locale.US), 8.5f, semibold, MUTED);
        kicker.setLetterSpacing(0.08f);
        content.addView(kicker, wide());
        TextView title = text(work.title, 20, heavy, INK);
        title.setLineSpacing(0, 1.1f);
        content.addView(title, margins(wide(), 0, 4, 0, 10));
        content.addView(rule(INK, 1.2f), wide());
        content.addView(facts(Printout.facts(work, course, detail, status)), margins(wide(), 0, 8, 0, 4));

        // The instructions, numbered links and all.
        Map<String, Integer> links = new LinkedHashMap<>();
        Map<String, String> labels = new LinkedHashMap<>();
        if (detail.body.trim().length() > 0) {
            content.addView(section("Instructions"), wide());
            LinearLayout body = column();
            new Markdown(context, 0, 11).into(body, detail.body);
            restyle(body);
            number(body, base, links, labels);
            content.addView(body, wide());
        }

        if (!detail.files.isEmpty()) {
            content.addView(section("Files from your teacher"), wide());
            for (Detail.FileRef file : detail.files) {
                String meta = file.kind() + (file.size >= 0 ? " · " + Parts.size(file.size) : "");
                content.addView(row("•", file.name, meta), wide());
            }
        }

        if (!detail.rubric.isEmpty()) {
            content.addView(section("Rubric"), wide());
            for (Detail.Criterion criterion : detail.rubric) content.addView(criterion(criterion), wide());
        }

        if (!links.isEmpty()) {
            content.addView(section("Links"), wide());
            for (Map.Entry<String, Integer> link : links.entrySet()) {
                content.addView(row("[" + link.getValue() + "]", labels.get(link.getKey()), link.getKey()), wide());
            }
        }

        int width = Math.round((PAGE_WIDTH - 2 * SIDE) * px);
        int height = Math.round((PAGE_HEIGHT - TOP - BOTTOM) * px);
        content.measure(View.MeasureSpec.makeMeasureSpec(width, View.MeasureSpec.EXACTLY),
            View.MeasureSpec.makeMeasureSpec(0, View.MeasureSpec.UNSPECIFIED));
        content.layout(0, 0, width, content.getMeasuredHeight());

        List<int[]> pages = pages(content, height);
        String footer = work.title + (course != null && course.code != null ? " · " + course.code : "");
        PdfDocument pdf = new PdfDocument();
        for (int i = 0; i < pages.size(); i++) {
            int[] cut = pages.get(i);
            PdfDocument.Page page = pdf.startPage(
                new PdfDocument.PageInfo.Builder(PAGE_WIDTH, PAGE_HEIGHT, i + 1).create());
            Canvas canvas = page.getCanvas();
            canvas.save();
            canvas.translate(SIDE, TOP);
            canvas.scale(1 / px, 1 / px);
            canvas.clipRect(0, 0, width, cut[1] - cut[0]);
            canvas.translate(0, -cut[0]);
            content.draw(canvas);
            canvas.restore();
            footer(canvas, footer, "Page " + (i + 1) + " of " + pages.size());
            pdf.finishPage(page);
        }
        return pdf;
    }

    // ------------------------------------------------------------------
    // Pages
    // ------------------------------------------------------------------

    /** Where each page starts and ends, in layout pixels. */
    private static List<int[]> pages(View content, int height) {
        TreeSet<Integer> breaks = new TreeSet<>();
        TreeSet<Integer> kept = new TreeSet<>();
        breaks(content, 0, breaks, kept);
        breaks.removeAll(kept);
        int total = content.getHeight();
        List<int[]> pages = new ArrayList<>();
        int start = 0;
        while (start < total && pages.size() < MAX_PAGES) {
            int limit = start + height;
            if (limit >= total) {
                pages.add(new int[] { start, total });
                break;
            }
            Integer cut = breaks.floor(limit);
            // Something taller than a page with nowhere to cut it is cut at the page's foot.
            int end = cut == null || cut <= start ? limit : cut;
            pages.add(new int[] { start, end });
            start = end;
        }
        if (pages.isEmpty()) pages.add(new int[] { 0, Math.max(1, total) });
        return pages;
    }

    /**
     * The heights at which `view` (whose top is at `top`) may be cut: between
     * its lines if it is text, and for a group the heights that cut none of
     * its children, so a table row is cut only where every cell has a gap.
     */
    private static void breaks(View view, int top, TreeSet<Integer> out, TreeSet<Integer> kept) {
        int bottom = top + view.getHeight();
        if (view.getTag() == KEEP) kept.add(bottom);
        if (view.getVisibility() == View.GONE) return;
        out.add(top);
        out.add(bottom);
        if (view instanceof TextView) {
            TextView text = (TextView) view;
            Layout layout = text.getLayout();
            if (layout == null) return;
            int pad = text.getTotalPaddingTop();
            for (int i = 1; i < layout.getLineCount(); i++) out.add(top + pad + layout.getLineTop(i));
        } else if (view instanceof ViewGroup) {
            ViewGroup group = (ViewGroup) view;
            List<TreeSet<Integer>> sets = new ArrayList<>();
            TreeSet<Integer> all = new TreeSet<>();
            for (int i = 0; i < group.getChildCount(); i++) {
                View child = group.getChildAt(i);
                TreeSet<Integer> set = new TreeSet<>();
                breaks(child, top + child.getTop(), set, kept);
                sets.add(set);
                all.addAll(set);
            }
            for (Integer y : all) {
                boolean safe = true;
                for (int i = 0; i < group.getChildCount() && safe; i++) {
                    View child = group.getChildAt(i);
                    int childTop = top + child.getTop();
                    int childBottom = top + child.getBottom();
                    if (y > childTop && y < childBottom && !sets.get(i).contains(y)) safe = false;
                }
                if (safe) out.add(y);
            }
        }
    }

    private void footer(Canvas canvas, String left, String right) {
        float y = PAGE_HEIGHT - BOTTOM + 18;
        Paint line = new Paint(Paint.ANTI_ALIAS_FLAG);
        line.setColor(RULE);
        line.setStrokeWidth(0.5f);
        canvas.drawLine(SIDE, y - 11, PAGE_WIDTH - SIDE, y - 11, line);
        Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        paint.setColor(MUTED);
        paint.setTypeface(regular);
        paint.setTextSize(7.5f);
        float rightWidth = paint.measureText(right);
        canvas.drawText(right, PAGE_WIDTH - SIDE - rightWidth, y, paint);
        CharSequence cut = TextUtils.ellipsize(left, new android.text.TextPaint(paint),
            PAGE_WIDTH - 2 * SIDE - rightWidth - 16, TextUtils.TruncateAt.END);
        canvas.drawText(cut.toString(), SIDE, y, paint);
    }

    // ------------------------------------------------------------------
    // Parts of the page
    // ------------------------------------------------------------------

    private View facts(List<Printout.Fact> facts) {
        LinearLayout table = column();
        for (Printout.Fact fact : facts) {
            LinearLayout line = row();
            TextView label = text(fact.label, 9, semibold, MUTED);
            line.addView(label, new LinearLayout.LayoutParams(pt(66), -2));
            TextView value = text(fact.value, 10.5f, regular, INK);
            line.addView(value, new LinearLayout.LayoutParams(0, -2, 1));
            table.addView(line, margins(wide(), 0, 2, 0, 2));
        }
        return table;
    }

    private View section(String name) {
        LinearLayout box = column();
        TextView label = text(name.toUpperCase(java.util.Locale.US), 9, bold, INK);
        label.setLetterSpacing(0.08f);
        box.addView(label, margins(wide(), 0, 16, 0, 3));
        box.addView(rule(INK, 0.6f), margins(wide(), 0, 0, 0, 5));
        box.setTag(KEEP);
        return box;
    }

    /** A marker, a line of text and a muted line under it. */
    private View row(String marker, String name, String meta) {
        LinearLayout line = row();
        TextView mark = text(marker, 10, regular, MUTED);
        line.addView(mark, new LinearLayout.LayoutParams(pt(22), -2));
        LinearLayout words = column();
        if (name != null && name.length() > 0) words.addView(text(name, 10.5f, regular, INK), wide());
        if (meta != null && meta.length() > 0) words.addView(text(meta, 8.5f, regular, MUTED), wide());
        line.addView(words, new LinearLayout.LayoutParams(0, -2, 1));
        line.setPadding(0, pt(2), 0, pt(3));
        return line;
    }

    private View criterion(Detail.Criterion criterion) {
        LinearLayout line = row();
        LinearLayout words = column();
        words.addView(text(criterion.name, 10.5f, regular, INK), wide());
        if (criterion.level != null) words.addView(text(criterion.level, 8.5f, regular, MUTED), wide());
        line.addView(words, new LinearLayout.LayoutParams(0, -2, 1));
        String points = (criterion.earned != null ? Assignment.number(criterion.earned.doubleValue()) + " / " : "")
            + Assignment.number(criterion.points) + " pts";
        line.addView(text(points, 10, semibold, INK), margins(new LinearLayout.LayoutParams(-2, -2), 10, 0, 0, 0));
        line.setPadding(0, pt(3), 0, pt(3));
        return line;
    }

    /**
     * The shared Markdown views, in this page's type and in black and grey:
     * its colours and sizes are the phone's, read back here the way Parts
     * does for the screen. A heading or a table's header keeps with what
     * follows it.
     */
    private void restyle(View view) {
        float scaled = context.getResources().getDisplayMetrics().scaledDensity;
        if (view instanceof TextView) {
            TextView text = (TextView) view;
            Typeface face = text.getTypeface();
            boolean strong = face != null && face.isBold();
            boolean mono = face != null && face.equals(Typeface.MONOSPACE);
            if (!mono) text.setTypeface(strong ? bold : regular);
            if (strong) text.setTag(KEEP);
            text.setTextSize(TypedValue.COMPLEX_UNIT_PX, text.getTextSize() / scaled * px);
            int color = text.getCurrentTextColor();
            text.setTextColor(color == context.getColor(R.color.text_muted) ? MUTED : strong ? INK : BODY);
            text.setLinkTextColor(INK);
            text.setLineSpacing(0, 1.25f);
            faces(text);
        } else if (view instanceof ViewGroup) {
            ViewGroup group = (ViewGroup) view;
            for (int i = 0; i < group.getChildCount(); i++) restyle(group.getChildAt(i));
        } else if (view.getBackground() instanceof ColorDrawable) {
            // Rules: the phone's pale grey all but vanishes on e-ink.
            view.setBackgroundColor(RULE);
        }
    }

    /**
     * Inline bold and italic in this page's type. Markdown marks them with
     * StyleSpan, which asks the platform for a bold or italic Bricolage it
     * doesn't have: bold falls back to another font, and the slant it fakes
     * for italic lands a space to the left in a PDF, into the word before.
     * Bold here is Bricolage's own bold, italic the phone's real italic.
     */
    private void faces(TextView text) {
        if (!(text.getText() instanceof Spanned)) return;
        Spanned spanned = (Spanned) text.getText();
        android.text.style.StyleSpan[] styles = spanned.getSpans(0, spanned.length(),
            android.text.style.StyleSpan.class);
        if (styles.length == 0) return;
        SpannableStringBuilder out = new SpannableStringBuilder(spanned);
        for (android.text.style.StyleSpan style : styles) {
            int start = out.getSpanStart(style);
            int end = out.getSpanEnd(style);
            int flags = out.getSpanFlags(style);
            out.removeSpan(style);
            int kind = style.getStyle();
            boolean strong = kind == Typeface.BOLD || kind == Typeface.BOLD_ITALIC;
            boolean slant = kind == Typeface.ITALIC || kind == Typeface.BOLD_ITALIC;
            if (!strong && !slant) continue;
            Typeface face = slant ? Typeface.create("sans-serif", strong ? Typeface.BOLD_ITALIC : Typeface.ITALIC)
                : bold;
            out.setSpan(new Face(face), start, end, flags);
        }
        text.setText(out);
    }

    /** A typeface that both measures and draws. */
    private static final class Face extends android.text.style.MetricAffectingSpan {
        private final Typeface face;

        Face(Typeface face) {
            this.face = face;
        }

        @Override
        public void updateMeasureState(android.text.TextPaint paint) {
            apply(paint);
        }

        @Override
        public void updateDrawState(android.text.TextPaint paint) {
            apply(paint);
        }

        private void apply(android.text.TextPaint paint) {
            paint.setTypeface(face);
        }
    }

    /**
     * Puts a small "[1]" after each link in the instructions and collects its
     * full address for the Links list: a tablet can't open the link, but a
     * computer can if someone types it in.
     */
    private void number(View view, URI base, Map<String, Integer> links, Map<String, String> labels) {
        if (view instanceof ViewGroup) {
            ViewGroup group = (ViewGroup) view;
            for (int i = 0; i < group.getChildCount(); i++) number(group.getChildAt(i), base, links, labels);
            return;
        }
        if (!(view instanceof TextView) || !(((TextView) view).getText() instanceof Spanned)) return;
        TextView text = (TextView) view;
        final Spanned spanned = (Spanned) text.getText();
        Markdown.Link[] found = spanned.getSpans(0, spanned.length(), Markdown.Link.class);
        if (found.length == 0) return;
        Arrays.sort(found, new Comparator<Markdown.Link>() {
            @Override
            public int compare(Markdown.Link a, Markdown.Link b) {
                return spanned.getSpanStart(a) - spanned.getSpanStart(b);
            }
        });
        // Numbered in reading order, then inserted from the end so earlier positions hold.
        int[] numbers = new int[found.length];
        for (int i = 0; i < found.length; i++) {
            String address = Printout.address(found[i].target, base);
            if (address == null) continue;
            Integer n = links.get(address);
            if (n == null) {
                n = Integer.valueOf(links.size() + 1);
                links.put(address, n);
                String label = spanned.subSequence(spanned.getSpanStart(found[i]), spanned.getSpanEnd(found[i]))
                    .toString().trim();
                labels.put(address, label.equals(address) ? null : label);
            }
            numbers[i] = n.intValue();
        }
        SpannableStringBuilder out = new SpannableStringBuilder(spanned);
        for (int i = found.length - 1; i >= 0; i--) {
            if (numbers[i] == 0) continue;
            int end = spanned.getSpanEnd(found[i]);
            String note = "\u202F[" + numbers[i] + "]";
            out.insert(end, note);
            out.setSpan(new RelativeSizeSpan(0.75f), end, end + note.length(), Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
            out.setSpan(new ForegroundColorSpan(MUTED), end, end + note.length(), Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
        }
        text.setText(out);
    }

    // ------------------------------------------------------------------

    private TextView text(CharSequence value, float points, Typeface face, int color) {
        TextView view = new TextView(context);
        view.setText(value);
        view.setTextSize(TypedValue.COMPLEX_UNIT_PX, points * px);
        view.setTypeface(face);
        view.setTextColor(color);
        view.setIncludeFontPadding(true);
        return view;
    }

    private View rule(int color, float points) {
        View line = new View(context);
        line.setBackgroundColor(color);
        line.setMinimumHeight(Math.max(1, Math.round(points * px)));
        line.setLayoutParams(new LinearLayout.LayoutParams(-1, Math.max(1, Math.round(points * px))));
        return line;
    }

    private LinearLayout column() {
        LinearLayout column = new LinearLayout(context);
        column.setOrientation(LinearLayout.VERTICAL);
        return column;
    }

    private LinearLayout row() {
        LinearLayout row = new LinearLayout(context);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setBaselineAligned(false);
        return row;
    }

    private int pt(float points) {
        return Math.round(points * px);
    }

    private static LinearLayout.LayoutParams wide() {
        return new LinearLayout.LayoutParams(-1, -2);
    }

    private LinearLayout.LayoutParams margins(LinearLayout.LayoutParams params, float left, float top, float right,
                                              float bottom) {
        params.setMargins(pt(left), pt(top), pt(right), pt(bottom));
        return params;
    }
}
