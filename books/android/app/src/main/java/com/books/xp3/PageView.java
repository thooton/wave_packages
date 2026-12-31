package com.books.xp3;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.text.Layout;
import android.text.StaticLayout;
import android.text.TextPaint;
import android.text.TextUtils;
import android.view.View;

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
 * OK brings up its gloss instead, on a card clear of the word.
 */
final class PageView extends View {

    interface SizeListener {
        void onPageSize(int width, int height);
    }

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
    /** The gloss card's word and what it means, while it is up; the meaning is null if there is none. */
    private boolean card;
    private String term;
    private String gloss;

    private boolean chrome;
    private String chapter = "";
    private String detail = "";
    private String percent = "";
    private float progress;
    private int accent;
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
        this.card = false;
        this.message = null;
        invalidate();
    }

    /** A line in the middle of an empty page: "Opening..." or what went wrong. */
    void showMessage(String message) {
        this.pages = null;
        this.message = message;
        invalidate();
    }

    /** Highlights `word`, one of the page's, or nothing for null. Puts away the gloss card. */
    void setWord(Word word) {
        this.word = pages == null ? null : word;
        boxes = this.word == null ? null : pages.boxes(page, word);
        card = false;
        invalidate();
    }

    /** Shows the gloss card for the highlighted word. */
    void showGloss() {
        if (word == null) return;
        term = pages.section.text.substring(word.start, word.end).replace("\u00AD", "").replace('\n', ' ');
        gloss = word.gloss;
        card = true;
        invalidate();
    }

    void hideGloss() {
        card = false;
        invalidate();
    }

    boolean glossShown() {
        return card;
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
            pages.draw(canvas, page, textColor, dimColor);
            if (word != null) drawWord(canvas);
            drawPercent(canvas, width, height);
        } else if (message != null) {
            label.setTypeface(regular);
            label.setTextSize(dp(13));
            label.setColor(dimColor);
            label.setTextAlign(Paint.Align.CENTER);
            canvas.drawText(ellipsize(message, width - dp(20)), width / 2f, height / 2f, label);
            label.setTextAlign(Paint.Align.LEFT);
        }
        if (card) drawGloss(canvas, width, height);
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

    /** The word and its gloss, on a card at the foot of the page, or at its head if the word is down there. */
    private void drawGloss(Canvas canvas, int width, int height) {
        int margin = dp(8);
        int pad = dp(12);
        int room = width - 2 * (margin + pad);
        TextPaint small = new TextPaint(label);
        small.setTypeface(bold);
        small.setTextSize(dp(14));
        small.setColor(accent);
        StaticLayout head = lines(term, small, room, 3);
        TextPaint large = new TextPaint(label);
        large.setTypeface(regular);
        large.setTextSize(dp(16));
        large.setColor(gloss == null ? dimColor : textColor);
        int limit = Math.max(2, (height / 2 - head.getHeight()) / dp(20));
        StaticLayout body = lines(gloss == null ? "No gloss" : gloss, large, room, limit);

        int tall = head.getHeight() + body.getHeight() + dp(4) + 2 * dp(10);
        RectF last = boxes.get(boxes.size() - 1);
        boolean foot = last.bottom + dp(4) < height - margin - tall;
        float y = foot ? height - margin - tall : margin;
        RectF box = new RectF(margin, y, width - margin, y + tall);
        // An edge of the page's own black, so the card stands off the text.
        fill.setShader(null);
        fill.setColor(0xFF000000);
        canvas.drawRect(0, foot ? y - dp(4) : 0, width, foot ? height : box.bottom + dp(4), fill);
        fill.setColor(track);
        canvas.drawRoundRect(box, dp(10), dp(10), fill);
        fill.setColor(noticeFill);
        box.inset(1, 1);
        canvas.drawRoundRect(box, dp(9), dp(9), fill);
        canvas.save();
        canvas.translate(margin + pad, y + dp(10));
        head.draw(canvas);
        canvas.translate(0, head.getHeight() + dp(4));
        body.draw(canvas);
        canvas.restore();
    }

    private static StaticLayout lines(String text, TextPaint paint, int width, int most) {
        return StaticLayout.Builder.obtain(text, 0, text.length(), paint, width)
            .setAlignment(Layout.Alignment.ALIGN_NORMAL)
            .setIncludePad(false)
            .setMaxLines(most)
            .setEllipsize(TextUtils.TruncateAt.END)
            .build();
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
