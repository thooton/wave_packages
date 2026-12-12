package com.android.mms.transaction;

import android.app.Activity;
import android.view.Menu;
import com.android.mms.ui.WaveSpamUi;

public final class SpamFixture extends Activity {
    @Override public boolean onCreateOptionsMenu(Menu menu) {
        WaveSpamUi.addMenu(this, menu);
        return true;
    }
}
