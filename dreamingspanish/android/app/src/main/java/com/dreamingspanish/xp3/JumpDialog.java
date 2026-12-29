package com.dreamingspanish.xp3;

import android.app.Dialog;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Outline;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.drawable.ColorDrawable;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewOutlineProvider;
import android.view.Window;
import android.view.WindowManager;

import com.dreamingspanish.xp3.look.Sky;
import com.xp3.common.ui.Ui;

/**
 * Go to a difficulty: the number, under the sky it stands for. Digits type
 * it, Left and Right walk it, OK goes there.
 */
final class JumpDialog extends Dialog {

    interface Go {
        void to(int difficulty);
    }

    private final Card card;

    /** Opens at `current`; `typed` is a digit already pressed, or -1. */
    JumpDialog(Context context, int current, int typed, Go go) {
        super(context, R.style.JumpTheme);
        card = new Card(context, current, value -> {
            dismiss();
            go.to(value);
        });
        if (typed >= 0) card.type(typed);
        setContentView(card, new ViewGroup.LayoutParams(Ui.dp(context, 220), Ui.dp(context, 212)));
        Window window = getWindow();
        window.setBackgroundDrawable(new ColorDrawable(0));
        window.setLayout(Ui.dp(context, 220), Ui.dp(context, 212));
        window.setGravity(Gravity.CENTER);
        window.addFlags(WindowManager.LayoutParams.FLAG_DIM_BEHIND);
        window.setDimAmount(.6f);
        card.requestFocus();
    }

    private static final class Card extends View {

        private final Go go;
        private final Scene scene = new Scene();
        private final Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint scale = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint number = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint label = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final RectF box = new RectF();
        private int value;
        /** Whether the next digit goes after the ones there, or starts over. */
        private boolean typing;

        Card(Context context, int value, Go go) {
            super(context);
            this.go = go;
            this.value = Math.max(0, Math.min(100, value));
            number.setTypeface(Type.extrabold(context));
            number.setTextSize(dp(84));
            number.setLetterSpacing(-.05f);
            number.setTextAlign(Paint.Align.CENTER);
            label.setTypeface(Type.semibold(context));
            label.setTextSize(dp(14));
            label.setTextAlign(Paint.Align.CENTER);
            setFocusable(true);
            setFocusableInTouchMode(true);
            setDefaultFocusHighlightEnabled(false);
            setClickable(true);
            setOnClickListener(v -> go.to(this.value));
            setOutlineProvider(new ViewOutlineProvider() {
                @Override
                public void getOutline(View view, Outline outline) {
                    outline.setRoundRect(0, 0, view.getWidth(), view.getHeight(), dp(18));
                }
            });
            setClipToOutline(true);
            describe();
        }

        private float dp(float value) {
            return value * getResources().getDisplayMetrics().density;
        }

        void type(int digit) {
            int next = typing ? value * 10 + digit : digit;
            // Past 100 there is nothing: the digit starts a new number.
            set(next > 100 ? digit : next);
            typing = true;
        }

        private void set(int next) {
            value = Math.max(0, Math.min(100, next));
            describe();
            invalidate();
        }

        private void describe() {
            setContentDescription("Go to difficulty " + value);
        }

        @Override
        public boolean onKeyDown(int key, KeyEvent event) {
            if (key >= KeyEvent.KEYCODE_0 && key <= KeyEvent.KEYCODE_9) {
                if (event.getRepeatCount() == 0) type(key - KeyEvent.KEYCODE_0);
                return true;
            }
            if (key == KeyEvent.KEYCODE_DEL) {
                set(value / 10);
                typing = value > 0;
                return true;
            }
            if (key == KeyEvent.KEYCODE_DPAD_LEFT || key == KeyEvent.KEYCODE_DPAD_RIGHT) {
                set(value + (key == KeyEvent.KEYCODE_DPAD_RIGHT ? 1 : -1));
                typing = false;
                return true;
            }
            return super.onKeyDown(key, event);
        }

        @Override
        protected void onDraw(Canvas canvas) {
            float width = getWidth();
            int ink = Sky.ink(value);
            canvas.drawColor(Sky.color(value));
            canvas.save();
            canvas.clipRect(0, 0, width, dp(118));
            scene.draw(canvas, value, width, dp(118), .84f, -1);
            canvas.restore();
            number.setColor(ink);
            // Letter spacing trails the last figure too: half of it back.
            // Three figures give way to the moon.
            number.setTextSize(dp(value > 99 ? 72 : 84));
            canvas.drawText(String.valueOf(value), width / 2 - dp(value > 99 ? 10 : 2), dp(56) + number.getTextSize() * .35f, number);

            float left = dp(14);
            float right = width - dp(14);
            box.set(left, dp(130), right, dp(146));
            fill.setColor(ink);
            canvas.drawRoundRect(box, dp(8), dp(8), fill);
            box.inset(dp(2), dp(2));
            if (scale.getShader() == null) {
                int[] colors = new int[51];
                for (int i = 0; i < colors.length; i++) colors[i] = Sky.color(i * 2);
                scale.setShader(new LinearGradient(left + dp(8), 0, right - dp(8), 0, colors, null, Shader.TileMode.CLAMP));
            }
            canvas.drawRoundRect(box, dp(6), dp(6), scale);
            float x = left + dp(8) + value / 100f * (right - left - dp(16));
            box.set(x - dp(6), dp(125), x + dp(6), dp(151));
            fill.setColor(Sky.DAY_INK);
            canvas.drawRoundRect(box, dp(6), dp(6), fill);
            box.inset(dp(2), dp(2));
            fill.setColor(0xFFFFFFFF);
            canvas.drawRoundRect(box, dp(4), dp(4), fill);

            box.set(width / 2 - dp(44), dp(164), width / 2 + dp(44), dp(200));
            fill.setColor(ink);
            canvas.drawRoundRect(box, dp(18), dp(18), fill);
            label.setColor(Sky.day(value) ? 0xFFFFFFFF : Sky.color(value));
            canvas.drawText("Go", width / 2, box.centerY() + label.getTextSize() * .35f, label);
        }
    }
}
