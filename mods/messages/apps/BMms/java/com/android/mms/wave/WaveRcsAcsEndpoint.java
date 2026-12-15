package com.android.mms.wave;

import java.io.IOException;
import java.net.URI;
import java.net.URISyntaxException;

/** ACS requests contain subscriber identifiers and tokens. Do not guess their destination. */
final class WaveRcsAcsEndpoint {
    private WaveRcsAcsEndpoint() {}

    static String https(String raw) throws IOException {
        String url = raw == null ? "" : raw.trim();
        if (url.isEmpty()) throw new IOException("No RCS configuration server was provided for this SIM");
        if (url.regionMatches(true, 0, "http://", 0, 7)) {
            url = "https://" + url.substring(7);
        } else if (!url.regionMatches(true, 0, "https://", 0, 8)) {
            if (url.contains("://") || url.startsWith("//")) throw invalid();
            url = "https://" + url;
        }
        try {
            URI uri = new URI(url);
            if (!"https".equalsIgnoreCase(uri.getScheme()) || uri.getHost() == null
                    || uri.getRawUserInfo() != null || uri.getRawFragment() != null
                    || uri.getPort() == 0 || uri.getPort() > 65535) {
                throw invalid();
            }
            // Do not rewrite a path or query supplied by the carrier.
            return uri.toASCIIString();
        } catch (URISyntaxException e) {
            throw invalid();
        }
    }

    static String hostForLog(String raw) {
        try {
            return new URI(https(raw)).getHost();
        } catch (IOException | URISyntaxException e) {
            return "unknown";
        }
    }

    private static IOException invalid() {
        // Never echo the input: the ACS URL may contain account-specific query parameters.
        return new IOException("Invalid RCS configuration server URL");
    }
}
