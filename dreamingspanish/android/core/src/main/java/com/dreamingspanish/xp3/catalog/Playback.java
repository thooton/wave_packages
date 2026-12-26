package com.dreamingspanish.xp3.catalog;

/** The official guest playback decision. Never log, cache or share a stream URL. */
public final class Playback {
    public enum Status { STREAM, SIGN_IN, UNAVAILABLE }

    static final Playback SIGN_IN = new Playback(Status.SIGN_IN, null);
    static final Playback UNAVAILABLE = new Playback(Status.UNAVAILABLE, null);

    public final Status status;
    // The signed URL authorizes playback. Never send a guest credential to media hosts.
    public final String url;

    Playback(String url) {
        this(Status.STREAM, url);
    }

    private Playback(Status status, String url) {
        this.status = status;
        this.url = url;
    }
}
