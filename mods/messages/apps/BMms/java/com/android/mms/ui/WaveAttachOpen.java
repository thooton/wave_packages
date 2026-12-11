package com.android.mms.ui;

import android.app.Activity;
import android.net.Uri;
import android.os.SystemClock;
import android.util.Log;

import com.android.mms.model.SlideModel;
import com.android.mms.model.SlideshowModel;
import com.android.mms.wave.Wave;

/**
 * PERF(attachment open): opening an MMS attachment from a conversation row (docs/fixes/performance).
 *
 * Stock {@code MessageUtils.viewMmsMessageAttachment} first rewrites the message's parts in the
 * provider ({@code PduPersister.updateParts} with a regenerated SMIL and text parts) on an
 * AsyncTask, and only then starts AttachmentViewActivity. That step exists for slideshow drafts
 * being edited; a conversation row is never a draft (the conversation query excludes
 * {@code msg_box=3}), so its stored parts already are what the viewer reads. Rows of
 * ComposeMessageActivity therefore start the viewer directly; every other caller (slideshow
 * editors, mailbox list) and the vCard/vCalendar shortcut keep the stock path.
 *
 * Opt-in markers ({@code adb shell setprop log.tag.WaveAttach DEBUG} before the app starts) time
 * the open; they never log message contents, addresses or IDs. {@code debug.wave.attach.stock}
 * ({@code 1}: everything stock, {@code open}: stock open path only, {@code decode}: stock viewer
 * decode only) is a development switch for A/B measurements in one boot.
 */
public final class WaveAttachOpen {
    static final String TAG = "WaveAttach";
    static final boolean MARKS = Log.isLoggable(TAG, Log.DEBUG);

    private WaveAttachOpen() {}

    public static void mark(String stage) {
        if (MARKS) Log.d(TAG, stage + " " + SystemClock.uptimeMillis());
    }

    private static String stockSwitch() {
        return Wave.prop("debug.wave.attach.stock");
    }

    /** Stock open path (persist parts, then launch) requested by the development switch. */
    static boolean stockOpen() {
        String s = stockSwitch();
        return "1".equals(s) || "open".equals(s);
    }

    /** Stock viewer decode requested by the development switch. */
    static boolean stockDecode() {
        String s = stockSwitch();
        return "1".equals(s) || "decode".equals(s);
    }

    /**
     * Entry of {@code MessageUtils.viewMmsMessageAttachment(Activity, Uri, SlideshowModel, int,
     * AsyncDialog)}. Returns true when the viewer was started here (stock code is skipped).
     */
    public static boolean view(Activity act, Uri uri, SlideshowModel slideshow, int requestCode) {
        mark("click");
        try {
            if (!(act instanceof ComposeMessageActivity) || uri == null) return false;
            if (!"content".equals(uri.getScheme()) || !"mms".equals(uri.getAuthority())) return false;
            if (slideshow != null && slideshow.isSimple()) {
                SlideModel first = slideshow.get(0);
                if (first.hasVcard() || first.hasVcal()) return false;  // stock viewSimpleSlideshow
            }
            if (stockOpen()) return false;
            MessageUtils.launchSlideshowActivity(act, uri, requestCode);
            return true;
        } catch (Throwable t) {
            Log.w(TAG, "direct open failed, using stock path", t);
            return false;
        }
    }
}
