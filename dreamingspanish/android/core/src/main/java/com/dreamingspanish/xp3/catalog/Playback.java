package com.dreamingspanish.xp3.catalog;

import java.util.Collections;
import java.util.Map;

/** A short-lived official HLS URL. Do not log, cache, share or alter the URL. */
public final class Playback {
    public final String url;
    // The manifest URL authorizes playback; do not send the guest token to resource hosts.
    public final Map<String, String> headers = Collections.emptyMap();

    Playback(String url) {
        this.url = url;
    }
}
