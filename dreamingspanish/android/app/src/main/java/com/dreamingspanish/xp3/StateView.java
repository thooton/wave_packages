package com.dreamingspanish.xp3;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Canvas;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.StateListDrawable;
import android.os.SystemClock;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowInsets;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;

import com.dreamingspanish.xp3.look.Sky;
import com.xp3.common.ui.Ui;

/**
 * A screen with something to say instead of videos: the sky at a
 * difficulty, a title, a detail, and at most two things to do. With nothing
 * to say it is the wait itself, an arc going round the sun or moon. It
 * reaches up behind the status bar where there is one.
 */
final class StateView extends LinearLayout {

    private static final int SCENE = 150;

    private final Scene scene = new Scene();
    private final float difficulty;
    private final boolean waiting;
    private View first;
    /** The status bar over it. */
    private int bar;

    /** Waiting. */
    static StateView waiting(Context context, float difficulty, String description) {
        StateView view = new StateView(context, difficulty, true);
        view.setFocusable(true);
        view.setDefaultFocusHighlightEnabled(false);
        view.setContentDescription(description);
        view.first = view;
        return view;
    }

    StateView(Context context, float difficulty, String title, String detail) {
        this(context, difficulty, false);
        setPadding(dp(16), dp(SCENE + 8), dp(16), 0);
        TextView heading = new TextView(context);
        heading.setTypeface(Type.extrabold(context));
        heading.setTextSize(18);
        heading.setTextColor(Sky.ink(difficulty));
        heading.setGravity(Gravity.CENTER_HORIZONTAL);
        heading.setIncludeFontPadding(false);
        heading.setText(title);
        addView(heading, new LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        if (detail != null && !detail.isEmpty()) {
            TextView words = new TextView(context);
            words.setTypeface(Type.regular(context));
            words.setTextSize(12.5f);
            words.setTextColor(Sky.ink(difficulty));
            words.setGravity(Gravity.CENTER_HORIZONTAL);
            words.setIncludeFontPadding(false);
            words.setText(detail);
            LayoutParams at = new LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            at.topMargin = dp(4);
            addView(words, at);
        }
        first = heading;
        heading.setFocusable(true);
        heading.setDefaultFocusHighlightEnabled(false);
    }

    private StateView(Context context, float difficulty, boolean waiting) {
        super(context);
        this.difficulty = difficulty;
        this.waiting = waiting;
        setOrientation(VERTICAL);
        setWillNotDraw(false);
        setBackgroundColor(Sky.color(difficulty));
        int ui = SYSTEM_UI_FLAG_LAYOUT_STABLE | SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN;
        setSystemUiVisibility(Sky.day(difficulty) ? ui | SYSTEM_UI_FLAG_LIGHT_STATUS_BAR : ui);
    }

    /** Adds something to do: a pill, filled while the d-pad is on it. */
    StateView action(String label, Runnable act) {
        Button button = new Button(getContext(), null, 0, 0);
        int ink = Sky.ink(difficulty);
        int on = Sky.day(difficulty) ? 0xFFFFFFFF : Sky.color(difficulty);
        int[][] states = {{android.R.attr.state_focused}, {}};
        button.setTypeface(Type.semibold(getContext()));
        button.setTextSize(14);
        button.setTextColor(new ColorStateList(states, new int[] {on, ink}));
        StateListDrawable back = new StateListDrawable();
        GradientDrawable filled = new GradientDrawable();
        filled.setColor(ink);
        filled.setCornerRadius(dp(18));
        back.addState(states[0], filled);
        back.addState(states[1], new GradientDrawable());
        button.setBackground(back);
        button.setDefaultFocusHighlightEnabled(false);
        button.setFocusable(true);
        button.setGravity(Gravity.CENTER);
        button.setSingleLine(true);
        button.setPadding(dp(20), 0, dp(20), 0);
        button.setText(label);
        button.setOnClickListener(v -> act.run());
        boolean only = first instanceof TextView && !(first instanceof Button);
        LayoutParams at = new LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, dp(only ? 36 : 30));
        at.gravity = Gravity.CENTER_HORIZONTAL;
        at.topMargin = dp(only ? 10 : 3);
        addView(button, at);
        if (only) {
            first.setFocusable(false);
            first = button;
        }
        return this;
    }

    @Override
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        requestApplyInsets();
    }

    @Override
    public WindowInsets onApplyWindowInsets(WindowInsets insets) {
        bar = insets.getSystemWindowInsetTop();
        setPadding(dp(16), bar + dp(SCENE + 8), dp(16), 0);
        invalidate();
        return insets;
    }

    void focus() {
        first.requestFocus();
    }

    private int dp(float value) {
        return Ui.dp(getContext(), value);
    }

    @Override
    protected void onDraw(Canvas canvas) {
        float height = waiting ? getHeight() - bar : dp(SCENE);
        canvas.save();
        canvas.translate(0, bar);
        canvas.clipRect(0, 0, getWidth(), height);
        scene.draw(canvas, difficulty, getWidth(), height, .5f,
            waiting ? SystemClock.uptimeMillis() % 1000 / 1000f : -1);
        canvas.restore();
        if (waiting) postInvalidateOnAnimation();
    }
}
