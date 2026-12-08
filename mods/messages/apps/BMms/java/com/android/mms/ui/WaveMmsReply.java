package com.android.mms.ui;

import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import android.text.TextUtils;
import android.util.Log;
import android.util.LruCache;

import com.google.android.mms.pdu.MultimediaMessagePdu;
import com.google.android.mms.pdu.PduBody;
import com.google.android.mms.pdu.PduPart;

import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Locale;

/**
 * FEAT(mms replies): a reply to one message of an MMS group arrives as a slideshow whose first
 * slide only says "Replied to a message:" (see {@link WaveMmsReplyText}). Show the reply text in
 * the bubble, the inbox and the notification, with the quoted message or a reply marker above it.
 */
public final class WaveMmsReply {
    private static final String TAG = "WaveMmsReply";
    private static final String SMIL = "application/smil";
    private static final String TEXT = "text/plain";

    // Stock notification attachment types (MessagingNotification.getAttachmentType).
    private static final int TYPE_NONE = 0;
    private static final int TYPE_IMAGE = 1;
    private static final int TYPE_VIDEO = 2;
    private static final int TYPE_AUDIO = 3;

    /** Notification type for the message whose text {@link #notificationText} just replaced. */
    private static final ThreadLocal<Object[]> NOTIFIED = new ThreadLocal<>();

    /** Parsed replies by message URI, for the row binder (which only sees the final body). */
    private static final LruCache<String, WaveMmsReplyText.Reply> REPLIES = new LruCache<>(256);

    private WaveMmsReply() {}

    /** Hook: end of the stock MMS PDU load (MessageItem$PduLoadedMessageItemCallback). */
    public static void onPduLoaded(MessageItem item, MultimediaMessagePdu pdu) {
        try {
            if (item == null || pdu == null || item.mMessageUri == null) return;
            PduBody body = pdu.getBody();
            if (body == null) return;
            List<String> texts = new ArrayList<>();
            boolean media = false;
            int n = body.getPartsNum();
            for (int i = 0; i < n; i++) {
                PduPart part = body.getPart(i);
                if (part == null) continue;
                String ct = contentType(part.getContentType());
                if (SMIL.equals(ct)) continue;
                if (TEXT.equals(ct)) {
                    byte[] data = part.getData();
                    // PduPersister reloads stored text parts as UTF-8 whatever their charset.
                    if (data != null) texts.add(new String(data, StandardCharsets.UTF_8));
                } else {
                    media = true;
                }
            }
            apply(item, WaveMmsReplyText.parse(texts), media);
        } catch (Throwable t) {
            Log.w(TAG, "onPduLoaded failed", t);
        }
    }

    /** Text-only MMS rendered from the conversation cursor: header and reply in one part. */
    static void onInlineText(MessageItem item) {
        try {
            String body = item.mBody;
            if (item.mMessageUri == null || !WaveMmsReplyText.mayBeHeader(body)) return;
            apply(item, WaveMmsReplyText.parse(Collections.singletonList(body)), false);
        } catch (Throwable t) {
            Log.w(TAG, "onInlineText failed", t);
        }
    }

    private static void apply(MessageItem item, WaveMmsReplyText.Reply reply, boolean media) {
        String key = item.mMessageUri.toString();
        if (reply == null || (reply.text.isEmpty() && !media)) {
            REPLIES.remove(key);
            return;
        }
        item.mBody = reply.text.isEmpty() ? null : reply.text;
        item.mTextContentType = TEXT;
        // Only text: one plain bubble instead of the slideshow box.
        if (!media) item.mAttachmentType = 0;
        REPLIES.put(key, reply);
    }

    /** The reply shown by this row, or null. Used by WaveMessageUi to draw the quote/marker. */
    static WaveMmsReplyText.Reply forItem(MessageItem item) {
        if (item == null || item.mMessageUri == null || !item.isMms()) return null;
        WaveMmsReplyText.Reply r = REPLIES.get(item.mMessageUri.toString());
        if (r == null) return null;
        String body = item.mBody == null ? "" : item.mBody;
        return body.equals(r.text) ? r : null;
    }

    /**
     * Hook: start of Conversation.getAttachmentInfo(Context, Uri), the MMS line stored for the
     * inbox. Returns "↩ reply" for a reply MMS, null to keep stock ("SlideShow", first text...).
     */
    public static String attachmentInfo(Context ctx, Uri uri) {
        try {
            if (ctx == null || uri == null || !"mms".equals(uri.getAuthority())) return null;
            Stored s = stored(ctx, uri);
            return s == null ? null : s.preview();
        } catch (Throwable t) {
            Log.w(TAG, "attachmentInfo failed", t);
            return null;
        }
    }

    /**
     * Hook: MMS notification text. A reply header becomes "↩ reply", or "↩ Picture" for a photo
     * without a caption. {@link #notificationType} then fixes the attachment label.
     */
    public static String notificationText(Context ctx, Uri uri, String text) {
        NOTIFIED.remove();
        if (!WaveMmsReplyText.mayBeHeader(text)) return text;
        try {
            Stored s = stored(ctx, uri);
            String preview = s == null ? null : s.preview();
            if (preview == null) return text;
            NOTIFIED.set(new Object[] {uri, s.notificationType()});
            return preview;
        } catch (Throwable t) {
            Log.w(TAG, "notificationText failed", t);
            return text;
        }
    }

    /**
     * Hook: the notification's attachment type, right after {@link #notificationText}. Stock
     * labels a reply "Slideshow" (it has two slides): a text reply gets no label, a photo or
     * video reply with a caption its media label. Other messages keep {@code type}.
     */
    public static int notificationType(Uri uri, int type) {
        Object[] n = NOTIFIED.get();
        NOTIFIED.remove();
        return n != null && n[0] == uri ? (Integer) n[1] : type;
    }

    /** "↩ reply" for the newest MMS of a thread when it is a reply, else null. Off the UI thread. */
    static String latestPreview(Context ctx, long threadId) {
        long id = -1;
        try (Cursor c = ctx.getContentResolver().query(Uri.parse("content://mms"),
                new String[] {"_id"}, "thread_id=?", new String[] {Long.toString(threadId)},
                "date DESC LIMIT 1")) {
            if (c != null && c.moveToFirst()) id = c.getLong(0);
        } catch (Throwable ignored) {}
        if (id <= 0) return null;
        Stored s = stored(ctx, Uri.parse("content://mms/" + id));
        return s == null ? null : s.preview();
    }

    /** A stored MMS: its reply (if it is one) and the kind of its first media part. */
    static final class Stored {
        final WaveMmsReplyText.Reply reply;
        /** First media part: TYPE_IMAGE/VIDEO/AUDIO, TYPE_NONE for another kind, -1 for none. */
        final int media;

        Stored(WaveMmsReplyText.Reply reply, int media) {
            this.reply = reply;
            this.media = media;
        }

        /** "↩ reply", "↩ Picture" for media without a caption, or null (not a reply). */
        String preview() {
            return WaveMmsReplyText.preview(reply, media < 0 ? null : MEDIA_LABELS[media]);
        }

        int notificationType() {
            return reply.text.isEmpty() || media < 0 ? TYPE_NONE : media;
        }
    }

    private static final String[] MEDIA_LABELS = {"Attachment", "Picture", "Video", "Audio"};

    /** Parses a stored MMS from its parts, or null when it has no text. */
    static Stored stored(Context ctx, Uri uri) {
        List<String> texts = null;
        int media = -1;
        try (Cursor c = ctx.getContentResolver().query(Uri.parse(uri.toString() + "/part"),
                new String[] {"ct", "text"}, null, null, "_id ASC")) {
            while (c != null && c.moveToNext()) {
                String ct = lower(c.getString(0));
                if (ct == null || SMIL.equals(ct)) continue;
                if (!TEXT.equals(ct)) {
                    if (media < 0) media = ct.startsWith("image/") ? TYPE_IMAGE
                            : ct.startsWith("video/") ? TYPE_VIDEO
                            : ct.startsWith("audio/") ? TYPE_AUDIO : TYPE_NONE;
                    continue;
                }
                String t = c.getString(1);
                if (TextUtils.isEmpty(t)) continue;
                if (texts == null) texts = new ArrayList<>();
                texts.add(t);
            }
        } catch (Throwable t) {
            Log.w(TAG, "stored parts failed", t);
        }
        if (texts == null) return null;
        WaveMmsReplyText.Reply reply = WaveMmsReplyText.parse(texts);
        return reply == null ? null : new Stored(reply, media);
    }

    private static String contentType(byte[] ct) {
        return ct == null ? null : lower(new String(ct, StandardCharsets.ISO_8859_1));
    }

    private static String lower(String s) {
        if (s == null) return null;
        int semi = s.indexOf(';');
        return (semi >= 0 ? s.substring(0, semi) : s).trim().toLowerCase(Locale.ROOT);
    }
}
