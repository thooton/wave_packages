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
        return live(privateDir, false);
    }

    /** A private trial can inspect the selected media playlist for format diagnostics. */
    static Catalog live(File privateDir, boolean inspectRendition) {
        return new DreamingCatalog(URI.create("https://app.dreaming.com"), privateDir, null, inspectRendition);
    }

    /** Null starts at the first page; otherwise pass a cursor from this catalog. */
    Page page(String cursor) throws IOException;

    /** Starts at the first video with a displayed difficulty at or above the given score. */
    Page from(int difficulty) throws IOException;

    /** Fetches a snapshot, invalidating previous cursors only on success. */
    default void refresh() throws IOException { }

    /** Checks the guest wall and access before offering any native stream. */
    Playback play(Video video) throws IOException;

    /** Requests a one-time code through Dreaming. No media can be requested by this call. */
    default SignIn requestCode(String email) throws IOException { return SignIn.UNAVAILABLE; }

    /** Submits the emailed code against the same guest session that requested it. */
    default SignIn verifyCode(String code) throws IOException { return SignIn.UNAVAILABLE; }

    /** Same guest for the official watch page. Use only in its first-party WebView origin. */
    default String watchGuest(Video video) throws IOException { return null; }
}
