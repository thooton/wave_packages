#!/usr/bin/env python3
"""MMS group replies ("Replied to a message:" slide + reply slide) show the reply inline.

Runs WaveMmsReplyText (pure Java) against representative reply MMS samples and against
ordinary slideshows that must stay untouched, then checks the smali hooks that feed it.
The samples follow how Google Messages and iPhones are reported to send a reply into an MMS
group (a readable header part, then the reply); no handset captures were available.
"""
import re
import subprocess
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
SOURCE = ROOT / "apps/BMms/java/com/android/mms/ui/WaveMmsReplyText.java"
GLUE = ROOT / "apps/BMms/java/com/android/mms/ui/WaveMmsReply.java"
SMALI = ROOT / "apps/BMms/apktool/smali/com/android/mms"

TEST = r'''
package com.android.mms.ui;
import java.util.Arrays;

public class MmsReplyTest {
    static int failures;

    static void check(String name, boolean ok, String detail) {
        if (!ok) { failures++; System.out.println("FAIL " + name + ": " + detail); }
    }

    /** Expect a reply with this sender, quote and text (null quote/sender = none). */
    static void reply(String name, String sender, String quote, String text, String... parts) {
        WaveMmsReplyText.Reply r = WaveMmsReplyText.parse(Arrays.asList(parts));
        if (r == null) { check(name, false, "not recognized as a reply"); return; }
        check(name + " sender", eq(sender, r.sender), "sender=" + r.sender);
        check(name + " quote", eq(quote, r.quote), "quote=" + r.quote);
        check(name + " text", eq(text, r.text), "text=" + r.text);
    }

    static void plain(String name, String... parts) {
        WaveMmsReplyText.Reply r = WaveMmsReplyText.parse(Arrays.asList(parts));
        check(name, r == null, r == null ? "" : "parsed as reply: text=" + r.text + " quote=" + r.quote);
    }

    static boolean eq(String a, String b) { return a == null ? b == null : a.equals(b); }

    public static void main(String[] a) {
        // Google Messages MMS fallback: header slide, reply slide.
        reply("generic", null, null, "On my way", "Replied to a message:", "On my way");
        reply("generic no colon", null, null, "On my way", "Replied to a message", "On my way");
        reply("lowercase", null, null, "ok", "replied to a message:", "ok");
        reply("named", "Alex", null, "Sounds good", "Alex replied to a message:", "Sounds good");
        reply("named two words", "Alex Kim", null, "Sure", "Alex Kim replied to a message:", "Sure");
        reply("named no colon", "Mom", null, "Love you", "Mom replied to a message", "Love you");
        reply("your message", null, null, "Yes", "Replied to your message:", "Yes");
        reply("replied to message", null, null, "k", "Replied to message:", "k");
        reply("photo", null, null, "lol", "Replied to a photo:", "lol");
        reply("arrow lead", null, null, "yep", "\u21AA Replied to a message:", "yep");
        reply("bom and blank parts", null, null, "yep", "\uFEFFReplied to a message:", "  ", "yep\n");
        // The header names the replied-to message.
        reply("curly quote", null, "See you at 6", "On my way",
                "Replied to \u201CSee you at 6\u201D", "On my way");
        reply("straight quote colon", null, "Dinner?", "Yes!", "Replied to \"Dinner?\":", "Yes!");
        reply("named quote", "Sam", "Who's driving?", "Me",
                "Sam replied to \u201CWho's driving?\u201D", "Me");
        reply("message then quote", null, "See you at 6", "On my way",
                "Replied to a message: \u201CSee you at 6\u201D", "On my way");
        reply("truncated quote", null, "Are you coming to the\u2026", "Yes",
                "Replied to \u201CAre you coming to the\u2026\u201D", "Yes");
        reply("quote with quotes", null, "She said \u201Chi\u201D", "ha",
                "Replied to \u201CShe said \u201Chi\u201D\u201D", "ha");
        // Quoted message on its own slide between header and reply.
        reply("quote part", null, "See you at 6", "On my way",
                "Replied to a message:", "\u201CSee you at 6\u201D", "On my way");
        // Reply text over several slides, and in the header part under the header line.
        reply("multi slide", null, null, "first\nsecond", "Replied to a message:", "first", "second");
        reply("same part", null, "Dinner?", "Yes please", "Replied to \u201CDinner?\u201D\nYes please");
        reply("same part generic", null, null, "Yes please\nat 7", "Replied to a message:\nYes please\nat 7");
        // Media-only reply: header text, the reply is a photo (caller keeps the media).
        reply("media only", null, null, "", "Replied to a message:");

        // Ordinary messages and slideshows must stay as they are.
        plain("two slides", "Happy birthday!", "Here are photos from the party");
        plain("sentence first person", "I replied to your message:", "ok");
        plain("sentence she", "So she replied to my message", "lol");
        plain("sentence punct", "Wait. Bob replied to a message:", "what");
        plain("instruction", "Reply to this message:", "Pick a time");
        plain("mid sentence", "Have you replied to a message from the school yet?", "pls check");
        plain("long name", "My friend from work who I met replied to a message:", "x");
        plain("single text", "Replied to a message about dinner, see below");
        plain("empty", "", " ");
        plain("named same part no colon", "Bob replied to a message\nhi");

        check("mayBeHeader yes", WaveMmsReplyText.mayBeHeader("Alex replied to a message:"), "");
        check("mayBeHeader no", !WaveMmsReplyText.mayBeHeader("See you at 6"), "");
        check("mayBeHeader null", !WaveMmsReplyText.mayBeHeader(null), "");
        check("preview", "\u21A9 On my way soon".equals(WaveMmsReplyText.preview(
                WaveMmsReplyText.parse(Arrays.asList("Replied to a message:", "On my way\nsoon")))), "");
        check("preview media only", WaveMmsReplyText.preview(
                WaveMmsReplyText.parse(Arrays.asList("Replied to a message:"))) == null, "");
        check("preview media label", "\u21A9 Picture".equals(WaveMmsReplyText.preview(
                WaveMmsReplyText.parse(Arrays.asList("Replied to a message:")), "Picture")), "");
        check("preview text over label", "\u21A9 look".equals(WaveMmsReplyText.preview(
                WaveMmsReplyText.parse(Arrays.asList("Replied to a message:", "look")), "Picture")), "");
        check("preview not reply", WaveMmsReplyText.preview(null, "Picture") == null, "");

        if (failures > 0) { System.out.println(failures + " failure(s)"); System.exit(1); }
    }
}
'''

# Host doubles for the Android and framework types WaveMmsReply touches.
STUBS = {
    "android/content/Context.java": """
package android.content;
public class Context {
    public final ContentResolver resolver = new ContentResolver();
    public ContentResolver getContentResolver() { return resolver; }
}
""",
    "android/content/ContentResolver.java": """
package android.content;
import android.database.Cursor;
import android.net.Uri;
import java.util.*;
public class ContentResolver {
    /** content://mms/<id>/part rows: {ct, text}. */
    public final Map<String, List<String[]>> parts = new HashMap<>();
    public Cursor query(Uri u, String[] p, String s, String[] a, String o) {
        if (u.toString().equals("content://mms")) {
            return new Cursor(Collections.singletonList(new String[] {"7"}));
        }
        List<String[]> rows = parts.get(u.toString());
        return new Cursor(rows == null ? new ArrayList<String[]>() : rows);
    }
}
""",
    "android/database/Cursor.java": """
package android.database;
import java.util.List;
public class Cursor implements AutoCloseable {
    private final List<String[]> rows; private int i = -1;
    public Cursor(List<String[]> rows) { this.rows = rows; }
    public boolean moveToNext() { return ++i < rows.size(); }
    public boolean moveToFirst() { i = 0; return !rows.isEmpty(); }
    public String getString(int c) { return rows.get(i)[c]; }
    public long getLong(int c) { return Long.parseLong(rows.get(i)[c]); }
    public void close() {}
}
""",
    "android/net/Uri.java": """
package android.net;
public class Uri {
    private final String s;
    private Uri(String s) { this.s = s; }
    public static Uri parse(String s) { return new Uri(s); }
    public String getAuthority() { String t = s.substring(s.indexOf("://") + 3); int i = t.indexOf('/'); return i < 0 ? t : t.substring(0, i); }
    public String toString() { return s; }
}
""",
    "android/text/TextUtils.java": """
package android.text;
public class TextUtils {
    public static boolean isEmpty(CharSequence s) { return s == null || s.length() == 0; }
}
""",
    "android/util/Log.java": """
package android.util;
public class Log {
    public static int w(String t, String m, Throwable e) { throw new AssertionError(m, e); }
}
""",
    "android/util/LruCache.java": """
package android.util;
import java.util.HashMap;
public class LruCache<K, V> {
    private final HashMap<K, V> m = new HashMap<>();
    public LruCache(int n) {}
    public V get(K k) { return m.get(k); }
    public V put(K k, V v) { return m.put(k, v); }
    public V remove(K k) { return m.remove(k); }
}
""",
    "com/google/android/mms/pdu/PduPart.java": """
package com.google.android.mms.pdu;
public class PduPart {
    private final byte[] ct, data;
    public PduPart(String ct, String data) {
        this.ct = ct.getBytes(java.nio.charset.StandardCharsets.ISO_8859_1);
        this.data = data == null ? null : data.getBytes(java.nio.charset.StandardCharsets.UTF_8);
    }
    public byte[] getContentType() { return ct; }
    public byte[] getData() { return data; }
}
""",
    "com/google/android/mms/pdu/PduBody.java": """
package com.google.android.mms.pdu;
import java.util.*;
public class PduBody {
    public final List<PduPart> parts = new ArrayList<>();
    public int getPartsNum() { return parts.size(); }
    public PduPart getPart(int i) { return parts.get(i); }
}
""",
    "com/google/android/mms/pdu/MultimediaMessagePdu.java": """
package com.google.android.mms.pdu;
public class MultimediaMessagePdu {
    public final PduBody body = new PduBody();
    public PduBody getBody() { return body; }
}
""",
    "com/android/mms/ui/MessageItem.java": """
package com.android.mms.ui;
public class MessageItem {
    String mBody, mTextContentType;
    int mAttachmentType;
    android.net.Uri mMessageUri;
    public boolean isMms() { return true; }
}
""",
}

GLUE_TEST = r'''
package com.android.mms.ui;
import android.content.Context;
import android.net.Uri;
import com.google.android.mms.pdu.*;
import java.util.Arrays;

public class MmsReplyGlueTest {

    static MessageItem load(String uri, String body, int type, String... ctText) {
        MultimediaMessagePdu pdu = new MultimediaMessagePdu();
        for (int i = 0; i < ctText.length; i += 2) pdu.body.parts.add(new PduPart(ctText[i], ctText[i + 1]));
        MessageItem mi = new MessageItem();
        mi.mMessageUri = Uri.parse(uri);
        mi.mBody = body; // what stock took from slide 0
        mi.mAttachmentType = type;
        WaveMmsReply.onPduLoaded(mi, pdu);
        return mi;
    }

    static void eq(String name, Object want, Object got) {
        if (want == null ? got != null : !want.equals(got)) {
            throw new AssertionError(name + ": want " + want + ", got " + got);
        }
    }

    public static void main(String[] a) {
        String smil = "<smil><body><par><text src=\"t1.txt\"/></par><par><text src=\"t2.txt\"/></par></body></smil>";
        // Text-only reply slideshow: one text bubble with the reply, marker (no quote).
        MessageItem mi = load("content://mms/11", "Replied to a message:", 4,
                "application/smil", smil, "text/plain", "Replied to a message:", "text/plain", "On my way");
        eq("text body", "On my way", mi.mBody);
        eq("text type", 0, mi.mAttachmentType);
        WaveMmsReplyText.Reply r = WaveMmsReply.forItem(mi);
        eq("text reply kept", "On my way", r == null ? null : r.text);
        eq("text no quote", null, r.quote);

        // Header names the message: quote shown above the reply.
        mi = load("content://mms/12", "x", 4, "text/plain; charset=utf-8", "Replied to \u201CSee you at 6\u201D",
                "text/plain", "On my way");
        eq("quote", "See you at 6", WaveMmsReply.forItem(mi).quote);

        // Reply with a photo: keep the media and the slideshow type, drop the header text.
        mi = load("content://mms/13", "Replied to a message:", 4, "application/smil", smil,
                "text/plain", "Replied to a message:", "image/jpeg", null, "text/plain", "look");
        eq("media body", "look", mi.mBody);
        eq("media type", 4, mi.mAttachmentType);
        mi = load("content://mms/14", "Replied to a message:", 4,
                "text/plain", "Replied to a message:", "image/jpeg", null);
        eq("photo only body", null, mi.mBody);
        eq("photo only type", 4, mi.mAttachmentType);

        // Ordinary slideshow: untouched.
        mi = load("content://mms/15", "Happy birthday!", 4, "application/smil", smil,
                "text/plain", "Happy birthday!", "image/jpeg", null, "text/plain", "From the party");
        eq("plain body", "Happy birthday!", mi.mBody);
        eq("plain type", 4, mi.mAttachmentType);
        eq("plain no reply", null, WaveMmsReply.forItem(mi));
        // A lone header with nothing else stays as stock showed it.
        mi = load("content://mms/16", "Replied to a message:", 0, "text/plain", "Replied to a message:");
        eq("lone header", "Replied to a message:", mi.mBody);
        eq("lone header no reply", null, WaveMmsReply.forItem(mi));

        // A row whose body later changed no longer gets the marker.
        mi = load("content://mms/17", "x", 4, "text/plain", "Replied to a message:", "text/plain", "hey");
        mi.mBody = "something else";
        eq("stale", null, WaveMmsReply.forItem(mi));

        // Header and reply in one text part (provider inline-text rows).
        mi = new MessageItem();
        mi.mMessageUri = Uri.parse("content://mms/18");
        mi.mBody = "Replied to \u201CDinner?\u201D\nYes";
        WaveMmsReply.onInlineText(mi);
        eq("inline body", "Yes", mi.mBody);
        eq("inline quote", "Dinner?", WaveMmsReply.forItem(mi).quote);
        mi.mBody = "Plain text MMS";
        mi.mMessageUri = Uri.parse("content://mms/19");
        WaveMmsReply.onInlineText(mi);
        eq("inline plain", "Plain text MMS", mi.mBody);

        // Stored messages: inbox line and notification text.
        Context ctx = new Context();
        ctx.resolver.parts.put("content://mms/7/part", Arrays.asList(
                new String[] {"application/smil", smil}, new String[] {"text/plain", "Alex replied to a message:"},
                new String[] {"text/plain", "On my way"}));
        ctx.resolver.parts.put("content://mms/8/part", Arrays.asList(
                new String[] {"text/plain", "Happy birthday!"}, new String[] {"image/jpeg", null}));
        eq("inbox reply", "\u21A9 On my way", WaveMmsReply.attachmentInfo(ctx, Uri.parse("content://mms/7")));
        eq("inbox plain", null, WaveMmsReply.attachmentInfo(ctx, Uri.parse("content://mms/8")));
        eq("inbox sms", null, WaveMmsReply.attachmentInfo(ctx, Uri.parse("content://sms")));
        eq("latest", "\u21A9 On my way", WaveMmsReply.latestPreview(ctx, 3));
        eq("notification", "\u21A9 On my way", WaveMmsReply.notificationText(ctx,
                Uri.parse("content://mms/7"), "Alex replied to a message:"));
        eq("notification plain", "Happy birthday!", WaveMmsReply.notificationText(ctx,
                Uri.parse("content://mms/8"), "Happy birthday!"));
        eq("notification null", null, WaveMmsReply.notificationText(ctx, Uri.parse("content://mms/8"), null));

        // Notification label: a text reply has none (stock says "Slideshow"), a captioned photo
        // reply is a picture, a photo-only reply says so in its text. Others keep stock's type.
        Uri u7 = Uri.parse("content://mms/7");
        WaveMmsReply.notificationText(ctx, u7, "Alex replied to a message:");
        eq("type text reply", 0, WaveMmsReply.notificationType(u7, 4));
        eq("type consumed", 4, WaveMmsReply.notificationType(u7, 4));
        ctx.resolver.parts.put("content://mms/9/part", Arrays.asList(
                new String[] {"application/smil", smil}, new String[] {"text/plain", "Replied to a message:"},
                new String[] {"image/jpeg", null}, new String[] {"text/plain", "Look"}));
        Uri u9 = Uri.parse("content://mms/9");
        eq("photo reply text", "\u21A9 Look", WaveMmsReply.notificationText(ctx, u9, "Replied to a message:"));
        eq("type photo reply", 1, WaveMmsReply.notificationType(u9, 4));
        ctx.resolver.parts.put("content://mms/10/part", Arrays.asList(
                new String[] {"text/plain", "Replied to a message:"}, new String[] {"video/mp4", null}));
        Uri u10 = Uri.parse("content://mms/10");
        eq("video only text", "\u21A9 Video", WaveMmsReply.notificationText(ctx, u10, "Replied to a message:"));
        eq("type video only", 0, WaveMmsReply.notificationType(u10, 4));
        eq("inbox video only", "\u21A9 Video", WaveMmsReply.attachmentInfo(ctx, u10));
        Uri u8 = Uri.parse("content://mms/8");
        WaveMmsReply.notificationText(ctx, u8, "Happy birthday!");
        eq("type plain", 1, WaveMmsReply.notificationType(u8, 1));
        WaveMmsReply.notificationText(ctx, u7, "Alex replied to a message:");
        eq("type other uri", 4, WaveMmsReply.notificationType(u8, 4));
        // A cached "↩ reply" (WavePerf) keeps its cached type.
        WaveMmsReply.notificationText(ctx, u7, "\u21A9 On my way");
        eq("type cached", 0, WaveMmsReply.notificationType(u7, 0));
    }
}
'''


def instructions(body):
    lines = (re.sub(r'\s+#.*$', '', l).strip() for l in body.splitlines())
    return [l for l in lines if l and not l.startswith(('#', '.line', '.prologue', '.locals', '.param', '.end param'))]


def method(path, signature):
    text = path.read_text()
    m = re.search(r'\n\.method [^\n]*' + re.escape(signature) + r'\n(.*?)\n\.end method', text, re.S)
    assert m, f'{signature} not found in {path.name}'
    return instructions(m.group(1))


def check_hooks():
    hook = 'Lcom/android/mms/ui/WaveMmsReply;->'
    # PDU load: after the stock first-slide body is set, before the size is read.
    code = method(SMALI / 'ui/MessageItem$PduLoadedMessageItemCallback.smali',
                  'onItemLoaded(Ljava/lang/Object;Ljava/lang/Throwable;)V')
    i = next(n for n, l in enumerate(code) if hook + 'onPduLoaded' in l)
    assert code[i - 2] == ':cond_7', code[i - 3:i + 1]
    assert code[i].startswith('invoke-static {v6, v0}'), code[i]
    assert 'MessageItem;->mMessageSize:I' in '\n'.join(code[i:i + 12])
    assert sum(hook in l for l in code) == 1
    # Inbox line: first thing in getAttachmentInfo(Context, Uri).
    code = method(SMALI / 'data/Conversation.smali',
                  'getAttachmentInfo(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;')
    assert code[0].startswith('invoke-static {p0, p1}, ' + hook + 'attachmentInfo'), code[0]
    assert code[1:5] == ['move-result-object v0', 'if-eqz v0, :wave_not_reply',
                         'return-object v0', ':wave_not_reply'], code[1:5]
    # Notification text: rewritten before WavePerf remembers it.
    code = method(SMALI / 'transaction/MessagingNotification.smali',
                  'addMmsNotificationInfos(Landroid/content/Context;Ljava/util/Set;Ljava/util/SortedSet;)V')
    i = next(n for n, l in enumerate(code) if hook + 'notificationText' in l)
    assert code[i - 3:i] == [':cond_4', 'move-object/from16 v2, p0', 'move-object/from16 v3, v16'], code[i - 3:i]
    assert code[i + 1] == 'move-result-object v5'
    assert code[i + 2].startswith('invoke-static {v3, v14}, ' + hook + 'notificationType'), code[i + 2]
    assert code[i + 3] == 'move-result v14'
    assert 'WavePerf;->mmsRemember' in code[i + 4]


def main():
    with tempfile.TemporaryDirectory() as tmp:
        tmp = Path(tmp)
        pkg = tmp / 'src/com/android/mms/ui'
        pkg.mkdir(parents=True)
        (pkg / 'MmsReplyTest.java').write_text(TEST)
        subprocess.run(['javac', '--release', '8', '-Xlint:-options', '-encoding', 'UTF-8', '-d', str(tmp / 'out'),
                        str(SOURCE), str(pkg / 'MmsReplyTest.java')], check=True)
        subprocess.run(['java', '-cp', str(tmp / 'out'), 'com.android.mms.ui.MmsReplyTest'], check=True)
        # The Android glue, against host doubles of the framework types.
        glue = tmp / 'glue'
        for rel, src in STUBS.items():
            (glue / rel).parent.mkdir(parents=True, exist_ok=True)
            (glue / rel).write_text(src)
        (glue / 'com/android/mms/ui/MmsReplyGlueTest.java').write_text(GLUE_TEST)
        sources = [str(p) for p in glue.rglob('*.java')] + [str(SOURCE), str(GLUE)]
        subprocess.run(['javac', '--release', '8', '-Xlint:-options', '-encoding', 'UTF-8',
                        '-d', str(tmp / 'glue_out')] + sources, check=True)
        subprocess.run(['java', '-ea', '-cp', str(tmp / 'glue_out'),
                        'com.android.mms.ui.MmsReplyGlueTest'], check=True)
    check_hooks()
    print('mms_reply_test: OK')


if __name__ == '__main__':
    main()
