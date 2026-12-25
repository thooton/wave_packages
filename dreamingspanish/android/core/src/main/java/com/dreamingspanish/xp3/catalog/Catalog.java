package com.dreamingspanish.xp3.catalog;

import java.io.File;
import java.io.IOException;
import java.net.URI;

/** Free Spanish videos, in the site's Easy order. Call on a worker thread. */
public interface Catalog {
    static Catalog live() {
        return live(null);
    }

    /** Use the app's private, non-backed-up directory for metadata and its guest session. */
    static Catalog live(File privateDir) {
        return new DreamingCatalog(URI.create("https://app.dreaming.com"), privateDir);
    }

    /** Null starts at the first page; otherwise pass a cursor from this catalog. */
    Page page(String cursor) throws IOException;

    /** Starts at the first video with a displayed difficulty at or above the given score. */
    Page from(int difficulty) throws IOException;

    /** Fetches a snapshot, invalidating previous cursors only on success. */
    default void refresh() throws IOException { }

    /** Returns null when playback should be handed off to the official watch page. */
    Playback play(Video video) throws IOException;
}
