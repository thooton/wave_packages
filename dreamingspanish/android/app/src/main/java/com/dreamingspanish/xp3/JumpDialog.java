package com.dreamingspanish.xp3;

import android.app.Dialog;
import android.content.Context;
import android.graphics.drawable.ColorDrawable;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;

import com.xp3.common.ui.Ui;

/** A numeric keypad shortcut, not a separate screen or soft keyboard. */
final class JumpDialog extends Dialog {
    interface Go {
        void to(int difficulty);
    }

    private final TextView number;
    private final Button confirm;
    private int value;
    private boolean typing;

    JumpDialog(Context context, int current, int typed, Go go) {
        super(context, R.style.JumpTheme);
        LinearLayout card = new LinearLayout(context);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setGravity(Gravity.CENTER_HORIZONTAL);
        card.setPadding(dp(14), dp(12), dp(14), dp(12));
        card.setBackgroundResource(R.drawable.menu_card);
        card.addView(text("Go to difficulty", 16, true));
        card.addView(text("0 (easiest) to 100 (hardest)", 12, false));
        number = text("", 36, true);
        card.addView(number, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(50)));
        card.addView(text("Type a number or use ← / →", 12, false));
        confirm = new Button(context, null, 0, 0);
        confirm.setText(R.string.go);
        confirm.setGravity(Gravity.CENTER);
        confirm.setTextSize(14);
        confirm.setTypeface(Look.MEDIUM);
        confirm.setTextColor(0xFFFFFFFF);
        confirm.setBackgroundResource(R.drawable.go_button);
        confirm.setDefaultFocusHighlightEnabled(false);
        confirm.setOnClickListener(v -> {
            dismiss();
            go.to(value);
        });
        LinearLayout.LayoutParams button = new LinearLayout.LayoutParams(dp(84), dp(32));
        button.topMargin = dp(10);
        card.addView(confirm, button);
        setContentView(card);
        Window window = getWindow();
        window.setBackgroundDrawable(new ColorDrawable(0));
        window.setLayout(dp(220), ViewGroup.LayoutParams.WRAP_CONTENT);
        window.setGravity(Gravity.CENTER);
        window.addFlags(WindowManager.LayoutParams.FLAG_DIM_BEHIND);
        window.setDimAmount(.4f);
        set(current);
        if (typed >= 0) type(typed);
        confirm.requestFocus();
    }

    private TextView text(String label, int size, boolean medium) {
        TextView view = new TextView(getContext());
        if (medium) view.setTypeface(Look.MEDIUM);
        view.setTextSize(size);
        view.setGravity(Gravity.CENTER);
        view.setTextColor(getContext().getColor(medium ? R.color.text : R.color.text_muted));
        view.setText(label);
        return view;
    }

    private int dp(int size) { return Ui.dp(getContext(), size); }

    private void type(int digit) {
        int next = typing ? value * 10 + digit : digit;
        set(next > 100 ? digit : next);
        typing = true;
    }

    private void set(int next) {
        value = Math.max(0, Math.min(100, next));
        number.setText(String.valueOf(value));
        confirm.setContentDescription("Go to difficulty " + value);
    }

    @Override
    public boolean dispatchKeyEvent(KeyEvent event) {
        int key = event.getKeyCode();
        boolean digit = key >= KeyEvent.KEYCODE_0 && key <= KeyEvent.KEYCODE_9;
        boolean arrow = key == KeyEvent.KEYCODE_DPAD_LEFT || key == KeyEvent.KEYCODE_DPAD_RIGHT;
        if (!digit && !arrow && key != KeyEvent.KEYCODE_DEL) return super.dispatchKeyEvent(event);
        if (event.getAction() == KeyEvent.ACTION_DOWN) {
            if (digit) {
                if (event.getRepeatCount() == 0) type(key - KeyEvent.KEYCODE_0);
            } else if (arrow) {
                set(value + (key == KeyEvent.KEYCODE_DPAD_RIGHT ? 1 : -1));
                typing = false;
            } else {
                set(value / 10);
                typing = value > 0;
            }
        }
        return true;
    }
}
