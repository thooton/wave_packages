package com.android.mms.ui;

import android.content.ContentUris;
import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import android.os.SystemClock;
import android.provider.Telephony;
import android.telephony.PhoneNumberUtils;
import android.text.Spannable;
import android.text.Spanned;
import android.text.SpannedString;
import android.text.TextUtils;
import android.text.style.URLSpan;
import android.text.util.Linkify;
import android.text.method.LinkMovementMethod;
import android.util.AttributeSet;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.widget.TextView;

import com.android.mms.MmsApp;
import com.android.mms.data.Contact;
import com.android.mms.data.ContactList;
import com.android.mms.util.WaveLaunch;
import com.android.mms.util.PduLoaderManager;

import java.util.ArrayList;
import java.util.List;
import java.util.WeakHashMap;
import java.util.regex.Matcher;

/**
 * PERF(contact updates): ComposeMessageActivity is a Contact.UpdateListener. Stock posts a full
 * refresh (title + MessageListAdapter.notifyDataSetChanged) for every contact the app looks up,
 * in any conversation. After a cold start the app looks up the contacts of every conversation,
 * so an open conversation got one refresh per contact (74 in a row on the test phone). Each
 * refresh drops every MessageItem, which cancels the MMS loads in flight, so MMS rows stayed
 * empty for seconds.
 *
 * Now updates are coalesced (one refresh posted at a time; the rest join it) and the refresh is
 * skipped when none of the updated contacts is a recipient of the open conversation.
 */
public final class WaveComposePerf {
    private WaveComposePerf() {}

    private static final class Pending {
        final ArrayList<Contact> contacts = new ArrayList<>();
        final long since = SystemClock.uptimeMillis();
    }

    private static final WeakHashMap<Object, Pending> PENDING = new WeakHashMap<>();
    /** A refresh not run after this long is presumed dropped: post a new one (> reveal MAX_WAIT_MS). */
    private static final long STALE_MS = 4000;

    /** onUpdate (any thread): true = post the stock refresh, false = an earlier one will cover it. */
    public static boolean queue(Object activity, Contact c) {
        synchronized (PENDING) {
            Pending p = PENDING.get(activity);
            if (p != null && SystemClock.uptimeMillis() - p.since < STALE_MS) {
                p.contacts.add(c);
                return false;
            }
            p = new Pending();
            p.contacts.add(c);
            PENDING.put(activity, p);
            return true;
        }
    }

    /** Message list query token (ComposeMessageActivity.MESSAGE_LIST_QUERY_TOKEN). */
    private static final int MESSAGE_LIST_QUERY_TOKEN = 9527;
    /** Newest MMS rows to start loading: a full screen and a bit. */
    private static final int PREFETCH = 10;

    /**
     * PERF(mms rows): BackgroundQueryHandler.onQueryComplete (main thread), before the cursor goes
     * to the adapter. Stock starts each MMS row's PDU load only when that row is inflated and
     * bound, one by one on the main thread; this starts the newest ones (the rows shown first)
     * right away so they load while the rows are built. Same loader and caches as the rows use,
     * so a row that binds later just picks up the result.
     */
    public static void prefetch(int token, Cursor c) {
        if (token != MESSAGE_LIST_QUERY_TOKEN) return;
        WaveLaunch.mark("history_received");
        if (c == null || c.isClosed()) return;
        try {
            warmPdus(collectPduWarmups(c, PREFETCH));
        } catch (RuntimeException e) {
            Log.w("Mms", "prefetch", e);
        }
    }

    static final class PduWarmup {
        final long id;
        final boolean slideshow;
        PduWarmup(long id, boolean slideshow) {
            this.id = id;
            this.slideshow = slideshow;
        }
    }

    /** Safe on a worker with a private cursor; never retain a cursor or message body. */
    static List<PduWarmup> collectPduWarmups(Cursor c, int limit) {
        List<PduWarmup> result = null;
        int iType = c.getColumnIndex("transport_type");
        int iId = c.getColumnIndex("_id");
        int iMType = c.getColumnIndex("m_type");
        if (iType < 0 || iId < 0 || iMType < 0) return java.util.Collections.emptyList();
        int iText = c.getColumnIndex("wave_text");
        int iFrom = c.getColumnIndex("wave_from");
        int pos = c.getPosition();
        try {
            int count = c.getCount();
            for (int i = count - 1; i >= Math.max(0, count - PREFETCH); i--) {
                if (result != null && result.size() >= limit) break;
                if (!c.moveToPosition(i)) break;
                if (!"mms".equals(c.getString(iType))) continue;
                int mType = c.getInt(iMType);
                if (WaveTextMms.ready(c, iText, iFrom, mType)) continue;
                if (result == null) result = new ArrayList<PduWarmup>(limit);
                result.add(new PduWarmup(c.getLong(iId), mType != 130));
            }
        } finally {
            c.moveToPosition(pos);
        }
        return result == null ? java.util.Collections.<PduWarmup>emptyList() : result;
    }

    /** PduLoaderManager owns an unsynchronized callback queue; call only on the UI thread. */
    static void warmPdus(List<PduWarmup> requests) {
        if (requests.isEmpty()) return;
        PduLoaderManager loader = MmsApp.getApplication().getPduLoaderManager();
        if (loader == null) return;
        for (PduWarmup request : requests) {
            Uri uri = ContentUris.withAppendedId(Telephony.Mms.CONTENT_URI, request.id);
            loader.getPdu(uri, request.slideshow, null);
        }
    }

    /**
     * PERF(mms rows): MessageListAdapter's inflater. The rows' TextViews have autoLink="all", whose
     * street-address part (Linkify.MAP_ADDRESSES) goes through WebView.findAddress and so starts
     * the whole WebView (Chromium) on the main thread the first time, ~0.8 s on this phone.
     * Keep the same views and the stock web/e-mail/phone linking; supply street links ourselves.
     */
    public static LayoutInflater rowInflater(LayoutInflater base) {
        if (base == null) return null;
        try {
            LayoutInflater li = base.cloneInContext(base.getContext());
            if (li.getFactory() != null || li.getFactory2() != null) return base;
            li.setFactory2(new LayoutInflater.Factory2() {
                @Override public View onCreateView(View parent, String name, Context c, AttributeSet a) {
                    if ("TextView".equals(name)) return new RowTextView(c, a);
                    // PERF(long message): the bubble of a very tall message is drawn in slices.
                    if ("LinearLayout".equals(name) && WaveTallBubble.isBlock(c, a)) {
                        return new WaveTallBubble.Block(c, a);
                    }
                    return null;
                }
                @Override public View onCreateView(String name, Context c, AttributeSet a) {
                    return onCreateView(null, name, c, a);
                }
            });
            return li;
        } catch (Throwable t) {
            Log.w("Mms", "rowInflater", t);
            return base;
        }
    }

    /**
     * The links autoLink would add to text: effective Linkify mask (stock web/e-mail/phone, skipped
     * when the text can't contain them) plus {@link Linkify#MAP_ADDRESSES} when our street matcher
     * should run. Single-pass ASCII character scan: skips Linkify & PhoneNumberUtil on normal prose
     * (including sentences ending with '.' or times like "3:45"!).
     */
    static int linkMask(CharSequence text, int baseLinkMask, boolean linkStreets) {
        boolean hasUrlHint = false;
        boolean hasAt = false;
        boolean hasNonAscii = false;
        int digits = 0;
        int len = text.length();
        for (int i = 0; i < len; i++) {
            char ch = text.charAt(i);
            if (ch >= 0x80) {
                hasNonAscii = true;
                break;
            }
            if (ch >= '0' && ch <= '9') {
                digits++;
            } else if (ch == '.') {
                if (i + 1 < len) {
                    char nx = text.charAt(i + 1);
                    if ((nx >= 'a' && nx <= 'z') || (nx >= 'A' && nx <= 'Z')) {
                        hasUrlHint = true;
                    }
                }
            } else if (ch == ':') {
                if (i + 1 < len && text.charAt(i + 1) == '/') {
                    hasUrlHint = true;
                }
            } else if (ch == '@') {
                if (i > 0 && i + 1 < len) {
                    hasAt = true;
                }
            }
        }

        int effectiveMask = 0;
        if ((baseLinkMask & Linkify.WEB_URLS) != 0 && (hasUrlHint || hasNonAscii)) {
            effectiveMask |= Linkify.WEB_URLS;
        }
        if ((baseLinkMask & Linkify.EMAIL_ADDRESSES) != 0 && hasAt && (hasUrlHint || hasNonAscii)) {
            effectiveMask |= Linkify.EMAIL_ADDRESSES;
        }
        if ((baseLinkMask & Linkify.PHONE_NUMBERS) != 0 && (digits >= 5 || hasNonAscii)) {
            effectiveMask |= Linkify.PHONE_NUMBERS;
        }
        if (linkStreets && (digits > 0 || hasNonAscii)) {
            effectiveMask |= Linkify.MAP_ADDRESSES;
        }
        return effectiveMask;
    }

    /** Replaces the framework's WebView-backed street detection and skips Linkify on plain text. */
    public static class RowTextView extends TextView {
        // TextView.<init> calls setText() before subclass field initializers run, so these fields
        // must stay zero-initialized (no `= ...`) or post-super initializers would overwrite them.
        private boolean maskLoaded;
        private boolean textReady;
        private int baseLinkMask;
        private boolean linkStreets;
        /** PERF(long message): the body shown when it is exceptionally long (WaveLongBody), else null. */
        private String longKey;
        private CharSequence longSource;
        private int longMask;
        private WaveLongBody.Window window;

        public RowTextView(Context c, AttributeSet a) {
            super(c, a);
        }

        @Override
        public void setText(CharSequence text, BufferType type) {
            if (!maskLoaded) {
                int mask = getAutoLinkMask(); // Also called by the TextView constructor.
                if ((mask & Linkify.MAP_ADDRESSES) != 0) {
                    linkStreets = true;
                    mask &= ~Linkify.MAP_ADDRESSES;
                }
                baseLinkMask = mask;
                maskLoaded = true;
            }
            // Never short-circuit before the first super.setText(): TextView.<init> starts with
            // mText="" and mTransformed=null, so skipping super.setText("", NORMAL) leaves
            // mTransformed null and crashes BoringLayout.isBoring() in onMeasure().
            if (textReady && type == BufferType.NORMAL && WaveLongBody.isBodyView(getId())
                    && WaveLongBody.isLong(text) && getMovementMethod() == null && !getLinksClickable()
                    && !isTextSelectable() && getFilters().length == 0) {
                setLongText(text, type);
                return;
            }
            longKey = null;
            longSource = null;
            if (textReady && text instanceof String && type == BufferType.NORMAL && text.equals(getText())) {
                return;
            }
            if ((baseLinkMask == 0 && !linkStreets) || TextUtils.isEmpty(text)) {
                if (getAutoLinkMask() != 0) setAutoLinkMask(0);
                super.setText(text, type);
                textReady = true;
                return;
            }

            int mask = linkMask(text, baseLinkMask, linkStreets);
            int effectiveMask = mask & ~Linkify.MAP_ADDRESSES;
            // PERF(scroll): skip Linkify's phone pass (and its telephony binder calls) when its
            // number finder finds no number here; see WaveScroll.
            if ((effectiveMask & Linkify.PHONE_NUMBERS) != 0 && !WaveScroll.mayLinkPhone(text)) {
                effectiveMask &= ~Linkify.PHONE_NUMBERS;
            }
            if (getAutoLinkMask() != effectiveMask) {
                setAutoLinkMask(effectiveMask);
            }

            Matcher addresses = (mask & Linkify.MAP_ADDRESSES) != 0
                    ? WaveStreetAddress.matches(text) : null;
            if (addresses == null || !addresses.find()) {
                super.setText(text, type);
                textReady = true;
                return;
            }
            // Add geo spans after stock Linkify (which replaces pre-existing URLSpans).
            super.setText(text, type == BufferType.NORMAL ? BufferType.SPANNABLE : type);
            textReady = true;
            if (!(getText() instanceof Spannable)) return;
            Spannable displayed = (Spannable) getText();
            if (displayed.length() != text.length()) return; // Input filters changed offsets.
            boolean linked = false;
            do {
                int start = addresses.start(), end = addresses.end();
                if (displayed.getSpans(start, end, URLSpan.class).length != 0) continue;
                displayed.setSpan(new URLSpan("geo:0,0?q=" + Uri.encode(addresses.group())), start, end,
                        Spannable.SPAN_EXCLUSIVE_EXCLUSIVE);
                linked = true;
            } while (addresses.find());
            if (linked && getLinksClickable() && !isTextSelectable()) {
                setMovementMethod(LinkMovementMethod.getInstance());
            }
        }

        /** Keep the existing text/layout on identical rebinds, including its original styling. */
        private void setLongText(CharSequence text, BufferType type) {
            String key = text.toString();
            CharSequence source = text instanceof Spanned ? SpannedString.valueOf(text) : key;
            if (source.equals(longSource)) return;
            int mask = linkMask(source, baseLinkMask, linkStreets);
            if (getAutoLinkMask() != 0) setAutoLinkMask(0);
            WaveLongBody.Links links = mask == 0 ? null : WaveLongBody.cachedLinks(key, mask);
            longKey = key;
            longSource = source;
            longMask = mask;
            super.setText(WaveLongBody.shown(source, mask, links), type);
            if (mask != 0 && links == null) WaveLongBody.findLinks(this, key, mask);
        }

        /** Main thread: install links only if the recycled view still shows this body. */
        void onLinks(String key, int mask, WaveLongBody.Links links) {
            if (mask == longMask && key.equals(longKey) && links.count() > 0) {
                super.setText(WaveLongBody.shown(longSource, mask, links), BufferType.NORMAL);
            }
        }

        @Override
        protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
            if (longKey != null) {
                widthMeasureSpec = WaveLongBody.exactWidth(this, widthMeasureSpec, getSuggestedMinimumWidth());
            }
            super.onMeasure(widthMeasureSpec, heightMeasureSpec);
        }

        @Override
        protected void onDraw(android.graphics.Canvas canvas) {
            if (window == null && getHeight() > WaveLongBody.TALL_PX && WaveLongBody.isBodyView(getId())) {
                window = new WaveLongBody.Window(this);
            }
            boolean clipped = window != null && window.clip(canvas);
            try {
                super.onDraw(canvas);
            } finally {
                if (clipped) window.restore(canvas);
            }
        }

        @Override
        protected void onDetachedFromWindow() {
            if (window != null) window.detach();
            super.onDetachedFromWindow();
        }
    }

    /** The refresh runnable (main thread): true = refresh, false = no recipient changed. */
    public static boolean drain(Object activity, ContactList recipients) {
        Pending p;
        synchronized (PENDING) {
            p = PENDING.remove(activity);
        }
        if (p == null || recipients == null || recipients.isEmpty()) return true;
        for (Contact c : p.contacts) {
            if (c == null) return true;
            String n = c.getNumber();
            for (Contact r : recipients) {
                if (r == c) return true;
                String rn = r == null ? null : r.getNumber();
                if (TextUtils.isEmpty(n) || TextUtils.isEmpty(rn)) continue;
                if (n.equals(rn)) return true;
                if (tail(n).equals(tail(rn)) && PhoneNumberUtils.compare(n, rn)) return true;
            }
        }
        return false;
    }

    /** Last 7 digits (cheap pre-check; PhoneNumberUtils.compare is slow). */
    private static String tail(String s) {
        StringBuilder b = new StringBuilder(7);
        for (int i = s.length() - 1; i >= 0 && b.length() < 7; i--) {
            char ch = s.charAt(i);
            if (ch >= '0' && ch <= '9') b.append(ch);
        }
        return b.toString();
    }
}
