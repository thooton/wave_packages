package com.android.mms.data;

import android.app.Activity;
import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import android.os.Looper;

import com.android.mms.ExceedMessageSizeException;
import com.android.mms.model.SlideshowModel;
import com.android.mms.ui.ComposeMessageActivity;
import com.android.mms.wave.imsg.MediaClient;
import com.google.android.mms.pdu.SendReq;

import java.nio.charset.StandardCharsets;
import java.util.Arrays;

/** Local attachment policy. The stock MMS limits are never changed globally. */
public final class WaveIMessageAttachments {
    public static final int LIMIT_ERROR = -8;
    public static final String LIMIT_MESSAGE = "iMessage attachments can total up to 30 MiB.";
    // Local-only marker in the existing MMS message-class column. A marked row must never
    // reach the carrier PduComposer, even after the app restarts or the recipient changes.
    public static final String MESSAGE_CLASS = "wave-imessage-only";
    public static final String CARRIER_OUTBOX_SELECTION = "(m_cls IS NULL OR m_cls != '" + MESSAGE_CLASS + "')";
    private static final byte[] CLASS_BYTES = MESSAGE_CLASS.getBytes(StandardCharsets.US_ASCII);
    private static final ThreadLocal<WorkingMessage> ASYNC_ATTACHMENT = new ThreadLocal<>();
    private static final ThreadLocal<SizeCheck> ATTACHING = new ThreadLocal<>();

    private static final class SizeCheck {
        boolean exceeded;
    }

    private WaveIMessageAttachments() {}

    /** Capture the current composer route on the UI thread before stock dispatches a photo or video worker. */
    public static Runnable wrapAsyncAttachment(ComposeMessageActivity activity, WorkingMessage message, Runnable work) {
        if (message == null || !activity.waveCanUseIMessage()) return work;
        return () -> {
            WorkingMessage previous = ASYNC_ATTACHMENT.get();
            ASYNC_ATTACHMENT.set(message);
            try {
                work.run();
            } finally {
                if (previous == null) ASYNC_ATTACHMENT.remove();
                else ASYNC_ATTACHMENT.set(previous);
            }
        };
    }

    static int attach(WorkingMessage message, Activity activity, int type, Uri uri, boolean append) {
        boolean eligible = type >= 1 && type <= 3 && uri != null
                && (ASYNC_ATTACHMENT.get() == message || (activity instanceof ComposeMessageActivity
                && Looper.myLooper() == Looper.getMainLooper()
                && ((ComposeMessageActivity) activity).waveCanUseIMessage()));
        if (!eligible) {
            int result = message.waveSetAttachment(type, uri, append);
            SlideshowModel slideshow = message.getSlideshow();
            if (result == 0 && !message.hasAttachment() && slideshow != null) {
                slideshow.waveIMessageOnly = false;
            }
            return result;
        }
        SizeCheck previous = ATTACHING.get();
        SizeCheck check = new SizeCheck();
        ATTACHING.set(check);
        try {
            int result = message.waveSetAttachment(type, uri, append);
            if (result != 0 && check.exceeded) return LIMIT_ERROR;
            SlideshowModel slideshow = message.getSlideshow();
            if (result == 0 && slideshow != null) slideshow.waveIMessageOnly = true;
            return result;
        } finally {
            if (previous == null) ATTACHING.remove();
            else ATTACHING.set(previous);
        }
    }

    /** Only replaces the stock check during a synchronous photo/video/audio attachment. */
    public static boolean checkAttachmentSize(int current, int added) {
        SizeCheck check = ATTACHING.get();
        if (check == null || current < 0 || added < 0) return false;
        if ((long) current + added > MediaClient.OUTGOING_MESSAGE_LIMIT) {
            check.exceeded = true;
            throw new ExceedMessageSizeException(LIMIT_MESSAGE);
        }
        return true;
    }

    public static boolean isIMessageOnly(SendReq req) {
        return Arrays.equals(CLASS_BYTES, req.getMessageClass());
    }

    public static void markIMessageOnly(SendReq req) {
        req.setMessageClass(CLASS_BYTES.clone());
    }

    static void restore(Context context, Uri uri, SlideshowModel slideshow) {
        if (slideshow != null) slideshow.waveIMessageOnly = isIMessageOnly(context, uri);
    }

    public static boolean isIMessageOnly(Context context, Uri uri) {
        try (Cursor cursor = context.getContentResolver().query(uri, new String[]{"m_cls"}, null, null, null)) {
            return cursor != null && cursor.moveToFirst() && MESSAGE_CLASS.equals(cursor.getString(0));
        }
    }

    static void write(SlideshowModel slideshow, SendReq req) {
        if (slideshow.waveIMessageOnly) markIMessageOnly(req);
        else req.setMessageClass("personal".getBytes(StandardCharsets.US_ASCII));
    }

    /** Preserve local send intent when the stock sender prepares an existing outbox/draft row. */
    public static void setCarrierMessageClass(SendReq req, byte[] messageClass) {
        if (!isIMessageOnly(req)) req.setMessageClass(messageClass);
    }
}
