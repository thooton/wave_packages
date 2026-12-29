package com.dreamingspanish.xp3.catalog;

import java.io.File;
import java.io.IOException;
import java.net.URI;

/** Free Spanish videos, in the site's Easy order. Call on a worker thread. */
public interface Catalog {
    static Catalog live() {
        return live(null);
    }

    /** Use the app's private, non-backed-up directory for metadata and the sign-in. */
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

    /** The video before this one in the feed, or null before the first. */
    Video previous(Video video) throws IOException;

    /** The video after this one in the feed, or null after the last. */
    Video next(Video video) throws IOException;

    /** Fetches a snapshot, invalidating previous cursors only on success. */
    default void refresh() throws IOException { }

    /** Offers a native stream only to a signed-in account Dreaming lets watch this lesson. */
    Playback play(Video video) throws IOException;

    /** Requests a one-time code through Dreaming. No media can be requested by this call. */
    default SignIn requestCode(String email) throws IOException { return SignIn.UNAVAILABLE; }

    /** Asks Dreaming to create a free account; it emails a code to finish with. */
    default SignIn createAccount(String name, String email) throws IOException { return SignIn.UNAVAILABLE; }

    /**
     * Goes on with a code already emailed, without asking for another: for the
     * account with this email, or with null for the account being created.
     */
    default void haveCode(String email) { }

    /** Submits the emailed code for the last requestCode, createAccount or haveCode. */
    default SignIn verifyCode(String code) throws IOException { return SignIn.UNAVAILABLE; }

    /** Whether a sign-in is kept. Safe on the main thread, as is signOut. */
    default boolean signedIn() { return false; }

    default void signOut() { }
}
