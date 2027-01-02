package com.books.xp3;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.text.Layout;
import android.text.StaticLayout;
import android.text.TextPaint;
import android.text.TextUtils;
import android.view.View;

import com.books.xp3.book.Callout;
import com.books.xp3.book.Word;

import java.util.List;

/**
 * The page: the book's text, edge to edge on black, with only how far
 * through the book it is, small and grey in the bottom corner.
 *
 * OK brings up the controls Books shows when the page is tapped, drawn over
 * the text rather than pushing it about: the chapter's name at the top, and
 * at the bottom how far through the chapter and the book the page is.
 *
 * With the word cursor on, one word is set in black on Books' orange, and
 * OK brings up its gloss instead, in a bubble that points at the word. The
 * rest of the page is dimmed behind it.
 */
final class PageView extends View {

    interface SizeListener {
        void onPageSize(int width, int height);
    }

    /** The gloss bubble's measures, in dp: the room around its text, and around it. */
    private static final int PAD = 14;
    private static final int PAD_TOP = 9;
    private static final int PAD_BOTTOM = 10;
    private static final int MARGIN = 7;
    private static final int RADIUS = 13;
    /** From the word to the bubble; the tip stands in it. */
    private static final int GAP = 9;
    private static final int TIP_INSET = 17;
    /** The sizes a gloss is set in: smaller as it gets longer. */
    private static final int[] GLOSS_SIZES = {16, 14, 12};

    private final TextPaint label = new TextPaint(Paint.ANTI_ALIAS_FLAG | Paint.SUBPIXEL_TEXT_FLAG);
    private final Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Typeface regular;
    private final Typeface bold;
    private SizeListener sizeListener;

    private Pages pages;
    private int page;
    private int textColor;
    private int dimColor;
    private String message;

    /** The word the cursor is on, or null; and where it is on the page. */
    private Word word;
    private List<RectF> boxes;
    /** The word's gloss, set, and the bubble it is in, while that is up; else null. */
    private StaticLayout gloss;
    private Callout bubble;

    private boolean chrome;
    private String chapter = "";
    private String detail = "";
    private String percent = "";
    private float progress;
    private int accent;
    private int behindColor;
    private int bubbleFill;
    private int track;
    private int noticeFill;
    private String notice;
    private final Runnable clearNotice = () -> {
        notice = null;
        invalidate();
    };

    PageView(Context context) {
        super(context);
        regular = Fonts.ui(context.getAssets(), false);
        bold = Fonts.ui(context.getAssets(), true);
        accent = getResources().getColor(R.color.accent);
        track = getResources().getColor(R.color.separator);
        behindColor = getResources().getColor(R.color.text_behind);
        bubbleFill = getResources().getColor(R.color.bubble);
        noticeFill = getResources().getColor(R.color.surface_raised);
        setBackgroundColor(getResources().getColor(R.color.page));
    }

    void setSizeListener(SizeListener listener) {
        sizeListener = listener;
    }

    void setColors(int text, int dim) {
        textColor = text;
        dimColor = dim;
        invalidate();
    }

    void showPage(Pages pages, int page) {
        this.pages = pages;
        this.page = page;
        this.word = null;
        this.bubble = null;
        this.message = null;
        invalidate();
    }

    /** A line in the middle of an empty page: "Opening..." or what went wrong. */
    void showMessage(String message) {
        this.pages = null;
        this.message = message;
        invalidate();
    }

    /** Highlights `word`, one of the page's, or nothing for null. Puts away its gloss. */
    void setWord(Word word) {
        this.word = pages == null ? null : word;
        boxes = this.word == null ? null : pages.boxes(page, word);
        bubble = null;
        invalidate();
    }

    /** Shows the gloss for the highlighted word. */
    void showGloss() {
        if (word == null) return;
        RectF first = boxes.get(0);
        RectF last = boxes.get(boxes.size() - 1);
        float most = Callout.room(first.top, last.bottom, getHeight(), dp(GAP), dp(MARGIN)) - dp(PAD_TOP + PAD_BOTTOM);
        gloss = setGloss(word.gloss, getWidth() - 2 * dp(MARGIN + PAD), most);
        float wide = 0;
        for (int i = 0; i < gloss.getLineCount(); i++) wide = Math.max(wide, gloss.getLineWidth(i));
        bubble = Callout.place(
            new float[] {first.left, first.top, first.right, first.bottom},
            new float[] {last.left, last.top, last.right, last.bottom},
            (float) Math.ceil(wide) + 2 * dp(PAD), gloss.getHeight() + dp(PAD_TOP + PAD_BOTTOM),
            getWidth(), getHeight(), dp(GAP), dp(MARGIN), dp(TIP_INSET));
        invalidate();
    }

    void hideGloss() {
        bubble = null;
        invalidate();
    }

    boolean glossShown() {
        return bubble != null;
    }

    void setChrome(boolean visible) {
        chrome = visible;
        invalidate();
    }

    boolean chrome() {
        return chrome;
    }

    void setStatus(String chapter, String detail, String percent, float progress) {
        this.chapter = chapter == null ? "" : chapter;
        this.detail = detail == null ? "" : detail;
        this.percent = percent == null ? "" : percent;
        this.progress = progress;
        if (chrome) invalidate();
    }

    /** A short notice over the page, gone after a moment: "Night Shift on". */
    void flash(String text) {
        notice = text;
        removeCallbacks(clearNotice);
        postDelayed(clearNotice, 1600);
        invalidate();
    }

    @Override
    protected void onSizeChanged(int w, int h, int oldw, int oldh) {
        super.onSizeChanged(w, h, oldw, oldh);
        if (sizeListener != null && w > 0 && h > 0) sizeListener.onPageSize(w, h);
    }

    @Override
    protected void onDraw(Canvas canvas) {
        int width = getWidth();
        int height = getHeight();
        if (pages != null) {
            pages.draw(canvas, page, bubble == null ? textColor : behindColor, dimColor);
            if (bubble != null) clearBehind(canvas, width);
            if (word != null) drawWord(canvas);
            if (bubble == null || bubble.bottom < height - Pages.BOTTOM) drawPercent(canvas, width, height);
        } else if (message != null) {
            label.setTypeface(regular);
            label.setTextSize(dp(13));
            label.setColor(dimColor);
            label.setTextAlign(Paint.Align.CENTER);
            canvas.drawText(ellipsize(message, width - dp(20)), width / 2f, height / 2f, label);
            label.setTextAlign(Paint.Align.LEFT);
        }
        if (bubble != null) drawGloss(canvas);
        if (chrome) drawChrome(canvas, width, height);
        if (notice != null) drawNotice(canvas, width, height);
    }

    /** The word under the cursor, in black on orange. */
    private void drawWord(Canvas canvas) {
        fill.setShader(null);
        for (RectF box : boxes) {
            fill.setColor(accent);
            canvas.drawRoundRect(box, dp(3), dp(3), fill);
            canvas.save();
            canvas.clipRect(box);
            pages.draw(canvas, page, 0xFF000000, 0xFF000000);
            canvas.restore();
        }
    }

    /**
     * The gloss in the largest size that keeps it to three lines, else the
     * largest that fits `height`, its lines much of a length; cut short only
     * if it is too long for the smallest.
     */
    private StaticLayout setGloss(String text, int width, float height) {
        TextPaint paint = new TextPaint(label);
        paint.setTypeface(regular);
        paint.setColor(getResources().getColor(text == null ? R.color.label_bubble_dim : R.color.label));
        if (text == null) text = "No gloss";
        StaticLayout out = null;
        for (int size : GLOSS_SIZES) {
            paint.setTextSize(dp(size));
            out = glossLines(text, paint, width, Integer.MAX_VALUE);
            boolean fits = out.getHeight() <= height;
            if (fits && (out.getLineCount() <= 3 || size != GLOSS_SIZES[0])) return out;
        }
        int lines = Math.max(1, (int) (height * out.getLineCount() / out.getHeight()));
        return glossLines(text, paint, width, lines);
    }

    private StaticLayout glossLines(String text, TextPaint paint, int width, int most) {
        // The layout keeps the paint it is given, so each has its own.
        return StaticLayout.Builder.obtain(text, 0, text.length(), new TextPaint(paint), width)
            .setAlignment(Layout.Alignment.ALIGN_NORMAL)
            .setIncludePad(false)
            .setLineSpacing(dp(2), 1f)
            .setBreakStrategy(most == Integer.MAX_VALUE ? Layout.BREAK_STRATEGY_BALANCED : Layout.BREAK_STRATEGY_SIMPLE)
            .setMaxLines(most)
            .setEllipsize(TextUtils.TruncateAt.END)
            .build();
    }

    /**
     * Takes away the lines the bubble touches, as far as it is wide and
     * fading out beside it: whole ones, so none shows sliced along its edge.
     */
    private void clearBehind(Canvas canvas, int width) {
        float top = bubble.below ? boxes.get(boxes.size() - 1).bottom : pages.lineEdge(page, bubble.top - dp(2), false);
        float bottom = bubble.below ? pages.lineEdge(page, bubble.bottom + dp(2), true) : boxes.get(0).top;
        int fade = dp(10);
        int stub = dp(22);
        float left = bubble.left - dp(2);
        float right = bubble.right + dp(2);
        // A letter or two left beside it would only be litter.
        if (left - fade < pages.left + stub) left = 0;
        if (right + fade > width - pages.left - stub) right = width;
        int black = 0xFF000000;
        fill.setShader(null);
        fill.setColor(black);
        canvas.drawRect(left, top, right, bottom, fill);
        if (left > 0) {
            fill.setShader(new LinearGradient(left - fade, 0, left, 0, 0x00000000, black, Shader.TileMode.CLAMP));
            canvas.drawRect(left - fade, top, left, bottom, fill);
        }
        if (right < width) {
            fill.setShader(new LinearGradient(right, 0, right + fade, 0, black, 0x00000000, Shader.TileMode.CLAMP));
            canvas.drawRect(right, top, right + fade, bottom, fill);
        }
        fill.setShader(null);
    }

    /** The gloss in its bubble, whose tip stops just short of the word. */
    private void drawGloss(Canvas canvas) {
        fill.setShader(null);
        fill.setColor(bubbleFill);
        canvas.drawRoundRect(new RectF(bubble.left, bubble.top, bubble.right, bubble.bottom), dp(RADIUS), dp(RADIUS), fill);
        // Drawn pointing up from the bubble's edge, and turned over to point down.
        Path tip = new Path();
        tip.moveTo(-dp(9), dp(1));
        tip.lineTo(-dp(9), 0);
        tip.cubicTo(-dp(5), 0, -dp(3), -dp(6), 0, -dp(7));
        tip.cubicTo(dp(3), -dp(6), dp(5), 0, dp(9), 0);
        tip.lineTo(dp(9), dp(1));
        tip.close();
        canvas.save();
        canvas.translate(bubble.tip, bubble.below ? bubble.top : bubble.bottom);
        if (!bubble.below) canvas.scale(1, -1);
        canvas.drawPath(tip, fill);
        canvas.restore();
        canvas.save();
        canvas.translate(bubble.left + dp(PAD), bubble.top + dp(PAD_TOP));
        gloss.draw(canvas);
        canvas.restore();
    }

    /** How far through the book the page is, small and grey in the bottom margin. */
    private void drawPercent(Canvas canvas, int width, int height) {
        if (percent.length() == 0) return;
        label.setTypeface(regular);
        label.setTextSize(dp(10));
        label.setColor(dimColor);
        label.setTextAlign(Paint.Align.RIGHT);
        canvas.drawText(percent, width - pages.left, height - dp(5), label);
        label.setTextAlign(Paint.Align.LEFT);
    }

    private void drawNotice(Canvas canvas, int width, int height) {
        label.setTypeface(bold);
        label.setTextSize(dp(12));
        String text = ellipsize(notice, width - dp(40));
        float w = label.measureText(text) + dp(24);
        float top = height - dp(64);
        fill.setShader(null);
        fill.setColor(noticeFill);
        RectF box = new RectF((width - w) / 2, top, (width + w) / 2, top + dp(28));
        canvas.drawRoundRect(box, dp(14), dp(14), fill);
        label.setColor(textColor);
        label.setTextAlign(Paint.Align.CENTER);
        canvas.drawText(text, width / 2f, top + dp(18), label);
        label.setTextAlign(Paint.Align.LEFT);
    }

    private void drawChrome(Canvas canvas, int width, int height) {
        int bar = dp(24);
        int fade = dp(14);
        int black = 0xFF000000;

        // Top: the chapter, over a band that fades into the page.
        fill.setShader(null);
        fill.setColor(black);
        canvas.drawRect(0, 0, width, bar, fill);
        fill.setShader(new LinearGradient(0, bar, 0, bar + fade, black, 0x00000000, Shader.TileMode.CLAMP));
        canvas.drawRect(0, bar, width, bar + fade, fill);

        label.setTypeface(bold);
        label.setTextSize(dp(11));
        label.setColor(textColor);
        label.setTextAlign(Paint.Align.CENTER);
        canvas.drawText(ellipsize(chapter, width - dp(24)), width / 2f, dp(16), label);

        // Bottom: progress through the book, then pages left in the chapter.
        int bottomBar = dp(30);
        fill.setShader(new LinearGradient(0, height - bottomBar - fade, 0, height - bottomBar, 0x00000000, black,
            Shader.TileMode.CLAMP));
        canvas.drawRect(0, height - bottomBar - fade, width, height - bottomBar, fill);
        fill.setShader(null);
        fill.setColor(black);
        canvas.drawRect(0, height - bottomBar, width, height, fill);

        int lineY = height - bottomBar + dp(6);
        int left = dp(12);
        int right = width - dp(12);
        fill.setColor(track);
        canvas.drawRect(left, lineY, right, lineY + dp(2), fill);
        fill.setColor(accent);
        float at = left + (right - left) * Math.max(0f, Math.min(1f, progress));
        canvas.drawRect(left, lineY, at, lineY + dp(2), fill);
        canvas.drawCircle(at, lineY + dp(1), dp(3), fill);

        label.setTypeface(regular);
        label.setTextSize(dp(10));
        label.setColor(dimColor);
        float baseline = height - dp(7);
        label.setTextAlign(Paint.Align.LEFT);
        float percentWidth = label.measureText(percent);
        canvas.drawText(ellipsize(detail, right - left - percentWidth - dp(8)), left, baseline, label);
        label.setTextAlign(Paint.Align.RIGHT);
        canvas.drawText(percent, right, baseline, label);
        label.setTextAlign(Paint.Align.LEFT);
    }

    private String ellipsize(String value, float width) {
        return TextUtils.ellipsize(value, label, Math.max(0, width), TextUtils.TruncateAt.END).toString();
    }

    private int dp(float value) {
        return Math.round(value * getResources().getDisplayMetrics().density);
    }
}
