package com.recipes.xp3;

import android.view.KeyEvent;
import android.view.View;
import android.widget.ListAdapter;
import android.widget.ListView;

/** The New Yorker's list behavior: select visible rows, otherwise scroll in small fixed steps. */
final class KeyList {
    static final int STEP_DP = 36;

    private KeyList() {}

    static void install(ListView list, int step, View above) {
        list.setOnKeyListener((v, key, event) -> {
            if (key != KeyEvent.KEYCODE_DPAD_DOWN && key != KeyEvent.KEYCODE_DPAD_UP) return false;
            int selected = list.getSelectedItemPosition();
            if (selected < 0) return false;
            if (event.getAction() == KeyEvent.ACTION_DOWN) {
                move(list, selected, key == KeyEvent.KEYCODE_DPAD_DOWN ? 1 : -1, step, above);
            }
            return true;
        });
    }

    private static void move(ListView list, int selected, int direction, int step, View above) {
        ListAdapter adapter = list.getAdapter();
        int target = selected + direction;
        while (target >= 0 && target < adapter.getCount() && !adapter.isEnabled(target)) target += direction;
        View row = at(list, target);
        int height = list.getHeight();
        if (row != null && row.getTop() >= 0 && row.getBottom() <= height) {
            list.setSelectionFromTop(target, row.getTop());
            return;
        }
        if (direction < 0 && target < 0 && !list.canScrollVertically(-1)) {
            if (above != null) above.requestFocus();
            return;
        }
        list.scrollListBy(direction * step);
        row = at(list, target);
        if (row != null && (direction > 0 ? row.getTop() < height * 0.6f : row.getBottom() > height * 0.4f)) {
            list.setSelectionFromTop(target, row.getTop());
        }
    }

    private static View at(ListView list, int position) {
        int index = position - list.getFirstVisiblePosition();
        return index >= 0 && index < list.getChildCount() ? list.getChildAt(index) : null;
    }
}
