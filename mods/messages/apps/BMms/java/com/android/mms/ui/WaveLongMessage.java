package com.android.mms.ui;

import android.app.AlertDialog;
import android.app.Dialog;
import android.content.Context;
import android.graphics.Color;
import android.graphics.Typeface;
import android.net.Uri;
import android.text.SpannableString;
import android.text.SpannableStringBuilder;
import android.text.Spanned;
import android.text.TextUtils;
import android.text.style.StyleSpan;
import android.text.style.URLSpan;
import android.text.util.Linkify;
import android.util.Log;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.regex.Matcher;

/**
 * PERF(long message): an exceptionally long body shows a preview in its bubble; selecting the
 * message opens the whole text in a paged reader. Normal messages are unchanged. See
 * docs/fixes/long-message/README.md and {@link WaveLongText}.
 */
public final class WaveLongMessage {
    private static final String TAG = "WaveLongMessage";
    private static final int ID_TEXT_TOP = 0x7f0f00d3;
    private static final int ID_TEXT_BOTTOM = 0x7f0f00d5;

    private WaveLongMessage() {}

    /**
     * The text a message row's TextView should display for {@code text}: a preview when the body
     * is long, else null (show it as is).
     */
    static CharSequence preview(Context ctx, CharSequence text) {
        if (text == null || text.length() < WaveLongText.LONG_ROWS) return null;
        int sp = WaveMessageUi.bodyTextSp(ctx);
        if (!WaveLongText.isLong(text, WaveLongText.cols(WaveLongText.BUBBLE_COLS, sp))) return null;
        int end = WaveLongText.previewEnd(text, WaveLongText.cols(WaveLongText.BUBBLE_COLS, sp));
        SpannableStringBuilder b = new SpannableStringBuilder(text, 0, end);
        b.append("\u2026\n");
        int start = b.length();
        b.append("Read full message");
        // Keep all links in the reader, not in a preview that may cut a link in two.
        for (URLSpan span : b.getSpans(0, end, URLSpan.class)) b.removeSpan(span);
        b.setSpan(new StyleSpan(Typeface.BOLD), start, b.length(), Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
        return b;
    }

    static boolean isBodyView(int id) {
        return id == ID_TEXT_TOP || id == ID_TEXT_BOTTOM;
    }

    /** The whole body of a row TextView, also when it shows a preview. */
    public static CharSequence fullText(TextView tv) {
        if (tv == null) return null;
        if (tv instanceof WaveComposePerf.RowTextView) {
            CharSequence full = ((WaveComposePerf.RowTextView) tv).waveFullText();
            if (full != null) return full;
        }
        return tv.getText();
    }

    /**
     * MessageListItem.onMessageListItemClick(): open the reader for a previewed body. A failed
     * outgoing message keeps the stock resend behavior.
     */
    public static boolean onItemClick(MessageListItem row) {
        try {
            if (row == null) return false;
            MessageItem mi = row.getMessageItem();
            if (mi == null) return false;
            if (mi.isOutgoingMessage() && mi.isFailedMessage()) return false;
            CharSequence full = previewedText(row.getBodyTextView());
            if (full == null) full = previewedText(row.findViewById(ID_TEXT_TOP));
            if (full == null) full = previewedText(row.findViewById(ID_TEXT_BOTTOM));
            if (full == null) return false;
            show(row.getContext(), full.toString());
            return true;
        } catch (Throwable t) {
            Log.w(TAG, "onItemClick", t);
            return false;
        }
    }

    private static CharSequence previewedText(View v) {
        if (!(v instanceof WaveComposePerf.RowTextView) || v.getVisibility() != View.VISIBLE) return null;
        return ((WaveComposePerf.RowTextView) v).waveFullText();
    }

    /** Full-screen reader: one page at a time, d-pad up/down scroll, left/right turn pages. */
    static void show(final Context ctx, final String text) {
        final int sp = WaveMessageUi.bodyTextSp(ctx);
        final List<int[]> pages = WaveLongText.pages(text, WaveLongText.cols(WaveLongText.READER_COLS, sp));
        final float density = ctx.getResources().getDisplayMetrics().density;
        int pad = Math.round(8 * density);

        final Dialog d = new Dialog(ctx, android.R.style.Theme_DeviceDefault_Light_NoActionBar);
        d.requestWindowFeature(Window.FEATURE_NO_TITLE);

        LinearLayout root = new LinearLayout(ctx);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setBackgroundColor(Color.WHITE);

        LinearLayout bar = new LinearLayout(ctx);
        bar.setOrientation(LinearLayout.HORIZONTAL);
        bar.setGravity(Gravity.CENTER_VERTICAL);
        bar.setBackgroundColor(WaveMessageUi.accentColor());
        bar.setPadding(pad, Math.round(6 * density), pad, Math.round(6 * density));
        TextView title = new TextView(ctx);
        title.setText("Full message");
        title.setTextColor(Color.WHITE);
        title.setTextSize(TypedValue.COMPLEX_UNIT_SP, 16);
        title.setTypeface(Typeface.DEFAULT_BOLD);
        title.setSingleLine(true);
        bar.addView(title, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        final TextView pageLabel = new TextView(ctx);
        pageLabel.setTextColor(Color.WHITE);
        pageLabel.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13);
        bar.addView(pageLabel);
        root.addView(bar, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        final ScrollView scroll = new ScrollView(ctx);
        scroll.setFocusable(true);
        scroll.setFocusableInTouchMode(true);
        scroll.setFillViewport(true);
        final TextView body = new TextView(ctx);
        body.setTextColor(0xFF1C1C1E);
        body.setLinkTextColor(WaveMessageUi.accentColor());
        body.setTextSize(TypedValue.COMPLEX_UNIT_SP, sp);
        body.setPadding(pad, pad, pad, pad);
        scroll.addView(body, new ViewGroup.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        root.addView(scroll, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));

        final TextView hint = new TextView(ctx);
        hint.setTextColor(0xFF636366);
        hint.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12);
        hint.setGravity(Gravity.CENTER);
        hint.setBackgroundColor(0xFFF2F2F7);
        hint.setPadding(pad, Math.round(3 * density), pad, Math.round(3 * density));
        root.addView(hint, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        final int[] current = {-1};
        final class Pager {
            void go(int index, final boolean atEnd) {
                if (index < 0 || index >= pages.size() || index == current[0]) return;
                current[0] = index;
                int[] p = pages.get(index);
                body.setText(linkify(text, p[0], p[1]));
                pageLabel.setText(pages.size() > 1 ? (index + 1) + " of " + pages.size() : "");
                StringBuilder h = new StringBuilder();
                if (pages.size() > 1) h.append("\u25C0 \u25B6 Pages");
                if (body.getUrls().length > 0) {
                    if (h.length() > 0) h.append("   ");
                    h.append("OK Links");
                }
                hint.setText(h);
                hint.setVisibility(h.length() > 0 ? View.VISIBLE : View.GONE);
                scroll.post(new Runnable() {
                    @Override public void run() {
                        if (atEnd) {
                            scroll.fullScroll(View.FOCUS_DOWN);
                        } else {
                            scroll.scrollTo(0, 0);
                        }
                        scroll.requestFocus();
                    }
                });
            }
        }
        final Pager pager = new Pager();
        pager.go(0, false);

        d.setOnKeyListener(new android.content.DialogInterface.OnKeyListener() {
            @Override public boolean onKey(android.content.DialogInterface di, int keyCode, KeyEvent e) {
                boolean down = e.getAction() == KeyEvent.ACTION_DOWN;
                int page = current[0];
                switch (keyCode) {
                    case KeyEvent.KEYCODE_DPAD_LEFT:
                        if (down) pager.go(page - 1, false);
                        return true;
                    case KeyEvent.KEYCODE_DPAD_RIGHT:
                        if (down) pager.go(page + 1, false);
                        return true;
                    case KeyEvent.KEYCODE_DPAD_DOWN:
                        if (down && !scroll.canScrollVertically(1) && page + 1 < pages.size()) {
                            pager.go(page + 1, false);
                            return true;
                        }
                        return false;
                    case KeyEvent.KEYCODE_DPAD_UP:
                        if (down && !scroll.canScrollVertically(-1) && page > 0) {
                            pager.go(page - 1, true);
                            return true;
                        }
                        return false;
                    case KeyEvent.KEYCODE_DPAD_CENTER:
                    case KeyEvent.KEYCODE_ENTER:
                        if (down && e.getRepeatCount() == 0) showLinks(ctx, body);
                        return true;
                    default:
                        return false;
                }
            }
        });
        d.setContentView(root);
        d.setCanceledOnTouchOutside(false);
        d.show();
    }

    /** Web, e-mail and phone links as in the conversation, plus the same street-address links. */
    private static CharSequence linkify(String text, int start, int end) {
        String page = text.substring(start, end);
        SpannableString s = new SpannableString(page);
        Linkify.addLinks(s, Linkify.WEB_URLS | Linkify.EMAIL_ADDRESSES | Linkify.PHONE_NUMBERS);
        Matcher m = WaveStreetAddress.matches(page);
        if (m != null) {
            while (m.find()) {
                if (s.getSpans(m.start(), m.end(), URLSpan.class).length != 0) continue;
                s.setSpan(new URLSpan("geo:0,0?q=" + Uri.encode(m.group())), m.start(), m.end(),
                        Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
            }
        }
        // A single token longer than a page must be split. Don't open a partial URL (including
        // something link-like found inside the fragment); the full text remains copyable.
        int validStart = WaveLongText.splitsWord(text, start) ? WaveLongText.firstBoundary(page) : 0;
        int validEnd = WaveLongText.splitsWord(text, end) ? WaveLongText.lastBoundary(page) : page.length();
        for (URLSpan span : s.getSpans(0, s.length(), URLSpan.class)) {
            if (s.getSpanStart(span) < validStart || s.getSpanEnd(span) > validEnd) s.removeSpan(span);
        }
        return s;
    }

    /** The links on the current page, in order; choosing one opens it like a tapped link. */
    private static void showLinks(Context ctx, final TextView body) {
        URLSpan[] spans = body.getUrls();
        if (spans.length == 0) return;
        Spanned text = body.getText() instanceof Spanned ? (Spanned) body.getText() : null;
        if (text != null) {
            java.util.Arrays.sort(spans, (a, b) -> text.getSpanStart(a) - text.getSpanStart(b));
        }
        final Map<String, URLSpan> unique = new LinkedHashMap<>();
        for (URLSpan span : spans) {
            String url = span.getURL();
            if (TextUtils.isEmpty(url) || unique.containsKey(url)) continue;
            unique.put(url, span);
        }
        final List<URLSpan> list = new ArrayList<>(unique.values());
        String[] labels = new String[list.size()];
        for (int i = 0; i < labels.length; i++) labels[i] = label(list.get(i).getURL());
        new AlertDialog.Builder(ctx)
                .setTitle("Links")
                .setItems(labels, (dialog, which) -> {
                    try {
                        list.get(which).onClick(body);
                    } catch (Throwable t) {
                        Log.w(TAG, "open link", t);
                    }
                })
                .show();
    }

    static String label(String url) {
        if (url.startsWith("tel:")) return url.substring(4);
        if (url.startsWith("mailto:")) return url.substring(7);
        if (url.startsWith("geo:0,0?q=")) return Uri.decode(url.substring(10));
        return url;
    }
}
