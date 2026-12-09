package com.print.xp3;

import android.content.Context;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.io.File;

/**
 * Preview (screen 05): the page as it will print, its paper size and a page
 * counter, a line saying where and how it will print, then Settings and
 * Print, with Print focused so OK prints. Left and Right turn pages from
 * the ends of the button row, or wherever the preview has the focus.
 */
final class PreviewScreen extends Screen {

    private final File file;
    private final Store.Print from;
    private final Pages.Preview preview;
    private Draft draft;

    private FrameLayout frame;
    private FrameLayout area;
    private ImageView pageView;
    private TextView pageStatus;
    private TextView sizeChip;
    private TextView counter;
    private View left;
    private View right;
    private TextView summaryName;
    private TextView summaryRest;
    /** "60 pages, may take several minutes", under the summary, when that many will print. */
    private TextView slow;
    private TextView settings;
    private TextView print;
    private int requestedPage = -1;
    private int requestedWidth;
    private int requestedHeight;

    /** `from` is a past print whose settings to start with (Recent, Print again), or null. */
    PreviewScreen(File file, Store.Print from) {
        this.file = file;
        this.from = from;
        preview = new Pages.Preview(file);
    }

    @Override
    View build() {
        Context c = app;
        frame = new FrameLayout(c);
        frame.setBackgroundColor(Look.WHITE);
        View loading = Parts.status(c, null, 0, "Opening…", null, null, null, 60);
        frame.addView(loading);
        preview.count(this::opened);
        return Parts.page(c, Parts.nav(c, Library.title(file), true, null), frame);
    }

    @Override
    View first() {
        return print;
    }

    private void opened(int pages) {
        Context c = app;
        frame.removeAllViews();
        if (pages == Pages.LOCKED || pages <= 0) {
            boolean locked = pages == Pages.LOCKED;
            TextView back = Parts.button(c, "Back to files", Parts.PRIMARY, () -> app.close());
            frame.addView(Parts.status(c, Parts.badge(c, locked ? R.drawable.ic_lock : R.drawable.ic_alert, 0xFFFFF1D6, Look.WARN), 56,
                "Can't open this file",
                locked ? "This PDF is protected with a password, which this phone's PDF reader can't open."
                    : "The PDF may be damaged or incomplete. Try downloading it again.",
                null, Parts.buttons(c, back), 34));
            back.requestFocus();
            return;
        }
        Store store = Store.get(app);
        Printer printer = store.current();
        Options options;
        if (from != null) {
            Printer before = store.printer(from.printer);
            if (before != null) printer = before;
            options = Store.copy(from.options);
            options.from = Math.min(Math.max(1, options.from), pages);
            options.to = Math.min(Math.max(options.from, options.to), pages);
            Choices.fit(options, printer);
        } else {
            options = store.defaults(printer, pages);
        }
        draft = new Draft(file, pages, printer, options);
        frame.addView(layout(c));
        refresh();
        print.requestFocus();
    }

    private View layout(Context c) {
        LinearLayout column = Parts.column(c);
        area = new FrameLayout(c);
        area.setBackgroundColor(Look.PREVIEW);
        area.setFocusable(true);
        area.setDefaultFocusHighlightEnabled(false);
        pageView = new ImageView(c);
        pageView.setScaleType(ImageView.ScaleType.FIT_CENTER);
        pageView.setElevation(Look.dp(c, 2));
        pageView.setBackgroundColor(Look.WHITE);
        area.addView(pageView, new FrameLayout.LayoutParams(Parts.WRAP, Parts.WRAP, Gravity.CENTER));
        pageStatus = Look.line(c, "Rendering page…", 12, Look.SEMIBOLD, Look.INK);
        area.addView(pageStatus, new FrameLayout.LayoutParams(Parts.WRAP, Parts.WRAP, Gravity.CENTER));
        // An async count can add this view to an already attached frame. View.post is
        // not a layout barrier; arrange the first draw when the area has its bounds.
        area.addOnLayoutChangeListener((v, l, t, r, b, ol, ot, or, ob) -> draw());
        sizeChip = Look.line(c, "", 9, Look.SEMIBOLD, Look.BLUE);
        sizeChip.setBackground(Look.rounded(Look.WHITE, 3, c));
        sizeChip.setPadding(Look.dp(c, 5), Look.dp(c, 2), Look.dp(c, 5), Look.dp(c, 2));
        FrameLayout.LayoutParams chipAt = new FrameLayout.LayoutParams(Parts.WRAP, Parts.WRAP, Gravity.RIGHT | Gravity.TOP);
        chipAt.setMargins(0, Look.dp(c, 6), Look.dp(c, 6), 0);
        area.addView(sizeChip, chipAt);
        left = arrow(c, R.drawable.ic_chev_left);
        right = arrow(c, R.drawable.ic_chev_right);
        FrameLayout.LayoutParams leftAt = new FrameLayout.LayoutParams(Look.dp(c, 20), Look.dp(c, 20), Gravity.LEFT | Gravity.CENTER_VERTICAL);
        leftAt.leftMargin = Look.dp(c, 8);
        area.addView(left, leftAt);
        FrameLayout.LayoutParams rightAt = new FrameLayout.LayoutParams(Look.dp(c, 20), Look.dp(c, 20), Gravity.RIGHT | Gravity.CENTER_VERTICAL);
        rightAt.rightMargin = Look.dp(c, 8);
        area.addView(right, rightAt);
        counter = Look.line(c, "", 9, Look.SEMIBOLD, Look.WHITE);
        counter.setBackground(Look.rounded(0xBF1A1C22, 9, c));
        counter.setPadding(Look.dp(c, 7), Look.dp(c, 2), Look.dp(c, 7), Look.dp(c, 2));
        FrameLayout.LayoutParams counterAt = new FrameLayout.LayoutParams(Parts.WRAP, Parts.WRAP, Gravity.BOTTOM | Gravity.CENTER_HORIZONTAL);
        counterAt.bottomMargin = Look.dp(c, 6);
        area.addView(counter, counterAt);
        column.addView(area, new LinearLayout.LayoutParams(Parts.FILL, 0, 1));

        column.addView(Parts.rule(c), Parts.line(Parts.FILL, 1));
        LinearLayout foot = Parts.column(c);
        foot.setPadding(0, Look.dp(c, 8), 0, Look.dp(c, 6));
        LinearLayout summary = Parts.row(c);
        summary.setPadding(Look.dp(c, 12), 0, Look.dp(c, 12), Look.dp(c, 5));
        summary.addView(Parts.image(c, R.drawable.ic_printer, Look.MUTE, 11));
        summaryName = Look.line(c, "", 10, Look.SEMIBOLD, Look.INK);
        LinearLayout.LayoutParams nameAt = Parts.line(Parts.WRAP, Parts.WRAP);
        nameAt.leftMargin = Look.dp(c, 5);
        summary.addView(summaryName, nameAt);
        summaryName.setMaxWidth(Look.dp(c, 110));
        summaryRest = Look.line(c, "", 10, Look.REGULAR, Look.MUTE);
        summary.addView(summaryRest, Parts.weighted());
        foot.addView(summary);
        slow = Look.line(c, "", 10, Look.REGULAR, Look.MUTE);
        slow.setPadding(Look.dp(c, 28), 0, Look.dp(c, 12), Look.dp(c, 5));
        slow.setVisibility(View.GONE);
        foot.addView(slow);
        settings = Parts.button(c, "Settings", Parts.SECONDARY, () -> app.open(new PrintSettingsScreen(draft, this::print)));
        settings.setCompoundDrawablesRelativeWithIntrinsicBounds(scaled(c, R.drawable.ic_gear, 13), null, null, null);
        settings.setCompoundDrawablePadding(Look.dp(c, 5));
        print = Parts.button(c, "Print", Parts.PRIMARY, this::print);
        foot.addView(Parts.pair(c, settings, print));
        column.addView(foot);
        return column;
    }

    private static android.graphics.drawable.Drawable scaled(Context c, int id, float size) {
        android.graphics.drawable.Drawable icon = Look.icon(c, id, Look.INK);
        icon.setBounds(0, 0, Look.dp(c, size), Look.dp(c, size));
        return icon;
    }

    private static View arrow(Context c, int icon) {
        FrameLayout arrow = new FrameLayout(c);
        android.graphics.drawable.GradientDrawable circle = new android.graphics.drawable.GradientDrawable();
        circle.setShape(android.graphics.drawable.GradientDrawable.OVAL);
        circle.setColor(Look.WHITE);
        arrow.setBackground(circle);
        arrow.setElevation(Look.dp(c, 1.5f));
        arrow.addView(Parts.image(c, icon, Look.INK, 12), new FrameLayout.LayoutParams(Look.dp(c, 12), Look.dp(c, 12), Gravity.CENTER));
        return arrow;
    }

    /** Shows the draft as it now stands. */
    private void refresh() {
        if (draft == null) return;
        String media = draft.options.media;
        sizeChip.setText(Media.shown(media) + " " + Media.dimensions(media).replace(" × ", " x "));
        counter.setText("Page " + (draft.page + 1) + " of " + draft.pages);
        left.setAlpha(draft.page > 0 ? 1f : 0.4f);
        right.setAlpha(draft.page < draft.pages - 1 ? 1f : 0.4f);
        if (draft.printer == null) {
            summaryName.setText("No printer chosen");
            summaryRest.setText("");
        } else {
            summaryName.setText(draft.printer.shown());
            summaryRest.setText(" · " + draft.summary());
        }
        // The pages that will print, not the document's: two pages of a long manual are quick.
        int printing = draft.options.to - draft.options.from + 1;
        slow.setText(printing + " pages, may take several minutes");
        slow.setVisibility(draft.printer != null && printing >= 50 ? View.VISIBLE : View.GONE);
        draw();
    }

    private void draw() {
        int w = area.getWidth() - Look.dp(app, 64);
        int h = area.getHeight() - Look.dp(app, 36);
        int page = draft.page;
        if (w <= 0 || h <= 0 || (page == requestedPage && w == requestedWidth && h == requestedHeight)) return;
        requestedPage = page;
        requestedWidth = w;
        requestedHeight = h;
        pageView.setImageDrawable(null);
        pageStatus.setText("Rendering page…");
        pageStatus.setVisibility(View.VISIBLE);
        preview.draw(page, w, h, bitmap -> {
            pageView.setImageBitmap(bitmap);
            pageStatus.setText(bitmap == null ? "Can't show this page" : "");
            pageStatus.setVisibility(bitmap == null ? View.VISIBLE : View.GONE);
        });
    }

    @Override
    void closed() {
        preview.close();
    }

    private void turn(int by) {
        if (draft == null) return;
        int next = Math.max(0, Math.min(draft.pages - 1, draft.page + by));
        if (next == draft.page) return;
        draft.page = next;
        refresh();
    }

    private void print() {
        if (draft.printer == null) {
            app.open(new PrintersScreen(chosen -> {
                draft.use(chosen);
                refresh();
            }));
            return;
        }
        Queue.Entry entry = Queue.add(app, file, draft.title, draft.printer, draft.options, draft.pages);
        app.home();
        app.open(new PrintingScreen(entry));
    }

    @Override
    void shown() {
        refresh();
    }

    @Override
    boolean key(KeyEvent event) {
        if (draft == null) return false;
        int code = event.getKeyCode();
        boolean down = down(event);
        boolean onArea = area.isFocused();
        if (code == KeyEvent.KEYCODE_DPAD_LEFT && (onArea || settings.isFocused())) {
            if (down) turn(-1);
            return true;
        }
        if (code == KeyEvent.KEYCODE_DPAD_RIGHT && (onArea || print.isFocused())) {
            if (down) turn(1);
            return true;
        }
        if (onArea && code == KeyEvent.KEYCODE_DPAD_DOWN) {
            if (down) print.requestFocus();
            return true;
        }
        return false;
    }
}
