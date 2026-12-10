package com.android.mms.ui;

import android.app.Activity;
import android.content.Context;
import android.content.SharedPreferences;
import android.database.Cursor;
import android.graphics.Bitmap;
import android.graphics.BitmapShader;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.media.AudioManager;
import android.media.MediaMetadataRetriever;
import android.media.MediaPlayer;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.preference.PreferenceManager;
import android.text.SpannableString;
import android.text.Spanned;
import android.text.TextUtils;
import android.text.style.RelativeSizeSpan;
import android.util.Log;
import android.util.LruCache;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.TextView;
import android.widget.Toast;

import com.android.mms.wave.WaveIMessageDb;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.WeakHashMap;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * FEAT(imessage): conversation row polish for MessageListItem.
 *
 * Keeps Sonim's exact native message bubbles on normal text rows while adding:
 * - Rounded aspect-preserving inline photos, stickers, videos (with centered play badge and
 *   duration pill), and 2-column multi-media grids (suppressing stock's 56x56/3-box/13KB clutter).
 * - Native Sonim Material inline Voice Message row with direct in-chat playback on OK/click
 *   (no separate details screen needed) and live progress bar + elapsed timer.
 * - Indented accent-bar Reply Quote block for inline replies.
 * - Subtle "Edited" label in the bubble footer instead of raw " (edited)" in body text.
 * - 1.6.0+ unsent messages keep text, media and tapbacks inside a softened dashed-outline bubble
 *   with an "Unsent" footer tag; legacy pre-1.6.0 rows render as a quiet ghost pill.
 * - Centered subtle system lines for iMessage group notices.
 */
public final class WaveMessageUi {
    private static final String TAG = "WaveMsgUi";

    // Stock resource IDs (pinned resources.arsc)
    private static final int ID_LIST_PARENT = 0x7f0f00d1;
    private static final int ID_MESSAGE_BLOCK = 0x7f0f00d2;
    private static final int ID_TEXT_TOP = 0x7f0f00d3;
    private static final int ID_SUBJECT_TEXT = 0x7f0f00d4;
    private static final int ID_TEXT_BOTTOM = 0x7f0f00d5;
    private static final int ID_ATTACH_FOOTER = 0x7f0f00d7;
    private static final int ID_DATE_VIEW = 0x7f0f00da;
    private static final int ID_MMS_MULTI_VIEW = 0x7f0f00eb;
    private static final int ID_MMS_VIEW = 0x7f0f00ed;
    private static final int ID_PLAY_AUDIO = 0x7f0f00f2;
    private static final int ID_PLAY_VIDEO_PIC = 0x7f0f00f5;

    // Synthetic IDs for views we add inside message_block (vertical LinearLayout)
    private static final int ID_WAVE_MEDIA = 0x57420001;
    private static final int ID_WAVE_QUOTE = 0x57420002;
    private static final int ID_WAVE_FILE = 0x57420003;

    // Tag keys for saving original stock metrics/drawables on recycled rows
    private static final int TAG_ORIG_BLOCK_MARGINS = 0x57420101;
    private static final int TAG_ORIG_BLOCK_PAD = 0x57420102;
    private static final int TAG_BOUND_URI = 0x57420103;
    private static final int TAG_ORIG_PARENT_MARGINS = 0x57420104;
    private static final int TAG_ORIG_BLOCK_BG = 0x57420105;
    private static final int TAG_CUSTOM_BG = 0x57420106;
    private static final int TAG_ORIG_TEXT_PAD = 0x57420107;
    private static final int TAG_ORIG_TEXT_COLOR = 0x57420108;
    private static final int TAG_ORIG_DATE_COLOR = 0x5742010a;
    private static final int TAG_ROW_HOLDER = 0x5742010b;
    private static final int TAG_MEDIA_KEY = 0x5742010c;

    private static final int STYLE_NOTICE = 1 << 0;
    private static final int STYLE_BODY = 1 << 1;
    private static final int STYLE_DATE_COLOR = 1 << 2;
    private static final int STYLE_BLOCK_PAD = 1 << 3;
    private static final int STYLE_MEDIA = 1 << 4;
    private static final int STYLE_QUOTE = 1 << 5;
    private static final int STYLE_CUSTOM_BG = 1 << 6;
    private static final int STYLE_FILE = 1 << 7;
    /** "[File: name, 2.5 MB]" (size optional), the line iMessage files with no preview are stored as. */
    private static final Pattern FILE_LINE = Pattern.compile(
            "^\\[File: (.+?)(?:, ([0-9][0-9.]* (?:bytes|KB|MB|GB)))?\\]$");

    // Stock MessageListItem.bind() text size: (int) pref_key_zoom_message, default 14sp
    // (MmsConfig.mZoomMessage is a constant true on this build).
    private static final String PREF_ZOOM_MESSAGE = "pref_key_zoom_message";
    private static final float STOCK_BODY_SP = 14f;
    private static volatile SharedPreferences sPrefs;
    private static volatile int sCachedBodySp = -1;
    private static final SharedPreferences.OnSharedPreferenceChangeListener sZoomListener =
            new SharedPreferences.OnSharedPreferenceChangeListener() {
                @Override
                public void onSharedPreferenceChanged(SharedPreferences sp, String key) {
                    if (PREF_ZOOM_MESSAGE.equals(key)) {
                        int spVal = (int) sp.getFloat(PREF_ZOOM_MESSAGE, STOCK_BODY_SP);
                        sCachedBodySp = spVal > 0 ? spVal : (int) STOCK_BODY_SP;
                    }
                }
            };

    private static final String UNSENT_TEXT = "This message was unsent";
    private static final String EDITED_SUFFIX = " (edited)";
    private static final String REPLY_PREFIX = "\u21A9 \u201C";
    private static final String MMS_REPLY_MARKER = "\u21A9 Replied to a message";
    private static final Pattern E164_PAT = Pattern.compile("\\+[1-9][0-9]{7,14}");

    private static final int COLOR_FALLBACK_ACCENT = 0xFF0099CC;

    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final ExecutorService META_EXEC = Executors.newFixedThreadPool(2);
    private static final ExecutorService IO_EXEC = Executors.newFixedThreadPool(2);
    private static final Set<Long> IN_FLIGHT_META =
            Collections.synchronizedSet(new java.util.HashSet<Long>());
    private static final Set<String> IN_FLIGHT_THUMB =
            Collections.synchronizedSet(new java.util.HashSet<String>());
    private static volatile Typeface sMediumTypeface;

    private static Typeface mediumTypeface() {
        Typeface tf = sMediumTypeface;
        if (tf == null) {
            tf = Typeface.create("sans-serif-medium", Typeface.NORMAL);
            sMediumTypeface = tf;
        }
        return tf;
    }

    /** Cached view references and dirty-style bitmask per recycled MessageListItem. */
    private static final class RowHolder {
        final MessageListItem row;
        final View listParent;
        final LinearLayout block;
        final TextView bottomTv;
        final TextView topTv;
        final TextView dateTv;
        final View metaRow;
        final TextView subjTv;
        // Stock MMS views are lazily inflated from ViewStubs, so re-resolve while null.
        View mmsView;
        View playAudio;
        View playVideoPic;
        View mmsMultiView;
        View attachFooter;
        LinearLayout mediaHost;
        QuoteView quoteView;
        FileCardsView fileView;
        TextView fileHiddenTv;
        boolean metricsSaved;
        int styledFlags;

        RowHolder(MessageListItem row, LinearLayout block) {
            this.row = row;
            this.listParent = row.findViewById(ID_LIST_PARENT);
            this.block = block;
            this.bottomTv = (TextView) block.findViewById(ID_TEXT_BOTTOM);
            this.topTv = (TextView) block.findViewById(ID_TEXT_TOP);
            this.dateTv = (TextView) block.findViewById(ID_DATE_VIEW);
            this.metaRow = (dateTv != null && dateTv.getParent() instanceof View)
                    ? (View) dateTv.getParent() : null;
            this.subjTv = (TextView) block.findViewById(ID_SUBJECT_TEXT);
            this.mmsView = row.findViewById(ID_MMS_VIEW);
            this.playAudio = row.findViewById(ID_PLAY_AUDIO);
            this.playVideoPic = row.findViewById(ID_PLAY_VIDEO_PIC);
            this.mmsMultiView = row.findViewById(ID_MMS_MULTI_VIEW);
            this.attachFooter = row.findViewById(ID_ATTACH_FOOTER);
        }
    }

    // --- In-chat Voice Message Player state ---
    private static MediaPlayer sVoicePlayer;
    private static Uri sVoiceUri;
    private static boolean sVoicePlaying = false;
    private static boolean sVoicePrepared = false;
    private static int sVoicePosMs = 0;
    private static int sVoiceDurMs = 0;
    private static final Set<InlineVoiceView> VOICE_VIEWS =
            Collections.newSetFromMap(new WeakHashMap<InlineVoiceView, Boolean>());

    private static final Runnable VOICE_TICK = new Runnable() {
        @Override
        public void run() {
            if (sVoicePlayer == null || !sVoicePrepared || !sVoicePlaying) return;
            try {
                sVoicePosMs = sVoicePlayer.getCurrentPosition();
                sVoiceDurMs = sVoicePlayer.getDuration();
                invalidateVoiceViews();
                MAIN.postDelayed(this, 80);
            } catch (Throwable ignored) {}
        }
    };

    static final class MediaPart {
        final Uri uri;
        final String mime;
        final String name;
        final boolean isImage;
        final boolean isVideo;
        final boolean isAudio;
        final boolean isSticker;

        MediaPart(Uri uri, String mime, String name) {
            this.uri = uri;
            this.mime = mime;
            this.name = name;
            this.isImage = mime.startsWith("image/");
            this.isVideo = mime.startsWith("video/");
            this.isAudio = mime.startsWith("audio/") || "application/ogg".equals(mime);
            String low = name == null ? "" : name.toLowerCase(Locale.ROOT);
            this.isSticker = "image/png".equals(mime) && (low.contains("sticker") || low.contains("imsg"));
        }
    }

    static final class MediaMeta {
        final List<MediaPart> parts;
        MediaMeta(List<MediaPart> parts) { this.parts = parts; }
    }

    private static final LruCache<Long, MediaMeta> META_CACHE = new LruCache<>(200);
    private static final LruCache<String, Bitmap> THUMB_CACHE = new LruCache<String, Bitmap>(3 * 1024 * 1024) {
        @Override
        protected int sizeOf(String key, Bitmap value) {
            return value == null ? 0 : value.getByteCount();
        }
    };
    private static final LruCache<String, Integer> DUR_CACHE = new LruCache<>(200);
    private static final java.util.HashMap<Long, ArrayList<Runnable>> PENDING_META_REBINDS =
            new java.util.HashMap<>();

    private static void queueMetaRebind(long mmsId, Runnable r) {
        synchronized (PENDING_META_REBINDS) {
            ArrayList<Runnable> list = PENDING_META_REBINDS.get(mmsId);
            if (list == null) {
                list = new ArrayList<>(2);
                PENDING_META_REBINDS.put(mmsId, list);
            }
            list.add(r);
        }
    }

    private static void flushMetaRebinds(long mmsId, boolean hasParts) {
        ArrayList<Runnable> list;
        synchronized (PENDING_META_REBINDS) {
            list = PENDING_META_REBINDS.remove(mmsId);
        }
        if (hasParts && list != null) {
            for (int i = 0; i < list.size(); i++) {
                MAIN.post(list.get(i));
            }
        }
    }

    private WaveMessageUi() {}

    // --- In-chat voice message playback ---

    /**
     * Called from WaveTapbacks.onItemClick (ComposeMessageActivity$79.onItemClick).
     * If the clicked row is a single voice/audio message, toggles playback right inside the
     * conversation bubble instead of opening AttachmentViewActivity.
     */
    public static boolean onItemClick(Activity act, MessageListItem row) {
        try {
            if (act == null || row == null) return false;
            MessageItem mi = row.getMessageItem();
            if (mi == null || !mi.isMms() || mi.mMsgId <= 0) return false;
            MediaMeta meta = META_CACHE.get(mi.mMsgId);
            if (meta == null) {
                meta = queryMediaMeta(act.getApplicationContext(), mi.mMsgId);
                if (!meta.parts.isEmpty()) META_CACHE.put(mi.mMsgId, meta);
            }
            if (meta.parts.size() != 1 || !meta.parts.get(0).isAudio) return false;
            toggleVoicePlayback(act.getApplicationContext(), meta.parts.get(0).uri);
            return true;
        } catch (Throwable t) {
            Log.w(TAG, "voice click failed", t);
            return false;
        }
    }

    private static void toggleVoicePlayback(final Context app, final Uri uri) {
        if (uri == null) return;
        // Same voice message -> toggle play / pause
        if (uri.equals(sVoiceUri) && sVoicePlayer != null && sVoicePrepared) {
            try {
                if (sVoicePlayer.isPlaying()) {
                    sVoicePlayer.pause();
                    sVoicePlaying = false;
                    MAIN.removeCallbacks(VOICE_TICK);
                } else {
                    if (sVoiceDurMs > 0 && sVoicePosMs >= sVoiceDurMs - 150) {
                        sVoicePlayer.seekTo(0);
                        sVoicePosMs = 0;
                    }
                    sVoicePlayer.start();
                    sVoicePlaying = true;
                    MAIN.removeCallbacks(VOICE_TICK);
                    MAIN.post(VOICE_TICK);
                }
                invalidateVoiceViews();
                return;
            } catch (Throwable t) {
                Log.w(TAG, "voice toggle failed", t);
                stopVoicePlayback();
            }
        }

        // Different voice message (or fresh start)
        stopVoicePlayback();
        sVoiceUri = uri;
        sVoicePlaying = false;
        sVoicePrepared = false;
        sVoicePosMs = 0;
        Integer cachedDur = DUR_CACHE.get(uri.toString());
        sVoiceDurMs = cachedDur != null && cachedDur > 0 ? cachedDur : 0;

        try {
            final MediaPlayer mp = new MediaPlayer();
            sVoicePlayer = mp;
            mp.setAudioStreamType(AudioManager.STREAM_MUSIC);
            mp.setDataSource(app, uri);
            mp.setOnPreparedListener(p -> {
                if (sVoicePlayer != p) return;
                sVoicePrepared = true;
                sVoiceDurMs = p.getDuration();
                if (sVoiceDurMs > 0) DUR_CACHE.put(uri.toString(), sVoiceDurMs);
                sVoicePosMs = 0;
                p.start();
                sVoicePlaying = true;
                invalidateVoiceViews();
                MAIN.removeCallbacks(VOICE_TICK);
                MAIN.post(VOICE_TICK);
            });
            mp.setOnCompletionListener(p -> {
                if (sVoicePlayer != p) return;
                sVoicePlaying = false;
                sVoicePosMs = 0;
                MAIN.removeCallbacks(VOICE_TICK);
                invalidateVoiceViews();
            });
            mp.setOnErrorListener((p, what, extra) -> {
                if (sVoicePlayer != p) return true;
                stopVoicePlayback();
                Toast.makeText(app, "Couldn't play voice message", Toast.LENGTH_SHORT).show();
                return true;
            });
            mp.prepareAsync();
            invalidateVoiceViews();
        } catch (Throwable t) {
            Log.w(TAG, "voice start failed", t);
            stopVoicePlayback();
            Toast.makeText(app, "Couldn't play voice message", Toast.LENGTH_SHORT).show();
        }
    }

    /** Called from ComposeMessageActivity.onPause() to stop in-chat voice playback cleanly. */
    public static void stopVoicePlayback() {
        MAIN.removeCallbacks(VOICE_TICK);
        MediaPlayer mp = sVoicePlayer;
        sVoicePlayer = null;
        sVoiceUri = null;
        sVoicePlaying = false;
        sVoicePrepared = false;
        sVoicePosMs = 0;
        sVoiceDurMs = 0;
        if (mp != null) {
            try { mp.stop(); } catch (Throwable ignored) {}
            try { mp.release(); } catch (Throwable ignored) {}
        }
        invalidateVoiceViews();
    }

    private static void invalidateVoiceViews() {
        for (InlineVoiceView v : VOICE_VIEWS) {
            if (v != null) v.invalidate();
        }
    }

    // --- Stock MMS suppression ---

    public static boolean suppressStockMms(MessageListItem row) {
        try {
            if (row == null) return false;
            MessageItem mi = row.getMessageItem();
            if (mi == null || !mi.isMms() || mi.mMsgId <= 0) return false;
            MediaMeta cached = META_CACHE.get(mi.mMsgId);
            boolean handled;
            if (cached != null) {
                handled = !cached.parts.isEmpty();
            } else {
                handled = (mi.mAttachmentType >= 1 && mi.mAttachmentType <= 4);
            }
            if (!handled) return false;
            RowHolder h = (RowHolder) row.getTag(TAG_ROW_HOLDER);
            if (h == null) {
                View blockView = row.findViewById(ID_MESSAGE_BLOCK);
                if (blockView instanceof LinearLayout) {
                    h = new RowHolder(row, (LinearLayout) blockView);
                    row.setTag(TAG_ROW_HOLDER, h);
                }
            }
            if (h != null) {
                hideStockMmsViews(h);
            }
            return true;
        } catch (Throwable t) {
            return false;
        }
    }

    // --- Row binding ---

    private static volatile int sShowDateSent = -1;
    private static volatile android.text.style.ForegroundColorSpan sHighlightColorSpan;
    private static volatile android.graphics.drawable.Drawable sSendBtnBg;
    private static volatile android.graphics.drawable.Drawable sSendBtnIcon;
    private static final int TAG_SEND_DEFAULT_APPLIED = 0x57440006;

    /** Cached immutable ForegroundColorSpan for MessageListItem.<init>() (avoids per-row JNI getColor + alloc). */
    public static android.text.style.ForegroundColorSpan getHighlightColorSpan(Context ctx) {
        android.text.style.ForegroundColorSpan span = sHighlightColorSpan;
        if (span == null && ctx != null) {
            span = new android.text.style.ForegroundColorSpan(ctx.getResources().getColor(0x7f080002));
            sHighlightColorSpan = span;
        }
        return span;
    }

    /** Cached default send button drawables avoiding repeated getDrawable()/setBackground()/setImageDrawable() on onResume(). */
    public static void applyDefaultSendButton(Context ctx, android.widget.ImageButton btn) {
        if (ctx == null || btn == null) return;
        if (Boolean.TRUE.equals(btn.getTag(TAG_SEND_DEFAULT_APPLIED))) return;
        android.graphics.drawable.Drawable bg = sSendBtnBg;
        android.graphics.drawable.Drawable icon = sSendBtnIcon;
        if (bg == null || icon == null) {
            android.content.res.Resources res = ctx.getResources();
            if (bg == null) {
                bg = res.getDrawable(0x7f0200fe);
                sSendBtnBg = bg;
            }
            if (icon == null) {
                icon = res.getDrawable(0x7f0200ff);
                sSendBtnIcon = icon;
            }
        }
        if (bg != null) btn.setBackground(bg.getConstantState() != null ? bg.getConstantState().newDrawable(ctx.getResources()) : bg);
        if (icon != null) btn.setImageDrawable(icon);
        btn.setScaleType(android.widget.ImageView.ScaleType.CENTER);
        btn.setTag(TAG_SEND_DEFAULT_APPLIED, Boolean.TRUE);
    }

    /** Set view visibility only when changed to avoid redundant View.setFlags() per row bind. */
    public static void setVisibilityIfChanged(View v, int visibility) {
        if (v != null && v.getVisibility() != visibility) {
            v.setVisibility(visibility);
        }
    }

    /** Cached boolean resource 0x7f090019 (avoid JNI AssetManager lookup per incoming SMS row). */
    public static boolean showDateSent(Context ctx) {
        int v = sShowDateSent;
        if (v < 0) {
            v = ctx.getResources().getBoolean(0x7f090019) ? 1 : 0;
            sShowDateSent = v;
        }
        return v == 1;
    }

    /** Called at the end of MessageListItem.bindCommonMessage (covers initial + async PDU rebinds). */
    public static void onBindRow(MessageListItem row) {
        try {
            if (row == null) return;
            MessageItem mi = row.getMessageItem();
            if (mi == null) return;
            RowHolder h = (RowHolder) row.getTag(TAG_ROW_HOLDER);
            if (h == null) {
                View blockView = row.findViewById(ID_MESSAGE_BLOCK);
                if (!(blockView instanceof LinearLayout)) return;
                h = new RowHolder(row, (LinearLayout) blockView);
                row.setTag(TAG_ROW_HOLDER, h);
            }
            LinearLayout block = h.block;
            Context ctx = row.getContext();
            boolean isMe = mi.isMe();

            restoreNormalRow(h, ctx, isMe);

            TextView bottomTv = h.bottomTv;
            TextView topTv = h.topTv;
            TextView bodyTv = (topTv != null && topTv.getVisibility() == View.VISIBLE
                    && !TextUtils.isEmpty(topTv.getText())) ? topTv : bottomTv;
            TextView dateTv = h.dateTv;
            View metaRow = h.metaRow;

            WaveIMessageDb.Info info = mi.mMessageUri != null
                    ? WaveIMessageDb.get(ctx).infoForUri(mi.mMessageUri) : null;

            // A long body's TextView shows a preview (WaveLongMessage); parse the whole text.
            CharSequence rawCs = bodyTv != null ? WaveLongMessage.fullText(bodyTv) : null;
            String rawBody = rawCs == null ? ""
                    : (rawCs instanceof String ? (String) rawCs : rawCs.toString());

            // 1. Group event notice -> centered subtle system line
            boolean isNotice = (info != null && info.notice()) || isLegacyGroupNotice(rawBody);
            if (isNotice && !TextUtils.isEmpty(rawBody)) {
                saveOriginalMetrics(h);
                String noticeText = (info != null && !TextUtils.isEmpty(info.text))
                        ? info.text : rawBody;
                applyGroupNoticeStyle(ctx, h, bodyTv, metaRow, noticeText);
                hideStockMmsViews(h);
                return;
            }

            // 2. Unsent message:
            //    - Pre-1.6.0 legacy rows ("This message was unsent", no media) -> quiet ghost pill.
            //    - 1.6.0+ rows (FLAG_UNSENT) -> keep original message text, media & tapbacks inside
            //      a softened dashed-outline bubble with an "Unsent" footer tag.
            boolean isUnsent = (info != null && info.unsent());
            boolean isLegacyUnsent = rawBody.length() >= UNSENT_TEXT.length()
                    && (rawBody.length() == UNSENT_TEXT.length()
                            ? UNSENT_TEXT.equals(rawBody)
                            : UNSENT_TEXT.equals(rawBody.trim()));
            if (isLegacyUnsent && !isUnsent) {
                saveOriginalMetrics(h);
                applyLegacyUnsentStyle(ctx, h, bodyTv, dateTv, isMe);
                hideStockMmsViews(h);
                return;
            }

            // 3. Inline Reply Quote + Edited tag + Unsent tag + Placeholder polish
            boolean isEdited = (info != null && info.edited());
            String quote = null;
            String displayBody = rawBody;

            if (info != null && !TextUtils.isEmpty(info.quote)) {
                quote = info.quote;
                displayBody = !TextUtils.isEmpty(info.text) ? info.text : stripLegacyReply(rawBody);
            } else if (rawBody.startsWith(REPLY_PREFIX)) {
                int endQuote = rawBody.indexOf("\u201D\n", REPLY_PREFIX.length());
                if (endQuote > REPLY_PREFIX.length()) {
                    quote = rawBody.substring(REPLY_PREFIX.length(), endQuote);
                    displayBody = rawBody.substring(endQuote + 2);
                }
            }
            // MMS group reply ("Replied to a message:" slide + reply slide): quote the replied-to
            // text when the header names it, else a small reply marker. See WaveMmsReply.
            WaveMmsReplyText.Reply mmsReply = quote == null && mi.isMms()
                    ? WaveMmsReply.forItem(mi) : null;
            if (mmsReply != null) quote = mmsReply.quote;
            boolean replyMarker = mmsReply != null && quote == null;

            if (info != null && (info.edited() || info.unsent())) {
                if (!TextUtils.isEmpty(info.text) || isUnsent) {
                    displayBody = info.text;
                }
            } else {
                if (TextUtils.isEmpty(displayBody) && info != null && !TextUtils.isEmpty(info.text)) {
                    displayBody = info.text;
                }
                if (displayBody.endsWith(EDITED_SUFFIX)) {
                    isEdited = true;
                    displayBody = displayBody.substring(0, displayBody.length() - EDITED_SUFFIX.length());
                }
                if (displayBody.endsWith("\nUnsent")) {
                    isUnsent = true;
                    displayBody = displayBody.substring(0, displayBody.length() - "\nUnsent".length());
                }
            }

            if (isUnsent && TextUtils.isEmpty(displayBody.trim()) && !mi.isMms()) {
                saveOriginalMetrics(h);
                applyLegacyUnsentStyle(ctx, h, bodyTv, dateTv, isMe);
                hideStockMmsViews(h);
                return;
            }

            if (bodyTv != null) {
                if (!displayBody.equals(rawBody)) {
                    bodyTv.setText(displayBody);
                }
                // 3b. Files with no preview (PDFs, zips, ...): a card with an icon, the name and size.
                List<String[]> files = new ArrayList<>();
                String rest = splitFileLines(displayBody, files);
                if (!files.isEmpty()) {
                    bindFileCards(ctx, h, bodyTv, files, isMe);
                    displayBody = rest;
                    if (rest.trim().isEmpty()) {
                        bodyTv.setVisibility(View.GONE);
                        h.fileHiddenTv = bodyTv;
                    } else {
                        bodyTv.setText(rest);
                    }
                } else if (isAttachmentPlaceholder(displayBody)) {
                    saveOriginalMetrics(h);
                    bodyTv.setTypeface(Typeface.SANS_SERIF, Typeface.ITALIC);
                    bodyTv.setText(sized(displayBody, 13.5f));
                    bodyTv.setTextColor(isMe ? 0xFF636366 : 0xCCFFFFFF);
                    h.styledFlags |= STYLE_BODY;
                }
            }

            if (isUnsent) {
                saveOriginalMetrics(h);
                int baseFill = isMe ? 0xF2FFFFFF : ((activeAccentColor() & 0x00FFFFFF) | 0xB8000000);
                int stroke = isMe ? 0xFFB8B8BE : 0xB3FFFFFF;
                setCustomBlockBg(h, makeBubbleDrawable(ctx, isMe, baseFill, stroke, true));
            }

            if ((isEdited || isUnsent) && dateTv != null && dateTv.getVisibility() == View.VISIBLE) {
                CharSequence cur = dateTv.getText();
                String curStr = cur == null ? "" : cur.toString();
                StringBuilder sb = new StringBuilder(curStr);
                if (isEdited && !curStr.contains("Edited")) {
                    if (sb.length() > 0) sb.append("  ");
                    sb.append("Edited");
                }
                if (isUnsent && !curStr.contains("Unsent")) {
                    if (sb.length() > 0) sb.append("  ");
                    sb.append("Unsent");
                }
                dateTv.setText(sb.toString());
            }

            // 4. Inline Media (Photos, Videos, Voice messages, Multi-media) on media MMS rows
            boolean hasCustomMedia = false;
            if (mi.isMms() && mi.mAttachmentType != 0 && !mi.mWaveTextReady
                    && mi.mMessageUri != null && mi.mMsgId > 0) {
                hasCustomMedia = bindInlineMedia(row, h, mi, isMe);
            }

            // 5. Quoted reply block inside vertical LinearLayout message_block (right above text)
            QuoteView quoteView = h.quoteView;
            if (!TextUtils.isEmpty(quote) || replyMarker) {
                if (quoteView == null) {
                    quoteView = new QuoteView(ctx);
                    quoteView.setId(ID_WAVE_QUOTE);
                    int insertIdx = hasCustomMedia ? 1 : 0;
                    LinearLayout.LayoutParams qlp = new LinearLayout.LayoutParams(
                            ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
                    block.addView(quoteView, Math.min(insertIdx, block.getChildCount()), qlp);
                    h.quoteView = quoteView;
                }
                quoteView.applySpacing(mmsReply != null ? bodyTv : null, replyMarker);
                if (replyMarker) {
                    quoteView.bindMarker(isMe);
                } else {
                    quoteView.bind(quote, isMe, activeAccentColor());
                }
                if (quoteView.getVisibility() != View.VISIBLE) {
                    quoteView.setVisibility(View.VISIBLE);
                }
                h.styledFlags |= STYLE_QUOTE;
            } else if (quoteView != null && quoteView.getVisibility() != View.GONE) {
                quoteView.setVisibility(View.GONE);
            }

            // Hide empty mms_subject_text (stock XML omits visibility="gone", leaving a 24dp gap)
            TextView subjTv = h.subjTv;
            if (subjTv != null && subjTv.getVisibility() != View.GONE && TextUtils.isEmpty(subjTv.getText())) {
                subjTv.setVisibility(View.GONE);
            }

            // Caption under media keeps the stock text_view padding (10dp sides, 3dp top/bottom) so it
            // lines up with the timestamp row and with plain text bubbles (see renderInlineMedia).
            if (hasCustomMedia && bodyTv != null) {
                int wantVis = TextUtils.isEmpty(displayBody.trim()) ? View.GONE : View.VISIBLE;
                if (bodyTv.getVisibility() != wantVis) bodyTv.setVisibility(wantVis);
            }
        } catch (Throwable t) {
            Log.w(TAG, "onBindRow failed", t);
        }
    }

    // --- State save & restore (preserves exact stock Sonim bubbles on normal rows!) ---

    private static void saveOriginalMetrics(RowHolder h) {
        if (h.metricsSaved) return;
        h.metricsSaved = true;
        LinearLayout block = h.block;
        if (block.getTag(TAG_ORIG_BLOCK_BG) == null && block.getBackground() != null) {
            block.setTag(TAG_ORIG_BLOCK_BG, block.getBackground());
        }
        if (block.getTag(TAG_ORIG_BLOCK_MARGINS) == null
                && block.getLayoutParams() instanceof ViewGroup.MarginLayoutParams) {
            ViewGroup.MarginLayoutParams lp = (ViewGroup.MarginLayoutParams) block.getLayoutParams();
            block.setTag(TAG_ORIG_BLOCK_MARGINS, new int[]{
                    lp.width, lp.leftMargin, lp.topMargin, lp.rightMargin, lp.bottomMargin});
        }
        if (block.getTag(TAG_ORIG_BLOCK_PAD) == null) {
            block.setTag(TAG_ORIG_BLOCK_PAD, new int[]{
                    block.getPaddingLeft(), block.getPaddingTop(),
                    block.getPaddingRight(), block.getPaddingBottom()});
        }
        View listParent = h.listParent;
        if (listParent != null && listParent.getTag(TAG_ORIG_PARENT_MARGINS) == null
                && listParent.getLayoutParams() instanceof ViewGroup.MarginLayoutParams) {
            ViewGroup.MarginLayoutParams mlp = (ViewGroup.MarginLayoutParams) listParent.getLayoutParams();
            listParent.setTag(TAG_ORIG_PARENT_MARGINS, new int[]{
                    mlp.leftMargin, mlp.topMargin, mlp.rightMargin, mlp.bottomMargin});
        }
        saveTextDefaults(h.bottomTv);
        saveTextDefaults(h.topTv);
        TextView dateTv = h.dateTv;
        if (dateTv != null && dateTv.getTag(TAG_ORIG_DATE_COLOR) == null) {
            dateTv.setTag(TAG_ORIG_DATE_COLOR, dateTv.getCurrentTextColor());
        }
    }

    private static void saveTextDefaults(TextView tv) {
        if (tv == null) return;
        if (tv.getTag(TAG_ORIG_TEXT_PAD) == null) {
            tv.setTag(TAG_ORIG_TEXT_PAD, new int[]{
                    tv.getPaddingLeft(), tv.getPaddingTop(), tv.getPaddingRight(), tv.getPaddingBottom()});
        }
        if (tv.getTag(TAG_ORIG_TEXT_COLOR) == null) {
            tv.setTag(TAG_ORIG_TEXT_COLOR, tv.getCurrentTextColor());
        }
        // No saved text size: the first bind runs before stock bind() applies the zoom size, so a
        // saved size would be the 16sp XML default and stick on every later out-of-bind() rebind.
    }

    /**
     * The body text size stock MessageListItem.bind() applies right after bindCommonMessage():
     * (int) pref_key_zoom_message (default 14sp). Applied here too so rebinds that run outside
     * bind() (async media / PDU callbacks) end up identical.
     */
    static int bodyTextSp(Context ctx) {
        int cached = sCachedBodySp;
        if (cached > 0) return cached;
        try {
            SharedPreferences p = sPrefs;
            if (p == null) {
                p = PreferenceManager.getDefaultSharedPreferences(ctx.getApplicationContext());
                p.registerOnSharedPreferenceChangeListener(sZoomListener);
                sPrefs = p;
            }
            int sp = (int) p.getFloat(PREF_ZOOM_MESSAGE, STOCK_BODY_SP);
            int val = sp > 0 ? sp : (int) STOCK_BODY_SP;
            sCachedBodySp = val;
            return val;
        } catch (Throwable t) {
            return (int) STOCK_BODY_SP;
        }
    }

    /** Fast cached replacement for stock MessageListItem.bind() zoom text size update. */
    public static void applyZoomTextSize(Context ctx, TextView bodyTv, TextView subjectTv) {
        if (ctx == null) return;
        int bodySp = bodyTextSp(ctx);
        float expectedPx = TypedValue.applyDimension(
                TypedValue.COMPLEX_UNIT_SP, bodySp, ctx.getResources().getDisplayMetrics());
        ensureBodyTextSize(bodyTv, bodySp, expectedPx);
        ensureBodyTextSize(subjectTv, bodySp, expectedPx);
    }

    /**
     * Text drawn at spAtDefault when the body is at the stock 14sp, scaling with the zoom pref.
     * A span, not setTextSize(): stock bind() resets the body TextView size after our hook, which
     * made custom sizes apply only on async rebinds.
     */
    private static CharSequence sized(CharSequence text, float spAtDefault) {
        SpannableString ss = new SpannableString(text == null ? "" : text);
        ss.setSpan(new RelativeSizeSpan(spAtDefault / STOCK_BODY_SP), 0, ss.length(),
                Spanned.SPAN_INCLUSIVE_INCLUSIVE);
        return ss;
    }

    private static void setCustomBlockBg(RowHolder h, Drawable d) {
        h.block.setBackground(d);
        h.block.setTag(TAG_CUSTOM_BG, Boolean.TRUE);
        h.styledFlags |= STYLE_CUSTOM_BG;
    }

    private static void ensureBodyTextSize(TextView tv, int bodySp, float expectedPx) {
        if (tv == null) return;
        if (Math.abs(tv.getTextSize() - expectedPx) > 0.5f) {
            tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, bodySp);
        }
    }

    private static void restoreNormalRow(RowHolder h, Context ctx, boolean isMe) {
        int bodySp = bodyTextSp(ctx);
        float expectedPx = TypedValue.applyDimension(
                TypedValue.COMPLEX_UNIT_SP, bodySp, ctx.getResources().getDisplayMetrics());
        ensureBodyTextSize(h.bottomTv, bodySp, expectedPx);
        ensureBodyTextSize(h.topTv, bodySp, expectedPx);

        int flags = h.styledFlags;
        if (flags == 0) return;
        h.styledFlags = 0;

        LinearLayout block = h.block;
        if ((flags & STYLE_NOTICE) != 0) {
            View listParent = h.listParent;
            if (listParent != null && listParent.getTag(TAG_ORIG_PARENT_MARGINS) instanceof int[]
                    && listParent.getLayoutParams() instanceof ViewGroup.MarginLayoutParams) {
                int[] pm = (int[]) listParent.getTag(TAG_ORIG_PARENT_MARGINS);
                ViewGroup.MarginLayoutParams mlp = (ViewGroup.MarginLayoutParams) listParent.getLayoutParams();
                mlp.setMargins(pm[0], pm[1], pm[2], pm[3]);
                listParent.setLayoutParams(mlp);
            }
            ViewParent bp = block.getParent();
            if (bp instanceof RelativeLayout) {
                ViewGroup.LayoutParams rlp = ((RelativeLayout) bp).getLayoutParams();
                if (rlp != null && rlp.width != ViewGroup.LayoutParams.WRAP_CONTENT) {
                    rlp.width = ViewGroup.LayoutParams.WRAP_CONTENT;
                    ((RelativeLayout) bp).setLayoutParams(rlp);
                }
            }
            Object om = block.getTag(TAG_ORIG_BLOCK_MARGINS);
            if (om instanceof int[] && block.getLayoutParams() instanceof RelativeLayout.LayoutParams) {
                int[] m = (int[]) om;
                RelativeLayout.LayoutParams lp = (RelativeLayout.LayoutParams) block.getLayoutParams();
                lp.width = m[0];
                lp.setMargins(m[1], m[2], m[3], m[4]);
                lp.removeRule(RelativeLayout.CENTER_HORIZONTAL);
                if (isMe) {
                    lp.removeRule(RelativeLayout.ALIGN_PARENT_LEFT);
                    lp.addRule(RelativeLayout.ALIGN_PARENT_RIGHT);
                } else {
                    lp.removeRule(RelativeLayout.ALIGN_PARENT_RIGHT);
                    lp.addRule(RelativeLayout.ALIGN_PARENT_LEFT);
                }
                block.setLayoutParams(lp);
            }
            if (h.metaRow != null && h.metaRow.getVisibility() != View.VISIBLE) {
                h.metaRow.setVisibility(View.VISIBLE);
            }
        }

        if ((flags & (STYLE_NOTICE | STYLE_BLOCK_PAD)) != 0) {
            Object op = block.getTag(TAG_ORIG_BLOCK_PAD);
            if (op instanceof int[]) {
                int[] p = (int[]) op;
                if (block.getPaddingLeft() != p[0] || block.getPaddingTop() != p[1]
                        || block.getPaddingRight() != p[2] || block.getPaddingBottom() != p[3]) {
                    block.setPadding(p[0], p[1], p[2], p[3]);
                }
            }
        }

        if ((flags & STYLE_CUSTOM_BG) != 0 && Boolean.TRUE.equals(block.getTag(TAG_CUSTOM_BG))) {
            Object origBg = block.getTag(TAG_ORIG_BLOCK_BG);
            if (origBg instanceof Drawable) {
                Drawable d = (Drawable) origBg;
                if (!isMe) {
                    d.mutate().setTint(activeAccentColor());
                }
                block.setBackground(d);
            }
            block.setTag(TAG_CUSTOM_BG, Boolean.FALSE);
        }

        if ((flags & (STYLE_NOTICE | STYLE_BODY)) != 0) {
            boolean wasNotice = (flags & STYLE_NOTICE) != 0;
            resetBodyTv(h.bottomTv, wasNotice);
            resetBodyTv(h.topTv, wasNotice);
        }

        if ((flags & STYLE_DATE_COLOR) != 0 && h.dateTv != null) {
            Object odc = h.dateTv.getTag(TAG_ORIG_DATE_COLOR);
            if (odc instanceof Integer) h.dateTv.setTextColor((Integer) odc);
        }

        if ((flags & STYLE_MEDIA) != 0 && h.mediaHost != null
                && h.mediaHost.getVisibility() != View.GONE) {
            h.mediaHost.setVisibility(View.GONE);
        }
        if ((flags & STYLE_QUOTE) != 0 && h.quoteView != null
                && h.quoteView.getVisibility() != View.GONE) {
            h.quoteView.setVisibility(View.GONE);
        }
        if ((flags & STYLE_FILE) != 0) {
            if (h.fileView != null && h.fileView.getVisibility() != View.GONE) {
                h.fileView.setVisibility(View.GONE);
            }
            if (h.fileHiddenTv != null) {
                h.fileHiddenTv.setVisibility(View.VISIBLE);
                h.fileHiddenTv = null;
            }
        }
    }

    private static void resetBodyTv(TextView tv, boolean resetLayout) {
        if (tv == null) return;
        tv.setTypeface(Typeface.SANS_SERIF, Typeface.NORMAL);
        Object oc = tv.getTag(TAG_ORIG_TEXT_COLOR);
        if (oc instanceof Integer) tv.setTextColor((Integer) oc);
        Object op = tv.getTag(TAG_ORIG_TEXT_PAD);
        if (op instanceof int[]) {
            int[] p = (int[]) op;
            if (tv.getPaddingLeft() != p[0] || tv.getPaddingTop() != p[1]
                    || tv.getPaddingRight() != p[2] || tv.getPaddingBottom() != p[3]) {
                tv.setPadding(p[0], p[1], p[2], p[3]);
            }
        }
        if (resetLayout) {
            tv.setGravity(Gravity.START);
            // Never set Linkify.ALL: MAP_ADDRESSES triggers Chromium WebView (~800ms on main thread).
            tv.setAutoLinkMask(android.text.util.Linkify.WEB_URLS
                    | android.text.util.Linkify.EMAIL_ADDRESSES
                    | android.text.util.Linkify.PHONE_NUMBERS);
            tv.setLinksClickable(true);
            if (tv.getLayoutParams() instanceof LinearLayout.LayoutParams) {
                LinearLayout.LayoutParams lp = (LinearLayout.LayoutParams) tv.getLayoutParams();
                if (lp.width != ViewGroup.LayoutParams.WRAP_CONTENT || lp.gravity != Gravity.START) {
                    lp.width = ViewGroup.LayoutParams.WRAP_CONTENT;
                    lp.gravity = Gravity.START;
                    tv.setLayoutParams(lp);
                }
            }
        }
    }

    private static Drawable makeBubbleDrawable(Context ctx, boolean isMe, int fillColor,
                                               int strokeColor, boolean dashed) {
        float r = dp(ctx, 16);
        float tight = dp(ctx, 4);
        GradientDrawable gd = new GradientDrawable();
        gd.setColor(fillColor);
        if (isMe) {
            gd.setCornerRadii(new float[]{r, r, r, r, tight, tight, r, r});
        } else {
            gd.setCornerRadii(new float[]{r, r, r, r, r, r, tight, tight});
        }
        if (strokeColor != 0) {
            if (dashed) {
                gd.setStroke(dp(ctx, 1), strokeColor, dp(ctx, 4), dp(ctx, 3));
            } else {
                gd.setStroke(1, strokeColor);
            }
        }
        return gd;
    }

    // --- Group Notice Style ---

    private static boolean isLegacyGroupNotice(String s) {
        if (s == null) return false;
        int len = s.length();
        if (len < 12 || len > 140) return false;
        if (s.charAt(len - 1) == '.') {
            if (s.contains(" left the conversation.")
                    || s.contains(" changed the group photo.")
                    || s.contains(" removed the group photo.")
                    || s.contains(" added ")
                    || s.contains(" removed ")) {
                return true;
            }
        }
        return len >= 24 && s.contains(" named the conversation ");
    }

    private static void applyGroupNoticeStyle(Context ctx, RowHolder h,
                                              TextView bodyTv, View metaRow, String text) {
        LinearLayout block = h.block;
        setCustomBlockBg(h, new ColorDrawable(Color.TRANSPARENT));
        h.styledFlags |= STYLE_NOTICE;

        View listParent = h.listParent;
        if (listParent != null && listParent.getLayoutParams() instanceof ViewGroup.MarginLayoutParams) {
            ViewGroup.MarginLayoutParams mlp = (ViewGroup.MarginLayoutParams) listParent.getLayoutParams();
            mlp.setMargins(0, dp(ctx, 2), 0, dp(ctx, 2));
            listParent.setLayoutParams(mlp);
        }
        ViewParent bp = block.getParent();
        if (bp instanceof RelativeLayout) {
            ViewGroup.LayoutParams rlp = ((RelativeLayout) bp).getLayoutParams();
            if (rlp != null) {
                rlp.width = ViewGroup.LayoutParams.MATCH_PARENT;
                ((RelativeLayout) bp).setLayoutParams(rlp);
            }
        }
        if (block.getLayoutParams() instanceof RelativeLayout.LayoutParams) {
            RelativeLayout.LayoutParams lp = (RelativeLayout.LayoutParams) block.getLayoutParams();
            lp.width = ViewGroup.LayoutParams.MATCH_PARENT;
            lp.setMargins(dp(ctx, 8), dp(ctx, 2), dp(ctx, 8), dp(ctx, 2));
            lp.removeRule(RelativeLayout.ALIGN_PARENT_LEFT);
            lp.removeRule(RelativeLayout.ALIGN_PARENT_RIGHT);
            lp.addRule(RelativeLayout.CENTER_HORIZONTAL);
            block.setLayoutParams(lp);
        }
        block.setPadding(dp(ctx, 6), dp(ctx, 3), dp(ctx, 6), dp(ctx, 3));
        if (metaRow != null) metaRow.setVisibility(View.GONE);
        hideView(h.attachFooter);

        if (bodyTv != null) {
            bodyTv.setVisibility(View.VISIBLE);
            bodyTv.setAutoLinkMask(0);
            bodyTv.setLinksClickable(false);
            bodyTv.setText(sized(formatNumbersInNotice(text), 11.5f));
            bodyTv.setTextColor(0xFF7A7A80);
            bodyTv.setTypeface(Typeface.SANS_SERIF, Typeface.NORMAL);
            bodyTv.setGravity(Gravity.CENTER_HORIZONTAL);
            if (bodyTv.getLayoutParams() instanceof LinearLayout.LayoutParams) {
                LinearLayout.LayoutParams blp = (LinearLayout.LayoutParams) bodyTv.getLayoutParams();
                blp.width = ViewGroup.LayoutParams.MATCH_PARENT;
                blp.gravity = Gravity.CENTER_HORIZONTAL;
                bodyTv.setLayoutParams(blp);
            }
        }
    }

    private static String formatNumbersInNotice(String text) {
        if (TextUtils.isEmpty(text)) return text;
        Matcher m = E164_PAT.matcher(text);
        StringBuffer sb = new StringBuffer();
        while (m.find()) {
            String raw = m.group();
            String fmt = WaveTapbacks.formatAddress(raw);
            m.appendReplacement(sb, Matcher.quoteReplacement(fmt != null ? fmt : raw));
        }
        m.appendTail(sb);
        return sb.toString();
    }

    // --- Legacy Unsent Style ---

    private static void applyLegacyUnsentStyle(Context ctx, RowHolder h,
                                               TextView bodyTv, TextView dateTv, boolean isMe) {
        setCustomBlockBg(h, makeBubbleDrawable(ctx, isMe, 0x80FFFFFF, 0xFFC7C7CC, true));
        if (bodyTv != null) {
            bodyTv.setVisibility(View.VISIBLE);
            bodyTv.setText(sized(UNSENT_TEXT, 13.5f));
            bodyTv.setTypeface(Typeface.SANS_SERIF, Typeface.ITALIC);
            bodyTv.setTextColor(0xFF7A7A80);
            h.styledFlags |= STYLE_BODY;
        }
        if (dateTv != null) {
            dateTv.setTextColor(0xFF8E8E93);
            h.styledFlags |= STYLE_DATE_COLOR;
        }
    }

    // --- Inline Media Binding ---

    /**
     * Off-main prewarm of inline media metadata AND single-part thumbnails for the tail rows of a
     * filled conversation cursor so frame #1 renders photos/videos immediately with zero placeholder jump.
     */
    public static void warmMediaMetaForCursor(final Context app, Cursor c, int tailCount) {
        if (app == null || c == null || tailCount <= 0) return;
        int savedPos = c.getPosition();
        try {
            int count = c.getCount();
            if (count <= 0) return;
            int colType = 0; // MessageListAdapter.PROJECTION[0] == "transport_type"
            int colId = 1;   // MessageListAdapter.PROJECTION[1] == "_id"
            int colTextId = c.getColumnIndex("wave_text_id");
            int start = Math.max(0, count - tailCount);
            for (int i = count - 1; i >= start; i--) {
                if (!c.moveToPosition(i)) continue;
                if (!"mms".equals(c.getString(colType))) continue;
                if (colTextId >= 0 && c.getLong(colTextId) > 0L) continue;
                final long mmsId = c.getLong(colId);
                if (mmsId <= 0L) continue;
                MediaMeta existing = META_CACHE.get(mmsId);
                if (existing != null) {
                    if (existing.parts.size() == 1 && !existing.parts.get(0).isAudio) {
                        warmThumbForPartAsync(app, existing.parts.get(0));
                    }
                    continue;
                }
                if (!IN_FLIGHT_META.add(mmsId)) continue;
                META_EXEC.execute(() -> {
                    boolean hasParts = false;
                    try {
                        MediaMeta meta = queryMediaMeta(app, mmsId);
                        hasParts = !meta.parts.isEmpty();
                        if (hasParts) {
                            META_CACHE.put(mmsId, meta);
                            if (meta.parts.size() == 1 && !meta.parts.get(0).isAudio) {
                                warmThumbForPartAsync(app, meta.parts.get(0));
                            }
                        }
                    } finally {
                        IN_FLIGHT_META.remove(mmsId);
                        flushMetaRebinds(mmsId, hasParts);
                    }
                });
            }
        } catch (Throwable ignored) {
        } finally {
            try { c.moveToPosition(savedPos); } catch (Throwable ignored) {}
        }
    }

    private static void warmThumbForPartAsync(final Context app, final MediaPart part) {
        if (app == null || part == null || part.isAudio) return;
        final String key = (part.isVideo ? "vid:" : "img:") + part.uri.toString();
        Bitmap cached = THUMB_CACHE.get(key);
        if (cached != null && !cached.isRecycled()) return;
        if (!IN_FLIGHT_THUMB.add(key)) return;
        final float den = app.getResources().getDisplayMetrics().density;
        IO_EXEC.execute(() -> {
            try {
                Bitmap raw;
                if (part.isVideo) {
                    int[] durOut = new int[]{-1};
                    raw = decodeVideoFrameAndDuration(app, part.uri, durOut);
                    if (durOut[0] >= 0) DUR_CACHE.put(part.uri.toString(), durOut[0]);
                } else {
                    raw = WaveAttachmentViewer.decodeCrispBitmap(app, part.uri, 340);
                }
                if (raw != null) {
                    int[] sz = visualSize(den, raw.getWidth(), raw.getHeight());
                    Bitmap scaled = prescaleToCover(raw, sz[0], sz[1]);
                    if (scaled != null) THUMB_CACHE.put(key, scaled);
                }
            } catch (Throwable ignored) {
            } finally {
                IN_FLIGHT_THUMB.remove(key);
            }
        });
    }

    private static boolean bindInlineMedia(final MessageListItem row, final RowHolder h,
                                           final MessageItem mi, final boolean isMe) {
        final LinearLayout block = h.block;
        final long mmsId = mi.mMsgId;
        final String boundKey = mi.mMessageUri.toString();
        block.setTag(TAG_BOUND_URI, boundKey);

        MediaMeta cached = META_CACHE.get(mmsId);
        if (cached != null) {
            if (cached.parts.isEmpty()) return false;
            renderInlineMedia(row.getContext(), h, mmsId, cached.parts, isMe);
            return true;
        }

        if (mi.mAttachmentType >= 1 && mi.mAttachmentType <= 4) {
            hideStockMmsViews(h);
        }

        final Runnable rebindTask = () -> {
            if (boundKey.equals(block.getTag(TAG_BOUND_URI))) {
                onBindRow(row);
                WaveTapbacks.onBind(row);
            }
        };
        queueMetaRebind(mmsId, rebindTask);
        if (!IN_FLIGHT_META.add(mmsId)) {
            // Another query (e.g. warmMediaMetaForCursor) is already running or just finished.
            MediaMeta race = META_CACHE.get(mmsId);
            if (race != null && !race.parts.isEmpty()) {
                flushMetaRebinds(mmsId, true);
            }
            return false;
        }
        final Context app = row.getContext().getApplicationContext();
        META_EXEC.execute(() -> {
            boolean hasParts = false;
            try {
                MediaMeta meta = queryMediaMeta(app, mmsId);
                hasParts = !meta.parts.isEmpty();
                if (hasParts) {
                    META_CACHE.put(mmsId, meta);
                }
            } finally {
                IN_FLIGHT_META.remove(mmsId);
                flushMetaRebinds(mmsId, hasParts);
            }
        });
        return false;
    }

    private static MediaMeta queryMediaMeta(Context app, long mmsId) {
        List<MediaPart> out = new ArrayList<>();
        Uri partsUri = Uri.parse("content://mms/" + mmsId + "/part");
        try (Cursor c = app.getContentResolver().query(partsUri,
                new String[]{"_id", "ct", "cl", "name", "fn"},
                null, null, "_id ASC")) {
            if (c != null) {
                while (c.moveToNext()) {
                    long id = c.getLong(0);
                    String ct = safeStr(c.getString(1)).toLowerCase(Locale.ROOT);
                    int semi = ct.indexOf(';');
                    if (semi >= 0) ct = ct.substring(0, semi).trim();
                    if (ct.isEmpty() || "application/smil".equals(ct) || "text/plain".equals(ct)) continue;
                    if (!ct.startsWith("image/") && !ct.startsWith("video/")
                            && !ct.startsWith("audio/") && !"application/ogg".equals(ct)) {
                        continue;
                    }
                    String cl = safeStr(c.getString(2));
                    String name = safeStr(c.getString(3));
                    String fn = safeStr(c.getString(4));
                    String best = !fn.isEmpty() ? fn : (!cl.isEmpty() ? cl : name);
                    out.add(new MediaPart(Uri.parse("content://mms/part/" + id), ct, best));
                }
            }
        } catch (Throwable t) {
            Log.w(TAG, "queryMediaMeta failed for " + mmsId, t);
        }
        return new MediaMeta(out);
    }

    private static void renderInlineMedia(Context ctx, RowHolder h, long mmsId,
                                          List<MediaPart> parts, boolean isMe) {
        LinearLayout block = h.block;
        saveOriginalMetrics(h);
        hideStockMmsViews(h);

        boolean singleAudio = (parts.size() == 1 && parts.get(0).isAudio);

        LinearLayout host = h.mediaHost;
        if (host == null) {
            host = new LinearLayout(ctx);
            host.setId(ID_WAVE_MEDIA);
            host.setOrientation(LinearLayout.VERTICAL);
            LinearLayout.LayoutParams hlp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            block.addView(host, 0, hlp);
            h.mediaHost = host;
        }
        if (host.getVisibility() != View.VISIBLE) {
            host.setVisibility(View.VISIBLE);
        }
        h.styledFlags |= STYLE_MEDIA;

        // Photos/videos/grids: a 5dp frame around the media on every side. The bubble keeps its stock
        // side padding (recv 0/0, send 0/4dp), so the caption (stock 10dp text inset) and the
        // timestamp row (stock 10dp inset) stay aligned with each other and with plain text bubbles;
        // only the media itself is offset to sit 5dp from each bubble edge. Voice rows keep the
        // stock block padding and their own margins.
        int hl = 0, hr = 0, hb = 0;
        if (!singleAudio) {
            int frame = dp(ctx, 5);
            // restoreNormalRow() already put the stock padding back, so the current sides are stock.
            int padL = block.getPaddingLeft();
            int padR = block.getPaddingRight();
            int padB = dp(ctx, 2);
            if (block.getPaddingTop() != frame || block.getPaddingBottom() != padB) {
                block.setPadding(padL, frame, padR, padB);
            }
            h.styledFlags |= STYLE_BLOCK_PAD;
            hl = Math.max(0, frame - padL);
            hr = Math.max(0, frame - padR);
            hb = dp(ctx, 1);
        }
        if (host.getLayoutParams() instanceof LinearLayout.LayoutParams) {
            LinearLayout.LayoutParams hlp = (LinearLayout.LayoutParams) host.getLayoutParams();
            if (hlp.leftMargin != hl || hlp.rightMargin != hr || hlp.topMargin != 0 || hlp.bottomMargin != hb) {
                hlp.setMargins(hl, 0, hr, hb);
                host.setLayoutParams(hlp);
            }
        }

        // Reuse the existing inline view across async PduLoadedCallback rebinds so we don't tear down
        // and re-queue duplicate thumbnail/video decodes for the same MMS row.
        String mediaKey = mmsId + ":" + isMe + ":" + parts.size() + ":" + parts.get(0).uri;
        if (host.getChildCount() > 0 && mediaKey.equals(host.getTag(TAG_MEDIA_KEY))) {
            View first = host.getChildAt(0);
            if (!(first instanceof InlineVisualView) || ((InlineVisualView) first).hasBitmap()) {
                return;
            }
            ((InlineVisualView) first).rebind(parts.get(0));
            return;
        }
        host.setTag(TAG_MEDIA_KEY, mediaKey);

        if (parts.size() == 1) {
            MediaPart p = parts.get(0);
            if (!p.isAudio && host.getChildCount() == 1 && host.getChildAt(0) instanceof InlineVisualView) {
                ((InlineVisualView) host.getChildAt(0)).rebind(p);
                return;
            }
            host.removeAllViews();
            if (p.isAudio) {
                InlineVoiceView voice = new InlineVoiceView(ctx, isMe, activeAccentColor());
                voice.bind(p.uri, p.name);
                LinearLayout.LayoutParams vlp = new LinearLayout.LayoutParams(dp(ctx, 166), dp(ctx, 32));
                vlp.setMargins(dp(ctx, 10), dp(ctx, 10), dp(ctx, 12), dp(ctx, 2));
                host.addView(voice, vlp);
            } else {
                InlineVisualView visual = new InlineVisualView(ctx, p);
                host.addView(visual);
            }
        } else {
            host.removeAllViews();
            InlineGridView grid = new InlineGridView(ctx, parts);
            host.addView(grid);
        }
    }

    private static void hideStockMmsViews(RowHolder h) {
        if (h.mmsView == null) h.mmsView = h.row.findViewById(ID_MMS_VIEW);
        if (h.playAudio == null) h.playAudio = h.row.findViewById(ID_PLAY_AUDIO);
        if (h.playVideoPic == null) h.playVideoPic = h.row.findViewById(ID_PLAY_VIDEO_PIC);
        if (h.mmsMultiView == null) h.mmsMultiView = h.row.findViewById(ID_MMS_MULTI_VIEW);
        if (h.attachFooter == null) h.attachFooter = h.row.findViewById(ID_ATTACH_FOOTER);
        hideView(h.mmsView);
        hideView(h.playAudio);
        hideView(h.playVideoPic);
        hideView(h.mmsMultiView);
        hideView(h.attachFooter);
    }

    private static void hideView(View v) {
        if (v != null && v.getVisibility() != View.GONE) {
            v.setVisibility(View.GONE);
        }
    }

    // --- Custom View: Quoted Reply Block ---

    // --- Files with no preview: one card per file (icon, name, size) ---

    /** Moves each "[File: name, size]" line of {@code body} into {@code out} ({name, size}); returns the rest. */
    static String splitFileLines(String body, List<String[]> out) {
        if (body == null || body.indexOf("[File: ") < 0) return body == null ? "" : body;
        StringBuilder rest = new StringBuilder();
        for (String line : body.split("\n", -1)) {
            Matcher m = FILE_LINE.matcher(line.trim());
            if (m.matches()) {
                out.add(new String[]{m.group(1), m.group(2)});
            } else {
                if (rest.length() > 0) rest.append('\n');
                rest.append(line);
            }
        }
        return rest.toString();
    }

    private static void bindFileCards(Context ctx, RowHolder h, TextView bodyTv, List<String[]> files,
                                      boolean isMe) {
        LinearLayout block = h.block;
        FileCardsView v = h.fileView;
        if (v == null) {
            v = new FileCardsView(ctx);
            v.setId(ID_WAVE_FILE);
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            // The bubble has ~9dp of top padding and none at the sides: pull the card up so it
            // sits 5dp from the top, left and right edges alike.
            lp.leftMargin = dp(ctx, 5);
            lp.rightMargin = dp(ctx, 5);
            lp.topMargin = -dp(ctx, 4);
            lp.bottomMargin = dp(ctx, 1);
            int at = block.indexOfChild(bodyTv);
            block.addView(v, at >= 0 ? at : Math.min(1, block.getChildCount()), lp);
            h.fileView = v;
        }
        v.bind(files, isMe);
        if (v.getVisibility() != View.VISIBLE) v.setVisibility(View.VISIBLE);
        h.styledFlags |= STYLE_FILE;
    }

    /** "PDF", "ZIP", ... from a file name (at most 4 letters), or "" without one. */
    static String fileExtension(String name) {
        int dot = name == null ? -1 : name.lastIndexOf('.');
        if (dot < 0 || dot == name.length() - 1) return "";
        String ext = name.substring(dot + 1).toUpperCase(Locale.ROOT);
        return ext.length() > 4 || !ext.matches("[A-Z0-9]+") ? "" : ext;
    }

    /** The document icon's color for a file type, like other messaging apps use. */
    static int fileColor(String ext) {
        switch (ext) {
            case "PDF": return 0xFFE5484D;
            case "DOC": case "DOCX": case "RTF": case "TXT": case "PAGES": return 0xFF2F6FDE;
            case "XLS": case "XLSX": case "CSV": case "NUMB": return 0xFF1F9D55;
            case "PPT": case "PPTX": case "KEY": return 0xFFE8772E;
            case "ZIP": case "RAR": case "7Z": case "GZ": case "TAR": return 0xFF8E6E53;
            case "APK": return 0xFF3DDC84;
            default: return 0xFF8E8E93;
        }
    }

    private static final class FileCardsView extends LinearLayout {
        FileCardsView(Context ctx) {
            super(ctx);
            setOrientation(VERTICAL);
        }

        void bind(List<String[]> files, boolean isMe) {
            Context ctx = getContext();
            while (getChildCount() > files.size()) removeViewAt(getChildCount() - 1);
            for (int i = 0; i < files.size(); i++) {
                FileCard card;
                if (i < getChildCount()) {
                    card = (FileCard) getChildAt(i);
                } else {
                    card = new FileCard(ctx);
                    LayoutParams lp = new LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT,
                            ViewGroup.LayoutParams.WRAP_CONTENT);
                    if (i > 0) lp.topMargin = dp(ctx, 4);
                    addView(card, lp);
                }
                card.bind(files.get(i)[0], files.get(i)[1], isMe);
            }
        }
    }

    private static final class FileCard extends LinearLayout {
        private final FileIconView icon;
        private final TextView name;
        private final TextView meta;

        FileCard(Context ctx) {
            super(ctx);
            setOrientation(HORIZONTAL);
            setGravity(Gravity.CENTER_VERTICAL);
            setPadding(dp(ctx, 7), dp(ctx, 7), dp(ctx, 9), dp(ctx, 7));

            icon = new FileIconView(ctx);
            LayoutParams ilp = new LayoutParams(dp(ctx, 24), dp(ctx, 30));
            ilp.rightMargin = dp(ctx, 7);
            addView(icon, ilp);

            LinearLayout col = new LinearLayout(ctx);
            col.setOrientation(VERTICAL);
            // Like iMessage: the name in the regular face, the size small and quiet under it.
            name = new TextView(ctx);
            name.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13f);
            name.setTypeface(Typeface.create("sans-serif", Typeface.NORMAL));
            name.setIncludeFontPadding(false);
            name.setLineSpacing(dp(ctx, 1), 1f);
            name.setMaxLines(2);
            name.setEllipsize(TextUtils.TruncateAt.END);
            name.setMaxWidth(dp(ctx, 136));
            col.addView(name, new LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT,
                    ViewGroup.LayoutParams.WRAP_CONTENT));
            meta = new TextView(ctx);
            meta.setTextSize(TypedValue.COMPLEX_UNIT_SP, 11f);
            meta.setTypeface(Typeface.create("sans-serif", Typeface.NORMAL));
            meta.setIncludeFontPadding(false);
            meta.setSingleLine(true);
            LayoutParams mlp = new LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT,
                    ViewGroup.LayoutParams.WRAP_CONTENT);
            mlp.topMargin = dp(ctx, 3);
            col.addView(meta, mlp);
            addView(col, new LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT,
                    ViewGroup.LayoutParams.WRAP_CONTENT));
        }

        void bind(String fileName, String size, boolean isMe) {
            GradientDrawable bg = new GradientDrawable();
            bg.setCornerRadius(dp(getContext(), 8));
            bg.setColor(isMe ? 0xFFF2F2F7 : 0x26FFFFFF);
            setBackground(bg);
            String ext = fileExtension(fileName);
            icon.bind(ext);
            name.setTextColor(isMe ? 0xFF1C1C1E : 0xFFFFFFFF);
            name.setText(fileName);
            meta.setTextColor(isMe ? 0xFF636366 : 0xCCFFFFFF);
            meta.setText(size == null ? "" : size);
            meta.setVisibility(TextUtils.isEmpty(size) ? GONE : VISIBLE);
        }
    }

    /** A page with a folded corner in the file type's color, its extension at the bottom. */
    private static final class FileIconView extends View {
        private final Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint fold = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint label = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Path page = new Path();
        private final Path corner = new Path();
        private String ext = "";

        FileIconView(Context ctx) {
            super(ctx);
            fold.setColor(0x59FFFFFF);
            label.setColor(0xFFFFFFFF);
            label.setTypeface(Typeface.DEFAULT_BOLD);
            label.setTextAlign(Paint.Align.CENTER);
        }

        void bind(String ext) {
            this.ext = ext;
            fill.setColor(fileColor(ext));
            invalidate();
        }

        @Override
        protected void onDraw(Canvas c) {
            float w = getWidth(), h = getHeight();
            float f = w * 0.34f, r = w * 0.12f;
            page.reset();
            page.moveTo(r, 0);
            page.lineTo(w - f, 0);
            page.lineTo(w, f);
            page.lineTo(w, h - r);
            page.quadTo(w, h, w - r, h);
            page.lineTo(r, h);
            page.quadTo(0, h, 0, h - r);
            page.lineTo(0, r);
            page.quadTo(0, 0, r, 0);
            page.close();
            c.drawPath(page, fill);
            corner.reset();
            corner.moveTo(w - f, 0);
            corner.lineTo(w - f, f - r * 0.5f);
            corner.quadTo(w - f, f, w - f + r * 0.5f, f);
            corner.lineTo(w, f);
            corner.close();
            c.drawPath(corner, fold);
            if (!ext.isEmpty()) {
                label.setTextSize(ext.length() <= 3 ? w * 0.30f : w * 0.25f);
                c.drawText(ext, w / 2f, h - h * 0.16f, label);
            }
        }
    }

    private static final class QuoteView extends LinearLayout {
        private final View bar;
        private final TextView text;

        QuoteView(Context ctx) {
            super(ctx);
            setOrientation(HORIZONTAL);
            setGravity(Gravity.CENTER_VERTICAL);

            bar = new View(ctx);
            LayoutParams blp = new LayoutParams(dp(ctx, 3), ViewGroup.LayoutParams.MATCH_PARENT);
            blp.rightMargin = dp(ctx, 6);
            addView(bar, blp);

            text = new TextView(ctx);
            text.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12f);
            text.setMaxLines(2);
            text.setEllipsize(TextUtils.TruncateAt.END);
            addView(text, new LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT,
                    ViewGroup.LayoutParams.WRAP_CONTENT));
        }

        void applySpacing(TextView mmsBody, boolean marker) {
            Context ctx = getContext();
            // Start MMS headers at the same inset as the reply body/caption. Let the
            // body's own top padding provide the gap below the header, not another margin.
            int left = mmsBody != null ? mmsBody.getCompoundPaddingLeft() : dp(ctx, 8);
            int right = mmsBody != null ? mmsBody.getCompoundPaddingRight() : dp(ctx, 8);
            int top = mmsBody != null ? mmsBody.getPaddingTop() : dp(ctx, 2);
            int bottom = mmsBody != null ? 0 : dp(ctx, 3);
            LayoutParams lp = (LayoutParams) getLayoutParams();
            if (lp.leftMargin != left || lp.rightMargin != right
                    || lp.topMargin != top || lp.bottomMargin != bottom) {
                lp.setMargins(left, top, right, bottom);
                setLayoutParams(lp);
            }

            // A bare marker is a line of text, not a padded quote card. Reset both
            // settings for real quotes because the same view can be recycled for them.
            int padLeft = marker ? 0 : dp(ctx, 6);
            int padRight = marker ? 0 : dp(ctx, 8);
            int padY = marker ? 0 : dp(ctx, 4);
            if (getPaddingLeft() != padLeft || getPaddingRight() != padRight
                    || getPaddingTop() != padY || getPaddingBottom() != padY) {
                setPadding(padLeft, padY, padRight, padY);
            }
            text.setIncludeFontPadding(!marker);

            // A long MMS quote must not grow a text bubble past the stock body width.
            int maxWidth = mmsBody != null ? mmsBody.getMaxWidth() : -1;
            if (maxWidth >= 0 && maxWidth < Integer.MAX_VALUE) {
                LayoutParams barLp = (LayoutParams) bar.getLayoutParams();
                int barWidth = marker ? 0 : barLp.width + barLp.rightMargin;
                maxWidth = Math.max(0, maxWidth - left - right - padLeft - padRight - barWidth);
            } else {
                maxWidth = Integer.MAX_VALUE;
            }
            if (text.getMaxWidth() != maxWidth) text.setMaxWidth(maxWidth);
        }

        void bind(String quote, boolean isMe, int accent) {
            GradientDrawable bg = new GradientDrawable();
            bg.setCornerRadius(dp(getContext(), 6));
            bg.setColor(isMe ? 0xFFF2F2F7 : 0x26FFFFFF);
            setBackground(bg);

            GradientDrawable barBg = new GradientDrawable();
            barBg.setCornerRadius(dp(getContext(), 2));
            barBg.setColor(isMe ? accent : 0xCCFFFFFF);
            bar.setBackground(barBg);

            bar.setVisibility(View.VISIBLE);
            text.setTypeface(Typeface.DEFAULT, Typeface.NORMAL);
            text.setTextColor(isMe ? 0xFF636366 : 0xE6FFFFFF);
            text.setText(quote.trim());
        }

        /** A reply whose target message is unknown: a one-line marker, no quote bar. */
        void bindMarker(boolean isMe) {
            setBackground(null);
            bar.setVisibility(View.GONE);
            text.setTypeface(Typeface.DEFAULT, Typeface.ITALIC);
            text.setTextColor(isMe ? 0xFF8E8E93 : 0xB3FFFFFF);
            text.setText(MMS_REPLY_MARKER);
        }
    }

    // --- Custom View: Single Inline Rounded Photo / Video ---

    /** Display size of a single inline photo/video for a bw x bh bitmap (aspect kept, clamped). */
    private static int[] visualSize(float den, int bwI, int bhI) {
        float maxW = 160f * den;
        float maxH = 128f * den;
        float minW = 92f * den;
        float minH = 70f * den;
        float bw = Math.max(1f, bwI);
        float bh = Math.max(1f, bhI);
        float ratio = bw / bh;

        float w, h;
        if (ratio >= 1f) {
            w = maxW;
            h = w / ratio;
            if (h < minH) h = minH;
            if (h > maxH) { h = maxH; w = h * ratio; }
        } else {
            h = maxH;
            w = h * ratio;
            if (w < minW) w = minW;
            if (w > maxW) { w = maxW; h = w / ratio; }
        }
        return new int[]{Math.round(Math.min(maxW, w)), Math.round(Math.min(maxH, h))};
    }

    /**
     * Rounded media is drawn through a BitmapShader + drawRoundRect/drawPath with an anti-aliased
     * paint: Canvas.clipPath() is not anti-aliased on Android 8.1 (HWUI stencil clip), which gave
     * the stair-stepped photo corners. Bitmaps are prescaled off the UI thread to the size they are
     * shown at (see prescaleToCover), so the draw itself is ~1:1 and never a big one-pass bilinear
     * minification.
     */
    private static final class InlineVisualView extends View {
        private MediaPart part;
        private Bitmap bmp;
        private BitmapShader shader;
        private int durationMs = -1;
        private int dispW, dispH;
        private int bindGen;
        private final Paint shaderPaint = new Paint(
                Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG | Paint.DITHER_FLAG);
        private final Paint overlayPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint textPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Matrix shaderMatrix = new Matrix();
        private final Path tri = new Path();
        private final RectF rect = new RectF();
        private final RectF pill = new RectF();

        InlineVisualView(Context ctx, MediaPart part) {
            super(ctx);
            float den = ctx.getResources().getDisplayMetrics().density;
            textPaint.setColor(Color.WHITE);
            textPaint.setTextSize(10f * den);
            textPaint.setTypeface(mediumTypeface());
            rebind(part);
        }

        void rebind(MediaPart nextPart) {
            this.part = nextPart;
            this.bmp = null;
            this.shader = null;
            this.durationMs = -1;
            int gen = ++bindGen;
            float den = getResources().getDisplayMetrics().density;
            int defW = Math.round(148f * den);
            int defH = Math.round(112f * den);
            if (dispW != defW || dispH != defH) {
                dispW = defW;
                dispH = defH;
                requestLayout();
            }
            loadAsync(gen);
        }

        private void loadAsync(final int gen) {
            final MediaPart p = this.part;
            final String key = (p.isVideo ? "vid:" : "img:") + p.uri.toString();
            Bitmap cached = THUMB_CACHE.get(key);
            if (p.isVideo) {
                Integer d = DUR_CACHE.get(p.uri.toString());
                if (d != null) durationMs = d;
            }
            if (cached != null && !cached.isRecycled()) {
                applyBitmap(cached);
                return;
            }
            invalidate();
            final Context app = getContext().getApplicationContext();
            final float den = getResources().getDisplayMetrics().density;
            IO_EXEC.execute(() -> {
                Bitmap raw;
                int dur = -1;
                if (p.isVideo) {
                    int[] durOut = new int[]{-1};
                    raw = decodeVideoFrameAndDuration(app, p.uri, durOut);
                    dur = durOut[0];
                    if (dur >= 0) DUR_CACHE.put(p.uri.toString(), dur);
                } else {
                    raw = WaveAttachmentViewer.decodeCrispBitmap(app, p.uri, 340);
                }
                Bitmap scaled = null;
                if (raw != null) {
                    int[] sz = visualSize(den, raw.getWidth(), raw.getHeight());
                    scaled = prescaleToCover(raw, sz[0], sz[1]);
                }
                final Bitmap loaded = scaled;
                if (loaded != null) THUMB_CACHE.put(key, loaded);
                final int finalDur = dur;
                MAIN.post(() -> {
                    if (bindGen != gen) return;
                    if (finalDur >= 0) durationMs = finalDur;
                    if (loaded != null && !loaded.isRecycled()) {
                        applyBitmap(loaded);
                    } else {
                        invalidate();
                    }
                });
            });
        }

        boolean hasBitmap() {
            return bmp != null && !bmp.isRecycled();
        }

        private void applyBitmap(Bitmap b) {
            this.bmp = b;
            this.shader = new BitmapShader(b, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP);
            int[] sz = visualSize(getResources().getDisplayMetrics().density, b.getWidth(), b.getHeight());
            if (sz[0] != dispW || sz[1] != dispH) {
                dispW = sz[0];
                dispH = sz[1];
                requestLayout();
            }
            invalidate();
        }

        @Override
        protected void onMeasure(int wSpec, int hSpec) {
            setMeasuredDimension(dispW, dispH);
        }

        @Override
        protected void onDraw(Canvas c) {
            float den = getResources().getDisplayMetrics().density;
            // 11dp = the 16dp bubble corner minus the 5dp media inset, so the corners are concentric.
            float rad = 11f * den;
            rect.set(0, 0, getWidth(), getHeight());
            boolean hasBmp = bmp != null && !bmp.isRecycled() && shader != null;

            if (!part.isSticker && (!hasBmp || bmp.hasAlpha())) {
                overlayPaint.setColor(0x18000000);
                c.drawRoundRect(rect, rad, rad, overlayPaint);
            }
            if (hasBmp) {
                mapCover(shaderMatrix, bmp, rect);
                shader.setLocalMatrix(shaderMatrix);
                shaderPaint.setShader(shader);
                c.drawRoundRect(rect, rad, rad, shaderPaint);
            }
            if (part.isVideo) {
                float cx = getWidth() * 0.5f;
                float cy = getHeight() * 0.5f;
                float pr = 17f * den;
                overlayPaint.setColor(0x9E000000);
                c.drawCircle(cx, cy, pr, overlayPaint);
                overlayPaint.setColor(Color.WHITE);
                float s = pr * 0.44f;
                tri.reset();
                tri.moveTo(cx - s * 0.52f, cy - s);
                tri.lineTo(cx + s * 1.05f, cy);
                tri.lineTo(cx - s * 0.52f, cy + s);
                tri.close();
                c.drawPath(tri, overlayPaint);

                if (durationMs > 0) {
                    String dur = WaveAttachmentViewer.formatDuration(durationMs);
                    float tw = textPaint.measureText(dur);
                    float pw = tw + 10f * den;
                    float ph = 15f * den;
                    float px = getWidth() - pw - 5f * den;
                    float py = getHeight() - ph - 5f * den;
                    overlayPaint.setColor(0x9E000000);
                    pill.set(px, py, px + pw, py + ph);
                    c.drawRoundRect(pill, ph * 0.5f, ph * 0.5f, overlayPaint);
                    Paint.FontMetrics fm = textPaint.getFontMetrics();
                    c.drawText(dur, px + 5f * den,
                            py + ph * 0.5f - (fm.ascent + fm.descent) * 0.5f, textPaint);
                }
            }
        }
    }

    // --- Custom View: Clean 2-Column Multi-Media Grid ---

    private static int gridWidth(float den) {
        return Math.round(160f * den);
    }

    private static int gridHeight(float den, int shown) {
        int rows = (shown <= 2) ? 1 : 2;
        return rows * Math.round(64f * den) + (rows - 1) * Math.round(2f * den);
    }

    private static void gridCell(RectF out, int w, int h, float den, int shown, int i) {
        float gap = 2f * den;
        int rows = (shown <= 2) ? 1 : 2;
        float cellW = (w - gap) * 0.5f;
        float cellH = (h - (rows - 1) * gap) / (float) rows;
        int col = i % 2;
        int row = i / 2;
        float left = col * (cellW + gap);
        float top = row * (cellH + gap);
        float right = (shown == 3 && i == 2) ? w : (left + cellW);
        out.set(left, top, right, top + cellH);
    }

    private static final class InlineGridView extends View {
        private final List<MediaPart> parts;
        private final int shown;
        private final Bitmap[] thumbs;
        private final BitmapShader[] shaders;
        private final RectF[] cells;
        private final Path[] cellPaths;
        private final Paint shaderPaint = new Paint(
                Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG | Paint.DITHER_FLAG);
        private final Paint overlayPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint textPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Matrix shaderMatrix = new Matrix();
        private final Path tri = new Path();
        private final float[] radii = new float[8];
        private int builtW = -1, builtH = -1;

        InlineGridView(Context ctx, List<MediaPart> parts) {
            super(ctx);
            this.parts = parts;
            this.shown = Math.min(4, parts.size());
            this.thumbs = new Bitmap[shown];
            this.shaders = new BitmapShader[shown];
            this.cells = new RectF[shown];
            this.cellPaths = new Path[shown];
            for (int i = 0; i < shown; i++) {
                cells[i] = new RectF();
                cellPaths[i] = new Path();
            }
            float den = ctx.getResources().getDisplayMetrics().density;
            textPaint.setColor(Color.WHITE);
            textPaint.setTextAlign(Paint.Align.CENTER);
            textPaint.setTextSize(15f * den);
            textPaint.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
            loadAll();
        }

        private void setThumb(int i, Bitmap b) {
            thumbs[i] = b;
            shaders[i] = new BitmapShader(b, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP);
        }

        private void loadAll() {
            final Context app = getContext().getApplicationContext();
            final float den = getResources().getDisplayMetrics().density;
            final int w = gridWidth(den);
            final int h = gridHeight(den, shown);
            final RectF tmp = new RectF();
            for (int i = 0; i < shown; i++) {
                final int idx = i;
                final MediaPart p = parts.get(i);
                gridCell(tmp, w, h, den, shown, i);
                final int tw = Math.max(1, Math.round(tmp.width()));
                final int th = Math.max(1, Math.round(tmp.height()));
                // Cell-sized thumbnails get their own key: they are prescaled to the cell, not the
                // single-photo size.
                final String key = "g" + tw + "x" + th + (p.isVideo ? ":vid:" : ":img:") + p.uri.toString();
                Bitmap cached = THUMB_CACHE.get(key);
                if (cached != null && !cached.isRecycled()) {
                    setThumb(idx, cached);
                    continue;
                }
                IO_EXEC.execute(() -> {
                    Bitmap raw = p.isVideo ? decodeVideoFrame(app, p.uri)
                            : WaveAttachmentViewer.decodeCrispBitmap(app, p.uri, 200);
                    final Bitmap b = raw != null ? prescaleToCover(raw, tw, th) : null;
                    if (b != null) THUMB_CACHE.put(key, b);
                    MAIN.post(() -> {
                        if (b != null && !b.isRecycled()) {
                            setThumb(idx, b);
                            invalidate();
                        }
                    });
                });
            }
        }

        @Override
        protected void onMeasure(int wSpec, int hSpec) {
            float den = getResources().getDisplayMetrics().density;
            setMeasuredDimension(gridWidth(den), gridHeight(den, shown));
        }

        /** Per-cell paths: outer grid corners get the 11dp radius, inner corners a small 3dp one. */
        private void buildCells(int w, int h) {
            float den = getResources().getDisplayMetrics().density;
            float rad = 11f * den;
            float inner = 3f * den;
            float eps = 0.5f;
            for (int i = 0; i < shown; i++) {
                RectF r = cells[i];
                gridCell(r, w, h, den, shown, i);
                boolean atL = r.left <= eps, atT = r.top <= eps;
                boolean atR = r.right >= w - eps, atB = r.bottom >= h - eps;
                float tl = (atL && atT) ? rad : inner;
                float tr = (atR && atT) ? rad : inner;
                float br = (atR && atB) ? rad : inner;
                float bl = (atL && atB) ? rad : inner;
                radii[0] = tl; radii[1] = tl;
                radii[2] = tr; radii[3] = tr;
                radii[4] = br; radii[5] = br;
                radii[6] = bl; radii[7] = bl;
                cellPaths[i].reset();
                cellPaths[i].addRoundRect(r, radii, Path.Direction.CW);
            }
            builtW = w;
            builtH = h;
        }

        @Override
        protected void onDraw(Canvas c) {
            int w = getWidth(), h = getHeight();
            if (w != builtW || h != builtH) buildCells(w, h);
            float den = getResources().getDisplayMetrics().density;

            for (int i = 0; i < shown; i++) {
                RectF cell = cells[i];
                Path path = cellPaths[i];
                Bitmap b = thumbs[i];
                boolean has = b != null && !b.isRecycled() && shaders[i] != null;

                if (!has || b.hasAlpha()) {
                    overlayPaint.setColor(0x22000000);
                    c.drawPath(path, overlayPaint);
                }
                if (has) {
                    mapCover(shaderMatrix, b, cell);
                    shaders[i].setLocalMatrix(shaderMatrix);
                    shaderPaint.setShader(shaders[i]);
                    c.drawPath(path, shaderPaint);
                }

                if (parts.get(i).isVideo) {
                    float cx = cell.centerX();
                    float cy = cell.centerY();
                    float pr = 12f * den;
                    overlayPaint.setColor(0x99000000);
                    c.drawCircle(cx, cy, pr, overlayPaint);
                    overlayPaint.setColor(Color.WHITE);
                    float s = pr * 0.44f;
                    tri.reset();
                    tri.moveTo(cx - s * 0.5f, cy - s);
                    tri.lineTo(cx + s, cy);
                    tri.lineTo(cx - s * 0.5f, cy + s);
                    tri.close();
                    c.drawPath(tri, overlayPaint);
                }

                if (i == 3 && parts.size() > 4) {
                    overlayPaint.setColor(0x8A000000);
                    c.drawPath(path, overlayPaint);
                    Paint.FontMetrics fm = textPaint.getFontMetrics();
                    c.drawText("+" + (parts.size() - 4), cell.centerX(),
                            cell.centerY() - (fm.ascent + fm.descent) * 0.5f, textPaint);
                }
            }
        }
    }

    // --- Custom View: Native Sonim Material Inline Voice Player ---

    private static final class InlineVoiceView extends View {
        private final boolean isMe;
        private final int accent;
        private Uri uri;
        private String title = "Voice message";
        private int totalMs = -1;
        private final Paint iconPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint trackPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint fillPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint titlePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint timePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final RectF rect = new RectF();

        InlineVoiceView(Context ctx, boolean isMe, int accent) {
            super(ctx);
            this.isMe = isMe;
            this.accent = accent;
            float den = ctx.getResources().getDisplayMetrics().density;

            int primaryFg = isMe ? 0xFF212121 : Color.WHITE;
            int secondaryFg = isMe ? 0xFF757575 : 0xD9FFFFFF;
            iconPaint.setColor(isMe ? accent : Color.WHITE);
            trackPaint.setColor(isMe ? 0x30000000 : 0x55FFFFFF);
            fillPaint.setColor(isMe ? accent : Color.WHITE);

            titlePaint.setColor(primaryFg);
            titlePaint.setTextSize(11.5f * den);
            titlePaint.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));

            timePaint.setColor(secondaryFg);
            timePaint.setTextSize(10.5f * den);
            timePaint.setTextAlign(Paint.Align.RIGHT);

            VOICE_VIEWS.add(this);
        }

        void bind(final Uri u, String filename) {
            this.uri = u;
            this.title = WaveAttachmentViewer.friendlyAudioTitle(filename);
            Integer cached = DUR_CACHE.get(u.toString());
            if (cached != null) {
                totalMs = cached;
                invalidate();
                return;
            }
            final Context app = getContext().getApplicationContext();
            IO_EXEC.execute(() -> {
                int dur = readMediaDuration(app, u);
                DUR_CACHE.put(u.toString(), dur);
                MAIN.post(() -> {
                    totalMs = dur;
                    invalidate();
                });
            });
        }

        @Override
        protected void onDraw(Canvas c) {
            float den = getResources().getDisplayMetrics().density;
            float w = getWidth();
            float h = getHeight();
            float cy = h * 0.5f;

            boolean isActive = (uri != null && uri.equals(sVoiceUri));
            boolean isPlaying = isActive && sVoicePlaying;
            int dur = (isActive && sVoiceDurMs > 0) ? sVoiceDurMs : totalMs;
            int pos = isActive ? sVoicePosMs : 0;
            float frac = (isActive && dur > 0) ? Math.min(1f, Math.max(0f, pos / (float) dur)) : 0f;

            // Left: clean Material Play triangle or Pause bars aligned with Sonim's 10dp left grid
            float iconCx = 7f * den;
            if (isPlaying) {
                float bw = 3.2f * den;
                float bh = 12.5f * den;
                float gap = 3.2f * den;
                rect.set(iconCx - gap * 0.5f - bw, cy - bh * 0.5f,
                        iconCx - gap * 0.5f, cy + bh * 0.5f);
                c.drawRoundRect(rect, den, den, iconPaint);
                rect.set(iconCx + gap * 0.5f, cy - bh * 0.5f,
                        iconCx + gap * 0.5f + bw, cy + bh * 0.5f);
                c.drawRoundRect(rect, den, den, iconPaint);
            } else {
                float s = 6.8f * den;
                Path tri = new Path();
                tri.moveTo(iconCx - s * 0.55f, cy - s);
                tri.lineTo(iconCx + s * 0.95f, cy);
                tri.lineTo(iconCx - s * 0.55f, cy + s);
                tri.close();
                c.drawPath(tri, iconPaint);
            }

            float contentLeft = 22f * den;
            float contentRight = w;

            // Top line: "Voice message" on left, duration / live elapsed on right
            String timeLabel;
            if (isActive && dur > 0 && (isPlaying || pos > 0)) {
                timeLabel = WaveAttachmentViewer.formatDuration(pos)
                        + " / " + WaveAttachmentViewer.formatDuration(dur);
            } else if (dur > 0) {
                timeLabel = WaveAttachmentViewer.formatDuration(dur);
            } else {
                timeLabel = "";
            }
            float topBaseY = 11.5f * den;
            float timeW = timeLabel.isEmpty() ? 0f : timePaint.measureText(timeLabel);
            float availTitleW = Math.max(20f * den, contentRight - contentLeft - timeW - (timeW > 0f ? 8f * den : 0f));
            String drawnTitle = TextUtils.ellipsize(title, new android.text.TextPaint(titlePaint),
                    availTitleW, TextUtils.TruncateAt.END).toString();
            c.drawText(drawnTitle, contentLeft, topBaseY, titlePaint);
            if (!timeLabel.isEmpty()) {
                c.drawText(timeLabel, contentRight, topBaseY, timePaint);
            }

            // Bottom line: clean Material horizontal seekbar with subtle circular thumb
            float barY = h - 7f * den;
            float barH = 3f * den;
            float barRad = barH * 0.5f;
            float thumbR = 4f * den;
            float trackLeft = contentLeft + thumbR;
            float trackRight = contentRight - thumbR;
            float trackW = Math.max(10f, trackRight - trackLeft);

            rect.set(trackLeft, barY - barRad, trackRight, barY + barRad);
            c.drawRoundRect(rect, barRad, barRad, trackPaint);

            float thumbX = trackLeft + trackW * frac;
            if (frac > 0f) {
                rect.set(trackLeft, barY - barRad, thumbX, barY + barRad);
                c.drawRoundRect(rect, barRad, barRad, fillPaint);
            }
            c.drawCircle(thumbX, barY, thumbR, fillPaint);
        }
    }

    // --- Media decoding helpers ---

    /** Shader matrix that center-crops b over dst; integer translation keeps a ~1:1 draw crisp. */
    private static void mapCover(Matrix m, Bitmap b, RectF dst) {
        float bw = Math.max(1, b.getWidth());
        float bh = Math.max(1, b.getHeight());
        float s = Math.max(dst.width() / bw, dst.height() / bh);
        m.setScale(s, s);
        m.postTranslate(Math.round(dst.left + (dst.width() - bw * s) * 0.5f),
                Math.round(dst.top + (dst.height() - bh * s) * 0.5f));
    }

    /**
     * Downscales src so it just covers tw x th (the center-crop source for a view of that size).
     * Never upscales. Runs on IO_EXEC.
     */
    private static Bitmap prescaleToCover(Bitmap src, int tw, int th) {
        if (src == null || tw <= 0 || th <= 0) return src;
        float bw = Math.max(1, src.getWidth());
        float bh = Math.max(1, src.getHeight());
        float s = Math.max(tw / bw, th / bh);
        if (s >= 1f) return src;
        return downscale(src, Math.max(1, Math.round(bw * s)), Math.max(1, Math.round(bh * s)));
    }

    /**
     * Scales src down to fw x fh with successive 2x bilinear halvings (each one an exact 2x2 box
     * average) and one final bilinear step, so fine detail is averaged instead of aliasing the way a
     * single 4-6x bilinear minification does. Recycles src and intermediates (all owned here).
     */
    private static Bitmap downscale(Bitmap src, int fw, int fh) {
        Bitmap cur = src;
        try {
            while (cur.getWidth() / 2 >= fw && cur.getHeight() / 2 >= fh) {
                Bitmap half = Bitmap.createScaledBitmap(cur,
                        Math.max(1, cur.getWidth() / 2), Math.max(1, cur.getHeight() / 2), true);
                if (half != cur && cur != src) cur.recycle();
                cur = half;
            }
            if (cur.getWidth() != fw || cur.getHeight() != fh) {
                Bitmap fin = Bitmap.createScaledBitmap(cur, fw, fh, true);
                if (fin != cur && cur != src) cur.recycle();
                cur = fin;
            }
        } catch (Throwable t) {
            Log.w(TAG, "downscale failed", t);
            if (cur != src && !cur.isRecycled()) cur.recycle();
            return src;
        }
        if (cur != src) src.recycle();
        return cur;
    }

    private static Bitmap decodeVideoFrame(Context app, Uri uri) {
        return decodeVideoFrameAndDuration(app, uri, null);
    }

    private static Bitmap decodeVideoFrameAndDuration(Context app, Uri uri, int[] durOut) {
        MediaMetadataRetriever mmr = new MediaMetadataRetriever();
        try {
            mmr.setDataSource(app, uri);
            if (durOut != null && durOut.length > 0) {
                String s = mmr.extractMetadata(MediaMetadataRetriever.METADATA_KEY_DURATION);
                if (s != null) {
                    try { durOut[0] = Integer.parseInt(s); } catch (NumberFormatException ignored) {}
                }
            }
            Bitmap frame = mmr.getFrameAtTime(0, MediaMetadataRetriever.OPTION_CLOSEST_SYNC);
            if (frame == null) return null;
            int max = Math.max(frame.getWidth(), frame.getHeight());
            if (max > 340) {
                float s = 340f / max;
                return downscale(frame, Math.max(1, Math.round(frame.getWidth() * s)),
                        Math.max(1, Math.round(frame.getHeight() * s)));
            }
            return frame;
        } catch (Throwable t) {
            return null;
        } finally {
            try { mmr.release(); } catch (Throwable ignored) {}
        }
    }

    private static int readMediaDuration(Context app, Uri uri) {
        MediaMetadataRetriever mmr = new MediaMetadataRetriever();
        try {
            mmr.setDataSource(app, uri);
            String s = mmr.extractMetadata(MediaMetadataRetriever.METADATA_KEY_DURATION);
            return s == null ? -1 : Integer.parseInt(s);
        } catch (Throwable t) {
            return -1;
        } finally {
            try { mmr.release(); } catch (Throwable ignored) {}
        }
    }

    // --- String & style helpers ---

    private static String stripLegacyReply(String raw) {
        if (raw == null || !raw.startsWith(REPLY_PREFIX)) return raw == null ? "" : raw;
        int end = raw.indexOf("\u201D\n", REPLY_PREFIX.length());
        return end > 0 ? raw.substring(end + 2) : raw;
    }

    private static volatile float sDensity;

    private static boolean isAttachmentPlaceholder(String s) {
        if (s == null) return false;
        int start = 0;
        int end = s.length();
        while (start < end && s.charAt(start) <= ' ') start++;
        while (end > start && s.charAt(end - 1) <= ' ') end--;
        if (end - start < 7 || s.charAt(start) != '[' || s.charAt(end - 1) != ']') return false;
        String t = (start == 0 && end == s.length()) ? s : s.substring(start, end);
        return t.contains("couldn't download") || t.startsWith("[File:")
                || t.startsWith("[Photo") || t.startsWith("[Video")
                || t.startsWith("[Audio") || t.startsWith("[Voice");
    }

    static int accentColor() {
        return activeAccentColor();
    }

    private static int activeAccentColor() {
        try {
            int c = ComposeMessageActivity.getSendContactColor();
            if (Color.alpha(c) != 0) return c | 0xFF000000;
        } catch (Throwable ignored) {}
        return COLOR_FALLBACK_ACCENT;
    }

    private static String safeStr(String s) { return s == null ? "" : s.trim(); }

    private static int dp(Context c, int v) {
        float d = sDensity;
        if (d <= 0f) {
            d = c.getResources().getDisplayMetrics().density;
            sDensity = d;
        }
        return Math.round(v * d);
    }
}
