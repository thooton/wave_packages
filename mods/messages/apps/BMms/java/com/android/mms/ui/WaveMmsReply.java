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
            return WaveMmsReplyText.preview(parseStored(ctx, uri));
        } catch (Throwable t) {
            Log.w(TAG, "attachmentInfo failed", t);
            return null;
        }
    }

    /** Hook: MMS notification text. A reply header becomes "↩ reply". */
    public static String notificationText(Context ctx, Uri uri, String text) {
        if (!WaveMmsReplyText.mayBeHeader(text)) return text;
        try {
            String preview = WaveMmsReplyText.preview(parseStored(ctx, uri));
            return preview != null ? preview : text;
        } catch (Throwable t) {
            Log.w(TAG, "notificationText failed", t);
            return text;
        }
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
        return WaveMmsReplyText.preview(parseStored(ctx, Uri.parse("content://mms/" + id)));
    }

    /** Parses a stored MMS from its text parts. */
    static WaveMmsReplyText.Reply parseStored(Context ctx, Uri uri) {
        List<String> texts = textParts(ctx, uri);
        return texts == null ? null : WaveMmsReplyText.parse(texts);
    }

    /** The text parts of a stored MMS in order, or null when there are none. */
    static List<String> textParts(Context ctx, Uri uri) {
        List<String> texts = null;
        try (Cursor c = ctx.getContentResolver().query(Uri.parse(uri.toString() + "/part"),
                new String[] {"ct", "text"}, null, null, "_id ASC")) {
            while (c != null && c.moveToNext()) {
                if (!TEXT.equals(lower(c.getString(0)))) continue;
                String t = c.getString(1);
                if (TextUtils.isEmpty(t)) continue;
                if (texts == null) texts = new ArrayList<>();
                texts.add(t);
            }
        } catch (Throwable t) {
            Log.w(TAG, "textParts failed", t);
        }
        return texts;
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
