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

    public Failure(Kind kind, String message) {
        super(message);
        this.kind = kind;
    }

    public static Failure of(Kind kind) {
        switch (kind) {
            case NETWORK: return new Failure(kind, "No network, or the site couldn't be reached.");
            case BLOCKED: return new Failure(kind, "The site turned the request away.");
            case UNAVAILABLE: return new Failure(kind, "The site isn't working right now.");
            case UNREADABLE: return new Failure(kind, "The site's page couldn't be read.");
            default: return new Failure(kind, "The recipe isn't there any more.");
        }
    }

    /** Whether asking again may work. */
    public boolean retryable() {
        return kind != Kind.GONE;
    }
}
