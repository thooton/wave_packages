package com.dreamingspanish.xp3;

import android.content.Context;
import android.content.res.ColorStateList;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.TextView;

import com.xp3.common.ui.Ui;

/** Existing loading, error and sign-in states, with the same actions on plain surfaces. */
final class StateView extends LinearLayout {
    private final boolean dark;
    private View first;

    static StateView waiting(Context context) {
        StateView view = new StateView(context, false);
        ProgressBar spinner = new ProgressBar(context);
        spinner.setIndeterminateTintList(ColorStateList.valueOf(context.getColor(R.color.accent)));
        view.addView(spinner, new LayoutParams(view.dp(24), view.dp(24)));
        view.setFocusable(true);
        view.setDefaultFocusHighlightEnabled(false);
        view.setContentDescription("Loading videos");
        view.first = view;
        return view;
    }

    StateView(Context context, String title, String detail, boolean dark) {
        this(context, dark);
        TextView heading = new TextView(context);
        heading.setTypeface(Look.MEDIUM);
        heading.setTextSize(18);
        heading.setTextColor(context.getColor(dark ? R.color.on_dark : R.color.text));
        heading.setGravity(Gravity.CENTER);
        heading.setText(title);
        addView(heading, new LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        if (detail != null && !detail.isEmpty()) {
            TextView words = new TextView(context);
            words.setTextSize(13);
            words.setTextColor(context.getColor(dark ? R.color.on_dark_muted : R.color.text_muted));
            words.setGravity(Gravity.CENTER);
            words.setText(detail);
            LayoutParams at = new LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            at.topMargin = dp(4);
            addView(words, at);
        }
        first = heading;
        heading.setFocusable(true);
        heading.setDefaultFocusHighlightEnabled(false);
    }

    private StateView(Context context, boolean dark) {
        super(context);
        this.dark = dark;
        setOrientation(VERTICAL);
        setGravity(Gravity.CENTER);
        setPadding(dp(16), dp(12), dp(16), dp(12));
        setBackgroundColor(context.getColor(dark ? R.color.player_back : R.color.surface));
    }

    StateView action(String label, Runnable act) {
        Button button = new Button(getContext(), null, 0, 0);
        int ink = getContext().getColor(dark ? R.color.on_dark : R.color.accent);
        button.setTypeface(Look.MEDIUM);
        button.setTextSize(14);
        button.setTextColor(new ColorStateList(new int[][] {{android.R.attr.state_focused}, {}},
            new int[] {0xFFFFFFFF, ink}));
        button.setBackgroundResource(R.drawable.dialog_button);
        button.setDefaultFocusHighlightEnabled(false);
        button.setGravity(Gravity.CENTER);
        button.setPadding(dp(14), dp(6), dp(14), dp(6));
        button.setText(label);
        button.setOnClickListener(v -> act.run());
        boolean primary = !(first instanceof Button);
        LayoutParams at = new LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        at.topMargin = dp(primary ? 12 : 3);
        addView(button, at);
        if (primary) {
            first.setFocusable(false);
            first = button;
        }
        return this;
    }

    void focus() { first.requestFocus(); }

    private int dp(float size) { return Ui.dp(getContext(), size); }
}
