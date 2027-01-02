package com.teslacharge.xp3;

import android.content.res.ColorStateList;
import android.graphics.Typeface;
import android.os.Handler;
import android.os.Looper;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.TextView;
import com.xp3.common.ui.BaseActivity;
import java.util.Locale;
import java.util.concurrent.Callable;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/** What Charge's screens share: requests off the main thread, and the look of a row and a button. */
abstract class ChargeActivity extends BaseActivity {

    /**
     * Every request the app makes, on up to ten threads.
     *
     * Threads are created as work arrives and go away again when it stops, so
     * the ten is a ceiling and not a cost. Favorite refreshes admit at most
     * five requests at once, leaving capacity for work triggered elsewhere in
     * the app. Results land on the main thread in whatever order they arrive,
     * which is what the generation counters are for.
     */
    protected final ExecutorService network = pool();

    private static ExecutorService pool() {
        ThreadPoolExecutor pool = new ThreadPoolExecutor(
            10,
            10,
            60L,
            TimeUnit.SECONDS,
            new LinkedBlockingQueue<Runnable>()
        );
        pool.allowCoreThreadTimeOut(true);
        return pool;
    }

    private final Handler main = new Handler(Looper.getMainLooper());

    protected <T> void async(
        final Callable<T> task,
        final Success<T> success,
        final Failure failure
    ) {
        network.submit(
            () -> {
                try {
                    final T result = task.call();
                    main.post(
                        () -> {
                            if (!isFinishing() && !isDestroyed()) success.accept(result);
                        }
                    );
                } catch (final Exception error) {
                    main.post(
                        () -> {
                            if (!isFinishing() && !isDestroyed()) failure.accept(error);
                        }
                    );
                }
            }
        );
    }

    /** A centred spinner filling the content area while a request is in flight. */
    protected View spinner() {
        FrameLayout host = new FrameLayout(this);
        host.setBackgroundColor(color(R.color.page));
        ProgressBar progress = new ProgressBar(this);
        FrameLayout.LayoutParams params = new FrameLayout.LayoutParams(dp(40), dp(40));
        params.gravity = Gravity.CENTER;
        host.addView(progress, params);
        return host;
    }

    /** The single most useful action on a screen: filled, bold, unmistakable. */
    protected Button primaryAction(String text) {
        return button(text, true);
    }

    /** Everything else: outlined, and focused with the same rule as list rows. */
    protected Button action(String text) {
        return button(text, false);
    }

    private Button button(String label, boolean primary) {
        Button button = new Button(this);
        button.setText(label);
        button.setTextSize(14);
        button.setAllCaps(false);
        button.setBackgroundResource(primary ? R.drawable.btn_primary : R.drawable.btn_secondary);
        button.setTextColor(
            primary
                ? getResources().getColorStateList(R.color.btn_primary_text)
                : ColorStateList.valueOf(color(R.color.text))
        );
        LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(
            ViewGroup.LayoutParams.MATCH_PARENT,
            dp(42)
        );
        params.setMargins(dp(8), dp(5), dp(8), dp(3));
        button.setLayoutParams(params);
        return button;
    }

    /** Centred guidance for a screen that has nothing in it yet. */
    protected TextView emptyMessage(String message) {
        TextView view = text(message, 13, color(R.color.text_muted));
        view.setGravity(Gravity.CENTER);
        view.setLineSpacing(dp(3), 1f);
        view.setPadding(dp(16), dp(16), dp(16), dp(16));
        return view;
    }

    /** Quiet all-caps label grouping the rows beneath it. Capitals carry the
     *  hierarchy here, so this does not also need to be bold. */
    protected TextView section(String text) {
        TextView view = text(text.toUpperCase(Locale.US), 11, color(R.color.text_muted));
        view.setPadding(dp(10), dp(10), dp(10), dp(4));
        return view;
    }

    protected TextView small(String text) {
        TextView view = text(text, 12, color(R.color.text_muted));
        view.setPadding(dp(10), dp(4), dp(10), dp(4));
        return view;
    }

    protected TextView warning(String text) {
        TextView view = text(text, 12, color(R.color.warning));
        view.setPadding(dp(10), dp(6), dp(10), dp(6));
        return view;
    }

    /** Label left, value right: the shape every number in the app is read in. */
    protected View metric(String label, String value) {
        LinearLayout row = new LinearLayout(this);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setBackgroundColor(color(R.color.row));
        row.setMinimumHeight(dp(30));
        row.setPadding(dp(10), dp(5), dp(10), dp(5));
        TextView name = text(label, 13, color(R.color.text_muted));
        name.setSingleLine(true);
        row.addView(name, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1));
        // Label and value are separated by colour, not weight: a screen of bold
        // numbers has no emphasis left to give.
        TextView amount = text(value, 13, color(R.color.text));
        amount.setGravity(Gravity.RIGHT);
        LinearLayout.LayoutParams right = new LinearLayout.LayoutParams(
            ViewGroup.LayoutParams.WRAP_CONTENT,
            ViewGroup.LayoutParams.WRAP_CONTENT
        );
        right.leftMargin = dp(8);
        row.addView(amount, right);
        return row;
    }

    protected View divider() {
        View line = new View(this);
        line.setBackgroundColor(color(R.color.divider));
        line.setLayoutParams(
            new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(1))
        );
        return line;
    }

    protected interface Success<T> {
        void accept(T value);
    }

    protected interface Failure {
        void accept(Exception error);
    }
}
