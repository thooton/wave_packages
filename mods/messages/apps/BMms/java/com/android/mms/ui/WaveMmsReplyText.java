package com.android.mms.ui;

import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * Recognizes the MMS fallback that phones send for a reply to one message of a group chat.
 *
 * MMS has no field for "this answers message X". When Google Messages (or an iPhone) sends a
 * reply into an MMS group, it puts a readable header first and the reply after it, usually as a
 * separate text part on its own slide:
 *
 *   part 1: "Replied to a message:"            or "Alex replied to a message:"
 *           "Replied to “See you at 6”"        or "Replied to "See you at 6":"
 *   part 2: the reply itself ("On my way")
 *
 * Some senders put the quoted message in its own part between the two, or the reply on the lines
 * under the header in the same part. Pure Java with no Android types, so the host tests run it.
 */
public final class WaveMmsReplyText {
    private WaveMmsReplyText() {}

    /** A parsed reply. {@code quote} is the replied-to text when the header names it, else null. */
    public static final class Reply {
        public final String sender;
        public final String quote;
        public final String text;

        Reply(String sender, String quote, String text) {
            this.sender = sender;
            this.quote = quote;
            this.text = text;
        }
    }

    // Arrows and markers some senders put in front of the header.
    private static final String LEAD = "[\\s\\u21A9\\u21AA\\u2934\\u2935\\u21B3\\u27A5\\u2937>]*";
    private static final String VERB = "(?:replied|replying|responded|in\\s+reply)\\s+to";
    private static final String OBJECT = "(?:(?:a|an|the|your|their|his|her|this|that|my)\\s+)?"
            + "(?:message|text|msg|comment|photo|picture|image|video|voice\\s+message"
            + "|audio\\s+message|audio|attachment|link|sticker|gif|location|contact)";
    // Opening and closing quote characters: “” „“ "" ‘’ '' «» ‹› 「」.
    private static final String OPEN = "[\\u201C\\u201E\\u201F\"\\u2018\\u201A'\\u00AB\\u2039\\u300C]";
    private static final String CLOSE = "[\\u201D\\u201C\"\\u2019\\u2018'\\u00BB\\u203A\\u300D]";

    /** "[Name ]replied to a message[:][ “quote”][:]" — the quote is optional. */
    private static final Pattern GENERIC = Pattern.compile(
            "^" + LEAD + "(?:(.{1,60}?)\\s+)?" + VERB + "\\s+" + OBJECT
                    + "(?:\\s+(?:from|by)\\s+[^:\\n]{1,60}?)?\\s*[:\\uFF1A.]?\\s*"
                    + "(?:" + OPEN + "([\\s\\S]*)" + CLOSE + "\\s*[:\\uFF1A]?\\s*)?$",
            Pattern.CASE_INSENSITIVE | Pattern.UNICODE_CASE);

    /** "[Name ]replied to “quote”[:]" — the header names the message by its text. */
    private static final Pattern QUOTED = Pattern.compile(
            "^" + LEAD + "(?:(.{1,60}?)\\s+)?" + VERB + "\\s+" + OPEN + "([\\s\\S]*)" + CLOSE
                    + "\\s*[:\\uFF1A]?\\s*$",
            Pattern.CASE_INSENSITIVE | Pattern.UNICODE_CASE);

    /** A part that is only a quotation: the replied-to message on its own slide. */
    private static final Pattern QUOTE_PART = Pattern.compile(
            "^" + OPEN + "([\\s\\S]+)" + CLOSE + "$");

    /** Words a sentence, not a contact name, puts before "replied to". */
    private static final java.util.Set<String> NOT_A_NAME = new java.util.HashSet<>(
            java.util.Arrays.asList("i", "we", "you", "they", "he", "she", "it", "who", "someone",
                    "everyone", "nobody", "just", "also", "finally", "never", "already", "then",
                    "and", "but", "so", "have", "has", "had", "not", "u"));

    /** Cheap check before loading any parts: could this text be a reply header? */
    public static boolean mayBeHeader(String s) {
        if (s == null) return false;
        String head = s.substring(0, Math.min(s.length(), 120)).toLowerCase(Locale.ROOT);
        return (head.contains("repl") || head.contains("respond")) && head.contains(" to");
    }

    /**
     * Header of one whole text part, or of the first line of a part ({@code wholePart} false).
     * Returns {sender, quote} or null when it is not a header.
     */
    static String[] header(String line, boolean wholePart) {
        if (line == null) return null;
        String s = line.trim();
        if (s.isEmpty() || s.length() > 600) return null;
        Matcher m = GENERIC.matcher(s);
        if (!m.matches()) {
            m = QUOTED.matcher(s);
            if (!m.matches()) return null;
        }
        String sender = clean(m.group(1));
        String quote = clean(m.group(2));
        boolean colon = s.endsWith(":") || s.endsWith("\uFF1A");
        // "I replied to your message" in an ordinary slideshow must stay text: a named header
        // on the first line of a longer text needs the colon or a quote.
        if (sender != null) {
            if (!colon && quote == null && !wholePart) return null;
            String[] words = sender.split("\\s+");
            if (sender.indexOf('\n') >= 0 || words.length > 5) return null;
            if (NOT_A_NAME.contains(words[words.length - 1].toLowerCase(Locale.ROOT))) return null;
            for (int i = 0; i < sender.length(); i++) {
                if (".!?;".indexOf(sender.charAt(i)) >= 0) return null;
            }
        }
        return new String[] {sender, quote};
    }

    private static String clean(String s) {
        if (s == null) return null;
        String t = s.trim();
        return t.isEmpty() ? null : t;
    }

    /**
     * Parses the text parts of one MMS, in message order. Returns null unless the first text is a
     * reply header. {@code Reply.text} is empty when nothing follows the header (the reply is a
     * photo or other media, or the message is just the header); callers decide what to show.
     */
    public static Reply parse(List<String> parts) {
        if (parts == null) return null;
        List<String> texts = new ArrayList<>();
        for (String p : parts) {
            if (p == null) continue;
            String t = trimEnd(stripBom(p));
            if (!t.trim().isEmpty()) texts.add(t);
        }
        if (texts.isEmpty()) return null;

        String first = texts.get(0).trim();
        String[] h = header(first, true);
        String rest0 = null;
        if (h == null) {
            // Header on the first line, reply below it in the same part.
            int nl = first.indexOf('\n');
            if (nl <= 0) return null;
            h = header(first.substring(0, nl), false);
            if (h == null) return null;
            rest0 = first.substring(nl + 1).trim();
        }

        String quote = h[1];
        int from = 1;
        if (quote == null && rest0 == null && texts.size() >= 3) {
            Matcher q = QUOTE_PART.matcher(texts.get(1).trim());
            if (q.matches()) {
                quote = clean(q.group(1));
                from = 2;
            }
        }
        StringBuilder reply = new StringBuilder();
        if (rest0 != null && !rest0.isEmpty()) reply.append(rest0);
        for (int i = from; i < texts.size(); i++) {
            String t = texts.get(i).trim();
            if (t.isEmpty()) continue;
            if (reply.length() > 0) reply.append('\n');
            reply.append(t);
        }
        return new Reply(h[0], quote, reply.toString());
    }

    /** One-line preview for the inbox and notifications: "↩ reply". */
    public static String preview(Reply r) {
        return preview(r, null);
    }

    /** Inbox/notification line: "↩ reply", else "↩ " + the media label of a media-only reply. */
    public static String preview(Reply r, String mediaLabel) {
        if (r == null) return null;
        if (r.text.isEmpty()) return mediaLabel == null ? null : "\u21A9 " + mediaLabel;
        return "\u21A9 " + r.text.replace('\n', ' ').trim();
    }

    private static String stripBom(String s) {
        return s.length() > 0 && s.charAt(0) == '\uFEFF' ? s.substring(1) : s;
    }

    private static String trimEnd(String s) {
        int end = s.length();
        while (end > 0 && (s.charAt(end - 1) <= ' ' || s.charAt(end - 1) == '\u00A0')) end--;
        return s.substring(0, end);
    }
}
