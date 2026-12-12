package com.android.mms.ui;

import android.app.Activity;
import android.app.AlertDialog;
import android.text.InputFilter;
import android.text.InputType;
import android.text.format.DateUtils;
import android.view.Menu;
import android.widget.CheckBox;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.Toast;

import com.android.mms.transaction.WaveSpam;

import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.Executor;
import java.util.concurrent.Executors;

/** Separate, keypad-accessible inbox; the normal inbox has no spam query or per-row work. */
public final class WaveSpamUi {
    private static final int MENU_SPAM = 0x57450001;
    private static final Executor IO = Executors.newSingleThreadExecutor();

    private WaveSpamUi() {}

    public static void addMenu(Activity activity, Menu menu) {
        menu.add(Menu.NONE, MENU_SPAM, Menu.NONE, "Spam").setOnMenuItemClickListener(item -> {
            showPage(activity, 0);
            return true;
        });
    }

    private interface Query<T> { T run(WaveSpam store); }
    private interface Render<T> { void show(T value); }

    private static <T> void load(Activity activity, Query<T> query, Render<T> render) {
        IO.execute(() -> {
            try {
                T result = query.run(WaveSpam.get(activity));
                activity.runOnUiThread(() -> {
                    if (!activity.isFinishing() && !activity.isDestroyed()) render.show(result);
                });
            } catch (RuntimeException e) {
                String error = e instanceof IllegalArgumentException
                        ? e.getMessage() : "Could not open or change Spam";
                activity.runOnUiThread(() -> {
                    if (!activity.isFinishing() && !activity.isDestroyed()) {
                        Toast.makeText(activity, error, Toast.LENGTH_LONG).show();
                    }
                });
            }
        });
    }

    private static void showPage(Activity activity, long before) {
        load(activity, store -> store.page(before), page -> {
            AlertDialog.Builder dialog = new AlertDialog.Builder(activity)
                    .setTitle("Spam")
                    .setPositiveButton("Settings", (d, which) -> settings(activity, before))
                    .setNegativeButton("Back", null);
            List<WaveSpam.Message> rows = page.messages;
            List<String> labels = new ArrayList<>();
            if (before != 0) labels.add("Newest messages");
            for (WaveSpam.Message row : rows) {
                labels.add(row.sender + " · " + date(activity, row.received) + "\n"
                        + row.body.replace('\n', ' ').replace('\r', ' '));
            }
            if (page.hasOlder) labels.add("Older messages");
            if (labels.isEmpty()) {
                dialog.setMessage("No spam messages");
            } else {
                dialog.setItems(labels.toArray(new String[0]), (d, position) -> {
                    int index = before == 0 ? position : position - 1;
                    if (index < 0) showPage(activity, 0);
                    else if (index == rows.size()) showPage(activity, rows.get(index - 1).id);
                    else showMessage(activity, before, rows.get(index).id);
                });
            }
            dialog.show();
        });
    }

    private static String date(Activity activity, long time) {
        return DateUtils.formatDateTime(activity, time, DateUtils.FORMAT_SHOW_DATE
                | DateUtils.FORMAT_ABBREV_MONTH | DateUtils.FORMAT_SHOW_TIME);
    }

    private static void showMessage(Activity activity, long before, long id) {
        load(activity, store -> store.message(id), message -> {
            if (message == null) {
                showPage(activity, before);
                return;
            }
            new AlertDialog.Builder(activity).setTitle(message.sender)
                    .setMessage(date(activity, message.received) + "\n\n" + message.body)
                    .setPositiveButton("Back", (d, which) -> showPage(activity, before))
                    .setNegativeButton("Delete", (d, which) -> confirmDelete(activity, before, id))
                    .setOnCancelListener(d -> showPage(activity, before))
                    .show();
        });
    }

    private static void confirmDelete(Activity activity, long before, long id) {
        new AlertDialog.Builder(activity).setMessage("Delete this spam message?")
                .setPositiveButton("Delete", (d, which) -> load(activity, store -> {
                    store.delete(id);
                    return null;
                }, ignored -> showPage(activity, before)))
                .setNegativeButton("Cancel", (d, which) -> showMessage(activity, before, id))
                .setOnCancelListener(d -> showMessage(activity, before, id)).show();
    }

    private static void settings(Activity activity, long before) {
        load(activity, WaveSpam::rules, rules -> {
            CheckBox enabled = new CheckBox(activity);
            enabled.setText("Filter SMS spam");
            enabled.setChecked(rules.enabled);
            EditText numbers = new EditText(activity);
            numbers.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_MULTI_LINE);
            numbers.setFilters(new InputFilter[] {new InputFilter.LengthFilter(WaveSpam.MAX_LIST_CHARS)});
            numbers.setMinLines(2);
            numbers.setMaxLines(3);
            numbers.setHint("One number per line");
            numbers.setText(rules.numbersText());

            LinearLayout panel = new LinearLayout(activity);
            panel.setOrientation(LinearLayout.VERTICAL);
            int pad = Math.round(16 * activity.getResources().getDisplayMetrics().density);
            panel.setPadding(pad, 0, pad, 0);
            panel.addView(enabled);
            panel.addView(numbers);

            AlertDialog dialog = new AlertDialog.Builder(activity).setTitle("Spam settings")
                    .setMessage("No list is bundled. Add numbers exactly as received, including + if shown.")
                    .setView(panel)
                    .setPositiveButton("Save", null)
                    .setNegativeButton("Cancel", (d, which) -> showPage(activity, before))
                    .setOnCancelListener(d -> showPage(activity, before)).create();
            dialog.show();
            enabled.requestFocus();
            // Leave the field in place if validation or persistence fails.
            dialog.getButton(AlertDialog.BUTTON_POSITIVE).setOnClickListener(view -> {
                boolean filtering = enabled.isChecked();
                String text = numbers.getText().toString();
                load(activity, store -> {
                    store.saveRules(filtering, text);
                    return null;
                }, ignored -> {
                    if (dialog.isShowing()) {
                        dialog.dismiss();
                        showPage(activity, before);
                    }
                });
            });
        });
    }
}
