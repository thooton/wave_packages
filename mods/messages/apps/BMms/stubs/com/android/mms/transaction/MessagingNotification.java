// Compile-time stub only (NOT packaged).
package com.android.mms.transaction;

import android.content.Context;
import android.net.Uri;

public class MessagingNotification {
    public static void blockingUpdateNewMessageIndicator(Context c, long threadId, boolean z) {}
    public static void notifySendFailed(Context c, boolean z) {}
    public static long getThreadId(Context c, Uri uri) { return 0; }
    public static long getCurrentlyDisplayedThreadId() { return 0; }
    /** FEAT(tapback notify) smali bridge: a stock NotificationInfo for an incoming text. */
    static Object wave_reactionInfo(Context c, String address, String text, long threadId, int subId, long when) {
        return null;
    }
}
