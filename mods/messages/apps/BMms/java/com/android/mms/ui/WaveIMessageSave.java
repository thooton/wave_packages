package com.android.mms.ui;

import android.app.Activity;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.Intent;
import android.database.Cursor;
import android.media.MediaScannerConnection;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.webkit.MimeTypeMap;
import android.widget.Toast;

import com.android.mms.model.MediaModel;
import com.android.mms.model.MediaWithTextModel;
import com.android.mms.model.SlideshowModel;
import com.android.mms.wave.WaveIMessageDb;
import com.android.mms.wave.WaveIMessageHost;
import com.android.mms.wave.imsg.MediaClient;
import com.google.android.mms.MmsException;
import com.google.android.mms.pdu.PduBody;
import com.google.android.mms.pdu.PduPart;

import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Locale;
import java.util.List;

/**
 * FEAT(imessage): "Save attachment" on an iMessage saves the full-size photo or video from the
 * server instead of the screen-size preview stored on the phone, from the conversation
 * menu or the attachment viewer.
 * Reuses one media connection via {@code keepOpen()} when saving multiple files at once.
 * Also provides local part saving to Download/ for non-iMessage MMS attachments.
 */
public final class WaveIMessageSave {
    private static final String TAG = "WaveIMsg";
    private static final Handler MAIN = new Handler(Looper.getMainLooper());

    private WaveIMessageSave() {}

    /** Attachment viewer "Save all": true if it took over saving the message at {@code msgUri}. */
    public static boolean saveAll(Activity a, Uri msgUri) {
        try {
            if (msgUri == null) return false;
            Context app = a.getApplicationContext();
            WaveIMessageDb db = WaveIMessageDb.get(app);
            Uri msg = Uri.parse(WaveIMessageDb.key(msgUri));
            if (!db.hasMedia(msg)) return false;
            List<String[]> items = new ArrayList<String[]>();
            Cursor cur = app.getContentResolver().query(Uri.parse(msg + "/part"), new String[]{"_id"}, null, null, null);
            if (cur != null) {
                try {
                    while (cur.moveToNext()) {
                        String[] m = db.mediaForPart(Uri.parse("content://mms/part/" + cur.getLong(0)));
                        if (m != null) items.add(m);
                    }
                } finally {
                    cur.close();
                }
            }
            // Files that came with the photos (PDFs, zips, ...) aren't parts: download them too.
            items.addAll(db.filesFor(msg));
            return start(a, items);
        } catch (Throwable t) {
            Log.w(TAG, "saveAll", t);
            return false;
        }
    }

    /** Attachment viewer "Save attachment": true if it took over saving the part at {@code partUri}. */
    public static boolean savePart(Activity a, Uri partUri) {
        try {
            if (partUri == null) return false;
            String[] m = original(WaveIMessageDb.get(a), partUri);
            if (m == null) return false;
            List<String[]> items = new ArrayList<String[]>();
            items.add(m);
            return start(a, items);
        } catch (Throwable t) {
            Log.w(TAG, "savePart", t);
            return false;
        }
    }

    /**
     * FEAT(imessage): "Download file" on an iMessage that came with files that have no preview
     * (PDFs, zips, ...): downloads the originals from the server into Download.
     */
    public static void downloadFiles(Activity a, Uri msgUri) {
        try {
            List<String[]> items = WaveIMessageDb.get(a).filesFor(msgUri);
            if (items.isEmpty()) return;
            if (WaveIMessageHost.get(a.getApplicationContext()).mediaClient() == null) {
                Toast.makeText(a, "iMessage isn't set up", Toast.LENGTH_SHORT).show();
                return;
            }
            start(a, items);
        } catch (Throwable t) {
            Log.w(TAG, "downloadFiles", t);
            Toast.makeText(a, "Couldn't download", Toast.LENGTH_SHORT).show();
        }
    }

    /** Conversation Save attachment and stock viewer Save all, with a local MMS/preview fallback. */
    public static void saveMessage(Activity a, Uri message) {
        if (message == null || saveAll(a, message)) return;
        WaveCardDownload.withCard(a, dest -> {
            Context app = a.getApplicationContext();
            new Thread(() -> {
                try {
                    PduBody body = SlideshowModel.getPduBody(app, message);
                    List<Uri> uris = new ArrayList<>();
                    List<String> mimes = new ArrayList<>();
                    List<String> names = new ArrayList<>();
                    for (int i = 0; body != null && i < body.getPartsNum(); i++) {
                        PduPart part = body.getPart(i);
                        String type = text(part.getContentType());
                        Uri uri = part.getDataUri();
                        if (uri == null || !exportable(type)) continue;
                        uris.add(uri);
                        mimes.add(type);
                        byte[] name = part.getName();
                        if (name == null) name = part.getFilename();
                        if (name == null) name = part.getContentLocation();
                        names.add(text(name));
                    }
                    saveParts(app, dest, uris, mimes, names);
                } catch (MmsException | RuntimeException e) {
                    Log.w(TAG, "Could not load MMS attachments", e);
                    toast(app, "Couldn't read attachments");
                }
            }, "wave-mms-save-all").start();
        });
    }

    public static void saveMessageId(Activity a, long msgId) {
        saveMessage(a, Uri.parse("content://mms/" + msgId));
    }

    /** Save all in the stock attachment viewer, including iMessage files without previews. */
    public static void saveSlides(Activity a, List<MediaWithTextModel> slides) {
        Intent intent = a.getIntent();
        if (intent != null && saveAll(a, intent.getData())) return;
        if (slides == null) return;
        List<Uri> uris = new ArrayList<>();
        List<String> mimes = new ArrayList<>();
        List<String> names = new ArrayList<>();
        for (MediaWithTextModel slide : slides) {
            MediaModel model = slide == null ? null : slide.getMediaModel();
            if (model == null || model.getUri() == null) continue;
            Uri uri = model.getUri();
            String type = model.getContentType();
            if (type == null || !exportable(type)) continue;
            uris.add(uri);
            mimes.add(type);
            names.add(model.getSrc());
        }
        saveLocalParts(a, uris, mimes, names);
    }

    public static void saveSlide(Activity a, List<MediaWithTextModel> slides, int index) {
        if (slides == null || index < 0 || index >= slides.size()) return;
        MediaWithTextModel slide = slides.get(index);
        MediaModel part = slide == null ? null : slide.getMediaModel();
        if (part != null && part.getContentType() != null && exportable(part.getContentType())) {
            saveFromViewer(a, part.getUri(), part.getContentType(), part.getSrc());
        }
    }

    private static String[] original(WaveIMessageDb db, Uri part) {
        if (!"content".equals(part.getScheme()) || !"mms".equals(part.getAuthority())) return null;
        return db.mediaForPart(Uri.parse("content://mms/part/" + part.getLastPathSegment()));
    }

    /** Stock inline and full-screen viewers have a URI and may also know the name and type. */
    public static void saveFromViewer(Context context, Uri part, String mime, String name) {
        Context owner = context;
        while (owner instanceof ContextWrapper && !(owner instanceof Activity)) {
            Context base = ((ContextWrapper) owner).getBaseContext();
            if (base == owner) break;
            owner = base;
        }
        if (!(owner instanceof Activity)) {
            toast(context, "Couldn't open SD card access");
            return;
        }
        Activity a = (Activity) owner;
        if (!savePart(a, part)) saveLocalPart(a, part, mime, name);
    }

    public static void saveLocalPart(Activity a, Uri part, String mime, String name) {
        if (part == null) return;
        saveLocalParts(a, Collections.singletonList(part), Collections.singletonList(mime),
                Collections.singletonList(name));
    }

    public static void saveLocalParts(Activity a, List<Uri> uris, List<String> mimes, List<String> names) {
        if (a == null || uris == null || uris.isEmpty()) return;
        WaveCardDownload.withCard(a, dest -> {
            Context app = a.getApplicationContext();
            new Thread(() -> saveParts(app, dest, uris, mimes, names), "wave-mms-save-all").start();
        });
    }

    private static void saveParts(Context app, WaveCardDownload.Destination dest, List<Uri> uris,
                                  List<String> mimes, List<String> names) {
        int saved = 0;
        for (int i = 0; i < uris.size(); i++) {
            Uri uri = uris.get(i);
            if (uri == null) continue;
            try {
                String mime = mimes != null && i < mimes.size() ? mimes.get(i) : null;
                if (mime == null) mime = app.getContentResolver().getType(uri);
                if (mime == null && "file".equals(uri.getScheme())) {
                    String ext = MimeTypeMap.getFileExtensionFromUrl(uri.toString());
                    if (ext != null) mime = MimeTypeMap.getSingleton().getMimeTypeFromExtension(ext.toLowerCase(Locale.ROOT));
                }
                String name = names != null && i < names.size() ? names.get(i) : null;
                if (name == null && "file".equals(uri.getScheme())) name = uri.getLastPathSegment();
                try (InputStream in = app.getContentResolver().openInputStream(uri)) {
                    File file = dest.save(cleanName(name, mime), in);
                    scan(app, file, mime);
                    saved++;
                }
            } catch (IOException | RuntimeException e) {
                Log.w(TAG, "Could not save MMS part", e);
            }
        }
        report(app, saved, uris.size(), "Couldn't save attachments");
    }

    /** Downloads originals; false means the caller can save the preview instead. */
    private static boolean start(Activity a, List<String[]> items) {
        if (items.isEmpty()) return false;
        Context app = a.getApplicationContext();
        MediaClient mc = WaveIMessageHost.get(app).mediaClient();
        if (mc == null) {
            toast(app, "iMessage isn't set up; saving the preview");
            return false;
        }
        WaveCardDownload.withCard(a, dest -> {
            toast(app, items.size() == 1 ? "Downloading " + displayName(items.get(0)[1]) + "…"
                    : "Downloading " + items.size() + " files…");
            new Thread(() -> {
                int saved = 0;
                boolean reuse = items.size() > 1;
                if (reuse) mc.keepOpen();
                try {
                    for (String[] item : items) {
                        File tmp = null;
                        try {
                            tmp = File.createTempFile("imessage-", ".download", app.getCacheDir());
                            MediaClient.Result result = mc.download(item[0], true, tmp, null);
                            String name = result.name != null && !result.name.isEmpty() ? result.name : item[1];
                            try (InputStream in = new FileInputStream(result.file)) {
                                File file = dest.save(exportName(name), in);
                                scan(app, file, null);
                                saved++;
                            }
                        } catch (IOException | RuntimeException e) {
                            Log.w(TAG, "Could not save full-size attachment", e);
                        } finally {
                            if (tmp != null) {
                                tmp.delete();
                                new File(tmp.getPath() + ".part").delete();
                            }
                        }
                    }
                } finally {
                    if (reuse) mc.close();
                }
                report(app, saved, items.size(), "Couldn't download attachments");
            }, "wave-imsg-save").start();
        });
        return true;
    }

    private static String text(byte[] value) {
        return value == null ? "" : new String(value, StandardCharsets.UTF_8);
    }

    private static boolean exportable(String mime) {
        String type = mime.toLowerCase(Locale.ROOT);
        return type.startsWith("image/") || type.startsWith("video/") || type.startsWith("audio/")
                || type.equals("text/x-vcard") || type.equals("text/x-vcalendar") || type.equals("application/ogg");
    }

    private static void scan(Context app, File file, String mime) {
        MediaScannerConnection.scanFile(app, new String[] {file.getPath()}, mime == null ? null : new String[] {mime}, null);
    }

    private static void report(Context app, int saved, int total, String fail) {
        if (saved == 0) toast(app, fail);
        else if (saved != total) toast(app, saved + " of " + total + " saved to SD card/Download");
        else toast(app, saved == 1 ? "Saved to SD card/Download" : saved + " files saved to SD card/Download");
    }

    private static String displayName(String name) {
        return name == null || name.trim().isEmpty() ? "file" : name.trim();
    }

    private static String cleanName(String filename, String mime) {
        String s = filename == null ? "" : filename.trim();
        int slash = Math.max(s.lastIndexOf('/'), s.lastIndexOf('\\'));
        if (slash >= 0) s = s.substring(slash + 1);
        if (s.startsWith("imsg") && s.contains("_")) {
            int us = s.indexOf('_');
            if (us > 0 && us < 8 && us + 1 < s.length()) s = s.substring(us + 1);
        }
        s = s.replaceAll("[^A-Za-z0-9._-]", "_");
        if (s.isEmpty() || ".".equals(s) || "..".equals(s)) s = "attachment";
        if (s.indexOf('.') < 0 && mime != null) {
            String type = mime.toLowerCase(Locale.ROOT);
            String ext = type.equals("text/x-vcard") ? "vcf" : type.equals("text/x-vcalendar") ? "vcs"
                    : MimeTypeMap.getSingleton().getExtensionFromMimeType(type);
            if (ext != null && !ext.isEmpty()) s = s + "." + ext;
        }
        return s;
    }

    private static String exportName(String name) {
        String clean = displayName(name).replaceAll("[\\\\/:*?\"<>|\\p{Cntrl}]", "_");
        return ".".equals(clean) || "..".equals(clean) ? "attachment" : clean;
    }

    private static void toast(final Context app, final String msg) {
        MAIN.post(new Runnable() {
            @Override
            public void run() {
                Toast.makeText(app, msg, Toast.LENGTH_LONG).show();
            }
        });
    }
}
