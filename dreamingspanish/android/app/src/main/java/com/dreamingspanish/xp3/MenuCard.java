package com.dreamingspanish.xp3;

import android.app.Dialog;
import android.content.Context;
import android.graphics.drawable.ColorDrawable;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.widget.LinearLayout;
import android.widget.TextView;

import com.xp3.common.ui.Ui;

/** The Menu key's options, by the key: a dark card in the lower left corner. Menu again closes it. */
final class MenuCard extends Dialog {

    private final LinearLayout items;

    MenuCard(Context context) {
        super(context, R.style.MenuTheme);
        items = new LinearLayout(context);
        items.setOrientation(LinearLayout.VERTICAL);
        items.setBackgroundResource(R.drawable.menu_card);
        int pad = Ui.dp(context, 6);
        items.setPadding(pad, pad, pad, pad);
        setContentView(items, new ViewGroup.LayoutParams(Ui.dp(context, 176), ViewGroup.LayoutParams.WRAP_CONTENT));
        Window window = getWindow();
        window.setBackgroundDrawable(new ColorDrawable(0));
        window.setLayout(Ui.dp(context, 176), ViewGroup.LayoutParams.WRAP_CONTENT);
        WindowManager.LayoutParams at = window.getAttributes();
        at.gravity = Gravity.LEFT | Gravity.BOTTOM;
        at.x = at.y = Ui.dp(context, 8);
        window.setAttributes(at);
        window.clearFlags(WindowManager.LayoutParams.FLAG_DIM_BEHIND);
    }

    MenuCard add(String label, final Runnable act) {
        Context context = getContext();
        TextView item = new TextView(context);
        item.setTypeface(Type.semibold(context));
        item.setTextSize(14);
        item.setTextColor(context.getColorStateList(R.color.menu_text));
        item.setBackgroundResource(R.drawable.menu_item);
        item.setGravity(Gravity.CENTER_VERTICAL);
        item.setSingleLine(true);
        item.setPadding(Ui.dp(context, 11), 0, Ui.dp(context, 11), 0);
        item.setFocusable(true);
        item.setDefaultFocusHighlightEnabled(false);
        item.setText(label);
        item.setOnClickListener(v -> {
            dismiss();
            act.run();
        });
        items.addView(item, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, Ui.dp(context, 34)));
        return this;
    }

    @Override
    public boolean onKeyUp(int key, KeyEvent event) {
        if (key == KeyEvent.KEYCODE_MENU || key == KeyEvent.KEYCODE_SOFT_LEFT) {
            if (!event.isCanceled()) dismiss();
            return true;
        }
        return super.onKeyUp(key, event);
    }
}
