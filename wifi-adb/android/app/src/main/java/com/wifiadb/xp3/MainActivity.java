package com.wifiadb.xp3;

import android.app.Activity;
import android.content.Intent;
import android.os.Bundle;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

public final class MainActivity extends Activity {
    private TextView status;
    private Button toggle;
    private final Runnable refresh = this::render;

    @Override public void onCreate(Bundle saved) {
        super.onCreate(saved);
        int pad = (int) (16 * getResources().getDisplayMetrics().density + 0.5f);
        ScrollView scroll = new ScrollView(this);
        LinearLayout column = new LinearLayout(this);
        column.setPadding(pad, pad, pad, pad);
        column.setOrientation(LinearLayout.VERTICAL);
        scroll.addView(column);
        setContentView(scroll);

        TextView title = new TextView(this);
        title.setText(R.string.app_name);
        title.setTextSize(22);
        column.addView(title);
        status = new TextView(this);
        status.setPadding(0, pad, 0, pad);
        status.setTextSize(16);
        column.addView(status);
        toggle = new Button(this);
        toggle.setOnClickListener(view -> startForegroundService(new Intent(this, DebugSession.class)
                .setAction(DebugSession.phase == DebugSession.Phase.OFF ? DebugSession.START : DebugSession.STOP)));
        column.addView(toggle);
        TextView instructions = new TextView(this);
        instructions.setText(R.string.instructions);
        instructions.setPadding(0, pad, 0, 0);
        column.addView(instructions);
        toggle.requestFocus();
    }

    @Override protected void onStart() {
        super.onStart();
        DebugSession.observer = refresh;
        render();
    }

    @Override protected void onStop() {
        if (DebugSession.observer == refresh) DebugSession.observer = null;
        super.onStop();
    }

    private void render() {
        DebugSession.Phase phase = DebugSession.phase;
        String label = getString(phase.label);
        String detail = DebugSession.detail;
        status.setText(detail.isEmpty() ? label : label + "\n" + detail);
        toggle.setText(phase.button);
        toggle.setEnabled(phase != DebugSession.Phase.STOPPING);
    }
}
