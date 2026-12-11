// Compile-time stub only (NOT packaged).
package com.android.mms.ui;

public class ComposeMessageActivity extends android.app.Activity {
    Object mWaveHistory;
    public MessageListAdapter mMsgListAdapter;
    boolean waveScrollOnSend() { return false; }
    void waveUpdateComposeHint() {}
    void waveTypingUpdate(CharSequence s, int start, int before, int count) {}
    void waveDeliverQuery(int token, Object cookie, android.database.Cursor c) {}
    /** Stock: the conversation's color (tints received bubbles and the title bar). */
    public static int getSendContactColor() { return 0; }
    public boolean waveCanUseIMessage() { return false; }
}
