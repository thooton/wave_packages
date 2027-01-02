package com.teslacharge.xp3;

import android.app.AlertDialog;
import android.graphics.Typeface;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.ScrollView;
import android.widget.TextView;
import com.teslacharge.xp3.data.ChargingRepository;
import com.xp3.common.ui.Setup;
import java.util.Collections;
import java.util.concurrent.Callable;

/**
 * A screen over the tabs about money: a title, a page beneath it, and changes
 * that are agreed to first, then seen through to Tesla's answer. Nothing read
 * here is kept: each visit asks again.
 */
abstract class BillingPage extends ChargeActivity {

    protected ChargingRepository repository;
    private FrameLayout content;
    private AlertDialog working;

    /** Builds the chrome; false when Charge isn't set up and the screen is closing. */
    protected final boolean open(String title) {
        if (!Setup.ready(this)) {
            finish();
            return false;
        }
        repository = ChargingRepository.get(this);
        LinearLayout page = vertical();
        TextView bar = text(title, 15, color(R.color.on_primary));
        bar.setTypeface(null, Typeface.BOLD);
        bar.setSingleLine(true);
        bar.setGravity(Gravity.CENTER_VERTICAL);
        bar.setBackgroundColor(color(R.color.primary));
        bar.setPadding(dp(10), 0, dp(10), 0);
        page.addView(bar, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(34)));
        content = new FrameLayout(this);
        page.addView(content, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1));
        setContentView(page);
        return true;
    }

    /** Asks Tesla again and draws the answer. Nothing for a page with nothing to load. */
    protected void load() {}

    protected final void show(View view) {
        content.removeAllViews();
        content.addView(view);
    }

    /** Shows a column in a scroller, focused on its first control. */
    protected final void showPage(LinearLayout column) {
        column.setPadding(0, 0, 0, dp(6));
        ScrollView scroll = new ScrollView(this);
        scroll.setBackgroundColor(color(R.color.page));
        scroll.setFillViewport(true);
        scroll.addView(column);
        show(scroll);
        column.requestFocus();
    }

    protected final void showError(Exception error) {
        LinearLayout column = vertical();
        column.setGravity(Gravity.CENTER_VERTICAL);
        column.addView(emptyMessage(error.getMessage()));
        View retry = action("Try again");
        retry.setOnClickListener(view -> load());
        column.addView(retry);
        showPage(column);
    }

    /**
     * Runs a change under a dialog that stays until Tesla answers: leaving
     * half way would hide whether the money moved. Whatever the answer, the
     * page is read again.
     */
    protected final void change(String title, Callable<Void> task, Runnable done) {
        if (working != null) return;
        FrameLayout host = new FrameLayout(this);
        host.setPadding(0, dp(10), 0, dp(18));
        FrameLayout.LayoutParams centred = new FrameLayout.LayoutParams(dp(32), dp(32));
        centred.gravity = Gravity.CENTER;
        host.addView(new ProgressBar(this), centred);
        working = new AlertDialog.Builder(this).setTitle(title).setView(host).setCancelable(false).show();
        async(
            task,
            nothing -> {
                finished();
                done.run();
            },
            error -> {
                finished();
                alert("Not completed", error.getMessage());
                load();
            }
        );
    }

    private void finished() {
        working.dismiss();
        working = null;
    }

    /** One question before a change: the facts, the act, and the way out. */
    protected final void confirm(String title, String facts, String act, String keep, Runnable agreed) {
        AlertDialog.Builder dialog = new AlertDialog.Builder(this).setTitle(title)
            .setPositiveButton(act, (shown, which) -> agreed.run())
            .setNegativeButton(keep, null);
        if (facts.length() > 0) dialog.setMessage(facts);
        dialog.show();
    }

    @Override
    public boolean onKeyDown(int keyCode, KeyEvent event) {
        if (keyCode == KeyEvent.KEYCODE_MENU) {
            if (event.getRepeatCount() == 0 && working == null && refreshes()) {
                listDialog("Menu", Collections.singletonList("Refresh this page"), which -> load(), null);
            }
            return true;
        }
        if ((keyCode == KeyEvent.KEYCODE_CLEAR || keyCode == KeyEvent.KEYCODE_DEL)
            && !(getCurrentFocus() instanceof EditText)) {
            finish();
            return true;
        }
        return super.onKeyDown(keyCode, event);
    }

    protected boolean refreshes() {
        return true;
    }

    @Override
    protected void onDestroy() {
        // Not shutdownNow: a payment already sent is let finish.
        network.shutdown();
        if (working != null) working.dismiss();
        super.onDestroy();
    }
}
