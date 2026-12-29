package com.dreamingspanish.xp3.catalog;

/** Dreaming's playback decision for the signed-in account. Never log, cache or share a stream URL. */
public final class Playback {
    public enum Status { STREAM, SIGN_IN, UNAVAILABLE }

    static final Playback SIGN_IN = new Playback(Status.SIGN_IN, null);
    static final Playback UNAVAILABLE = new Playback(Status.UNAVAILABLE, null);

    public final Status status;
    public final String diagnostic;
    // The signed URL authorizes playback. Never send the account's token to media hosts.
    public final String url;
    /** A public test stream rather than one of Dreaming's: see Fixture. */
    final boolean sample;

    /** A public test stream. */
    Playback(String url) {
        this(Status.STREAM, url, null, true);
    }

    private Playback(Status status, String url) {
        this(status, url, null);
    }

    Playback(Status status, String url, String diagnostic) {
        this(status, url, diagnostic, false);
    }

    private Playback(Status status, String url, String diagnostic, boolean sample) {
        this.status = status;
        this.diagnostic = diagnostic;
        this.url = url;
        this.sample = sample;
    }
}
