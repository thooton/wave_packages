package com.recipes.xp3;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.LayerDrawable;
import android.graphics.drawable.StateListDrawable;
import android.text.SpannableStringBuilder;
import android.text.Spanned;
import android.text.style.AbsoluteSizeSpan;
import android.text.style.ForegroundColorSpan;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.inputmethod.InputMethodManager;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.TextView;

import com.xp3.common.ui.BaseActivity;

import java.io.IOException;
import java.text.NumberFormat;
import java.util.Locale;

/**
 * What the two screens share: Menu on its release, the type, the focus
 * card, stars, and the waiting and failed states.
 */
abstract class Screen extends BaseActivity {

    Look look;

    @Override
    protected void onCreate(android.os.Bundle state) {
        super.onCreate(state);
        look = Look.get(this);
    }

    /** Menu was pressed: show this screen's popup menu, if it has anything in it. */
    abstract void menu();

    @Override
    public boolean onKeyDown(int key, KeyEvent event) {
        if (key == KeyEvent.KEYCODE_MENU) return true;
        return super.onKeyDown(key, event);
    }

    @Override
    public boolean onKeyUp(int key, KeyEvent event) {
        if (key == KeyEvent.KEYCODE_MENU) {
            if (!event.isCanceled()) menu();
            return true;
        }
        return super.onKeyUp(key, event);
    }

    // ---- Type -----------------------------------------------------------------

    final TextView type(CharSequence value, float sp, android.graphics.Typeface face, int colorRes) {
        TextView view = new TextView(this);
        view.setText(value);
        view.setTextSize(TypedValue.COMPLEX_UNIT_SP, sp);
        view.setTypeface(face);
        view.setTextColor(color(colorRes));
        view.setIncludeFontPadding(false);
        return view;
    }

    /** A section label: the slab, in spaced capitals. */
    final TextView label(String value, float sp, int colorRes) {
        TextView view = type(value.toUpperCase(Locale.US), sp, look.slab, colorRes);
        view.setLetterSpacing(0.12f);
        view.setSingleLine(true);
        return view;
    }

    /**
     * Five stars for a rating, as many in ink as it earns (to the nearest
     * whole), the rest faint; then the count, if known, in grey. "" when
     * not rated.
     */
    final CharSequence stars(double rating, int ratings, boolean bracketCount) {
        SpannableStringBuilder out = new SpannableStringBuilder();
        if (!(rating > 0)) return out;
        int full = (int) Math.max(1, Math.min(5, Math.round(rating)));
        out.append("\u2605\u2605\u2605\u2605\u2605");
        out.setSpan(new ForegroundColorSpan(color(R.color.ink)), 0, full, Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
        if (full < 5) out.setSpan(new ForegroundColorSpan(color(R.color.rule)), full, 5, Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
        out.setSpan(new AbsoluteSizeSpan(13, true), 0, 5, Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
        if (ratings > 0) {
            String count = NumberFormat.getIntegerInstance(Locale.US).format(ratings);
            out.append(bracketCount ? " (" + count + ")" : " " + count);
        }
        return out;
    }

    // ---- Focus ----------------------------------------------------------------

    /**
     * Where the d-pad is: the warm tint with a red rule down the left edge;
     * pressed, a deeper tint. Unfocused, `rest` (or nothing).
     */
    final Drawable focusCard(int restColor) {
        LayerDrawable focused = new LayerDrawable(new Drawable[] {
            new ColorDrawable(color(R.color.focus)), new ColorDrawable(color(R.color.red))});
        focused.setLayerGravity(1, Gravity.START | Gravity.FILL_VERTICAL);
        focused.setLayerWidth(1, dp(3));
        StateListDrawable states = new StateListDrawable();
        states.addState(new int[] {android.R.attr.state_pressed}, new ColorDrawable(color(R.color.press_fill)));
        states.addState(new int[] {android.R.attr.state_focused}, focused);
        states.addState(new int[] {android.R.attr.state_selected}, focused);
        states.addState(new int[] {}, new ColorDrawable(restColor));
        return states;
    }

    /** A pill: red with white type; focused, ringed in ink. */
    final TextView pill(String text) {
        TextView button = type(text, Look.FACTS, look.sansBold, R.color.paper);
        button.setGravity(Gravity.CENTER);
        button.setPadding(dp(20), dp(9), dp(20), dp(9));
        button.setFocusable(true);
        button.setClickable(true);
        GradientDrawable plain = new GradientDrawable();
        plain.setColor(color(R.color.red));
        plain.setCornerRadius(dp(20));
        GradientDrawable ring = new GradientDrawable();
        ring.setColor(color(R.color.red));
        ring.setCornerRadius(dp(20));
        ring.setStroke(dp(2), color(R.color.ink));
        StateListDrawable states = new StateListDrawable();
        states.addState(new int[] {android.R.attr.state_focused}, ring);
        states.addState(new int[] {}, plain);
        button.setBackground(states);
        button.setOnKeyListener((view, key, event) -> {
            if (!com.xp3.common.ui.Ui.isOk(key)) return false;
            if (event.getAction() == KeyEvent.ACTION_UP) view.performClick();
            return true;
        });
        return button;
    }

    // ---- States ---------------------------------------------------------------

    /** A small red spinner over a grey word, centred on paper. */
    final View waiting(String text) {
        LinearLayout box = state();
        ProgressBar spinner = new ProgressBar(this);
        spinner.setIndeterminate(true);
        spinner.setIndeterminateTintList(android.content.res.ColorStateList.valueOf(color(R.color.red)));
        box.addView(spinner, new LinearLayout.LayoutParams(dp(28), dp(28)));
        TextView words = type(text, Look.FACTS, look.sans, R.color.grey);
        words.setGravity(Gravity.CENTER);
        words.setMaxLines(3);
        words.setEllipsize(android.text.TextUtils.TruncateAt.END);
        words.setPadding(0, dp(10), 0, 0);
        box.addView(words, wrap());
        return box;
    }

    /** A line in the serif, centred on paper, with `detail` (if any) in grey under it. */
    final LinearLayout message(String title, String detail) {
        LinearLayout box = state();
        TextView head = type(title, Look.STATE, look.serifLight, R.color.ink);
        head.setGravity(Gravity.CENTER);
        head.setLineSpacing(0, 1.05f);
        box.addView(head, wrap());
        if (detail != null && detail.length() > 0) {
            TextView why = type(detail, Look.META + 0.5f, look.sans, R.color.grey);
            why.setGravity(Gravity.CENTER);
            why.setLineSpacing(dp(2), 1f);
            why.setPadding(0, dp(7), 0, 0);
            box.addView(why, wrap());
        }
        return box;
    }

    /**
     * What didn't come and why, with "Try again" under it when trying again
     * may help. The pill, when there is one, is returned for the focus.
     */
    final TextView failed(LinearLayout box, Failure failure, Runnable retry) {
        if (!failure.retryable() || retry == null) return null;
        TextView again = pill("Try again");
        again.setOnClickListener(view -> retry.run());
        LinearLayout.LayoutParams params = wrap();
        params.topMargin = dp(14);
        box.addView(again, params);
        return again;
    }

    private LinearLayout state() {
        LinearLayout box = vertical();
        box.setGravity(Gravity.CENTER);
        box.setBackgroundColor(color(R.color.paper));
        box.setPadding(dp(20), 0, dp(20), dp(24));
        return box;
    }

    final LinearLayout.LayoutParams wrap() {
        return new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
    }

    final LinearLayout.LayoutParams wide() {
        return new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
    }

    /** Anything a source threw, as the Failure the screens show. */
    static Failure failure(Throwable e) {
        if (e instanceof Failure) return (Failure) e;
        if (e instanceof IOException) {
            String message = e.getMessage();
            return message == null || message.length() == 0 ? Failure.of(Failure.Kind.NETWORK)
                : new Failure(Failure.Kind.NETWORK, message);
        }
        return new Failure(Failure.Kind.UNREADABLE, "Something went wrong.");
    }

    final void hideKeyboard(View view) {
        InputMethodManager input = (InputMethodManager) getSystemService(Context.INPUT_METHOD_SERVICE);
        if (input != null && view != null) input.hideSoftInputFromWindow(view.getWindowToken(), 0);
    }

    /** A tick box: a grey ring, or ticked, a red disc with a white check. */
    static final class Tick extends View {
        private final Paint ring = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint disc = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint check = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Path path = new Path();
        private boolean on;

        Tick(Context context) {
            super(context);
            float density = context.getResources().getDisplayMetrics().density;
            ring.setStyle(Paint.Style.STROKE);
            ring.setStrokeWidth(1.5f * density);
            ring.setColor(context.getColor(R.color.faint));
            disc.setColor(context.getColor(R.color.red));
            check.setStyle(Paint.Style.STROKE);
            check.setStrokeWidth(1.8f * density);
            check.setStrokeCap(Paint.Cap.ROUND);
            check.setStrokeJoin(Paint.Join.ROUND);
            check.setColor(0xFFFFFFFF);
        }

        void set(boolean ticked) {
            if (on == ticked) return;
            on = ticked;
            invalidate();
        }

        @Override
        protected void onDraw(Canvas canvas) {
            float w = getWidth(), h = getHeight();
            float r = Math.min(w, h) / 2f - ring.getStrokeWidth();
            float cx = w / 2f, cy = h / 2f;
            if (!on) {
                canvas.drawCircle(cx, cy, r, ring);
                return;
            }
            canvas.drawCircle(cx, cy, r + ring.getStrokeWidth() / 2f, disc);
            path.reset();
            path.moveTo(cx - r * 0.45f, cy + r * 0.02f);
            path.lineTo(cx - r * 0.1f, cy + r * 0.38f);
            path.lineTo(cx + r * 0.48f, cy - r * 0.34f);
            canvas.drawPath(path, check);
        }
    }
}
