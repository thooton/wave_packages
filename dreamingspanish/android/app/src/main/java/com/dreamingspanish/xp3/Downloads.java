package com.dreamingspanish.xp3;

import android.content.Context;

import com.dreamingspanish.xp3.catalog.Download;
import com.dreamingspanish.xp3.catalog.Playback;
import com.dreamingspanish.xp3.catalog.Video;

import java.io.File;
import java.io.IOException;

/**
 * Where the lesson being watched is kept: in this app's own cache folder, on
 * the SD card if there is one with room, or else on the phone. Only the last
 * lesson is kept, for coming back to it, and not for more than a day.
 */
final class Downloads {
    private static final String FOLDER = "lesson";
    private static final long KEPT_MS = 24 * 60 * 60 * 1000L;
    /** Room to ask for: more than Dreaming's 240-line lessons are expected to need. */
    private static final long BYTES_A_SECOND = 150 * 1024;
    private static final long CARD_SPARE = 32L * 1024 * 1024;
    /** Android calls the phone's storage low under 500 MB; stay clear of that. */
    private static final long PHONE_SPARE = 600L * 1024 * 1024;

    private Downloads() {}

    /**
     * Starts downloading, on a worker thread. Null when it can't be kept (no
     * room, or not a plain recording): then play the stream's own address.
     */
    static Download start(Context context, Video video, Playback stream) {
        try {
            File root = root(context, video);
            return root == null ? null : Download.start(stream, video.id, root);
        } catch (IOException | RuntimeException e) {
            // Not logged: it can hold the signed address.
            return null;
        }
    }

    /** Deletes what is older than a day, on a worker thread. */
    static void sweep(Context context) {
        long now = System.currentTimeMillis();
        for (File root : roots(context)) {
            File[] lessons = root.listFiles();
            if (lessons == null) continue;
            for (File lesson : lessons) {
                long age = now - lesson.lastModified();
                if (age < 0 || age > KEPT_MS) Download.clear(root, null);
            }
        }
    }

    /** Deletes everything kept, on a worker thread. */
    static void clear(Context context) {
        for (File root : roots(context)) Download.clear(root, null);
    }

    private static File root(Context context, Video video) {
        long need = Math.max(video.durationSeconds, 10 * 60) * BYTES_A_SECOND;
        File chosen = null;
        File phone = phone(context);
        for (File root : roots(context)) {
            if (!root.isDirectory() && !root.mkdirs()) continue;
            // What is kept there already is either this lesson or about to go.
            long room = root.getUsableSpace() + size(root);
            if (chosen == null && room > need + (root.equals(phone) ? PHONE_SPARE : CARD_SPARE)) chosen = root;
            else Download.clear(root, null);
        }
        return chosen;
    }

    private static long size(File root) {
        long size = 0;
        File[] lessons = root.listFiles();
        if (lessons == null) return 0;
        for (File lesson : lessons) {
            File[] files = lesson.listFiles();
            if (files != null) for (File file : files) size += file.length();
        }
        return size;
    }

    private static File phone(Context context) {
        return new File(context.getCacheDir(), FOLDER);
    }

    /** The card's first. The app's own folder on a card needs no permission. */
    private static File[] roots(Context context) {
        File[] shared = context.getExternalCacheDirs();
        File card = null;
        // The first is the phone's own shared storage; one that isn't in is null.
        for (int i = 1; i < shared.length && card == null; i++) card = shared[i];
        return card == null ? new File[] {phone(context)} : new File[] {new File(card, FOLDER), phone(context)};
    }
}
