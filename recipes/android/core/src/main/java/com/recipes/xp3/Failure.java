package com.recipes.xp3;

import java.io.IOException;

/**
 * Why a search or a recipe didn't come, phrased for the screen. A source
 * throws one of these for everything that goes wrong, never quoting a
 * page's body.
 */
public final class Failure extends IOException {

    public enum Kind {
        /** No network, a timeout, a failed connection. */
        NETWORK,
        /** The site turned the request away (403, 429, a bot check). */
        BLOCKED,
        /** The site is down or failing (5xx). */
        UNAVAILABLE,
        /** The answer came but couldn't be read: the site changed shape. */
        UNREADABLE,
        /** The recipe isn't there any more (404, 410). */
        GONE,
    }

    public final Kind kind;
    /** The HTTP status that caused it, or 0 when it wasn't one. */
    public final int status;

    public Failure(Kind kind, String message) {
        this(kind, message, 0);
    }

    public Failure(Kind kind, String message, int status) {
        super(message);
        this.kind = kind;
        this.status = status;
    }

    public static Failure of(Kind kind) {
        return of(kind, 0);
    }

    /** As {@link #of(Kind)}, remembering the HTTP status behind it. */
    public static Failure of(Kind kind, int status) {
        switch (kind) {
            case NETWORK: return new Failure(kind, "No network, or the site couldn't be reached.", status);
            case BLOCKED: return new Failure(kind, "The site turned the request away.", status);
            case UNAVAILABLE: return new Failure(kind, "The site isn't working right now.", status);
            case UNREADABLE: return new Failure(kind, "The site's page couldn't be read.", status);
            default: return new Failure(kind, "The recipe isn't there any more.", status);
        }
    }

    /** Whether asking again may work. */
    public boolean retryable() {
        return kind != Kind.GONE;
    }
}
