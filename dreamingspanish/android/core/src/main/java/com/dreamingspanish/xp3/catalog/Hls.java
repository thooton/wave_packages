package com.dreamingspanish.xp3.catalog;

import com.xp3.common.Http;

import java.io.IOException;
import java.net.URI;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** Selects one official rendition to avoid Android 8.1's adaptive HLS switches. */
final class Hls {
    private static final int MIN_HEIGHT = 240;
    private static final String STREAM = "#EXT-X-STREAM-INF:";
    private static final Pattern ATTRIBUTE = Pattern.compile("(?:^|,)([A-Z0-9-]+)=(\"[^\"]*\"|[^,]*)");
    private static final Pattern RESOLUTION = Pattern.compile("[0-9]+x([0-9]+)");

    interface Reader {
        String read(URI manifest) throws IOException;
    }

    private Hls() { }

    static String fetch(Http http, URI master) throws IOException {
        try {
            // Playback credentials are in the service's signed URL only.
            Http.Response response = http.send(Http.Request.to(master).timeout(15000)
                .header("Accept", "application/vnd.apple.mpegurl, application/x-mpegURL, */*"));
            return response.status() == 200 ? response.body() : null;
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            throw new IOException("Request cancelled.");
        } catch (IOException e) {
            // Never forward network errors here: they can quote the signed path.
            throw new IOException("Could not load the Dreaming Spanish video stream.");
        }
    }

    static String select(URI manifest, String text) {
        if (text == null || text.length() > 512_000) return null;
        String[] lines = text.split("\\r?\\n", -1);
        if (!"#EXTM3U".equals(lines[0])) return null;

        boolean master = false;
        boolean media = false;
        Variant lowest = null;
        Variant lowestEligible = null;
        for (int i = 1; i < lines.length; i++) {
            String line = lines[i].trim();
            if (line.startsWith("#EXTINF:")) media = true;
            if (line.startsWith("#EXT-X-I-FRAME-STREAM-INF:") || line.startsWith("#EXT-X-MEDIA:")) master = true;
            if (!line.startsWith(STREAM)) continue;
            master = true;
            if (i + 1 == lines.length) break;
            URI url = child(manifest, lines[i + 1].trim());
            if (url == null) continue;
            Variant variant = new Variant(url, line.substring(STREAM.length()));
            if (variant.bandwidth <= 0) continue;
            if (lowest == null || variant.bandwidth < lowest.bandwidth) lowest = variant;
            if (variant.height >= MIN_HEIGHT && (lowestEligible == null || variant.bandwidth < lowestEligible.bandwidth)) {
                lowestEligible = variant;
            }
        }
        if (!master) return media ? manifest.toASCIIString() : null;
        Variant choice = lowestEligible == null ? lowest : lowestEligible;
        return choice == null ? null : choice.url.toASCIIString();
    }

    private static URI child(URI manifest, String target) {
        if (target.isEmpty() || target.startsWith("#")) return null;
        try {
            URI url = manifest.resolve(target);
            String host = url.getHost();
            // The master is first-party; trust only its HTTPS watch and media hosts.
            if (!"https".equals(url.getScheme()) || url.getUserInfo() != null || url.getPort() != -1
                || url.getRawFragment() != null || host == null) return null;
            return GuestPlayback.SITE.equals(host) || GuestPlayback.CLOUDFLARE.equals(host)
                || host.endsWith(".b-cdn.net") ? url : null;
        } catch (IllegalArgumentException e) {
            return null;
        }
    }

    private static final class Variant {
        final URI url;
        long bandwidth;
        long height;

        Variant(URI url, String attributes) {
            this.url = url;
            Matcher attr = ATTRIBUTE.matcher(attributes);
            while (attr.find()) {
                String key = attr.group(1);
                String value = attr.group(2);
                if ("BANDWIDTH".equals(key)) bandwidth = number(value);
                if ("RESOLUTION".equals(key)) {
                    Matcher resolution = RESOLUTION.matcher(value);
                    if (resolution.matches()) height = number(resolution.group(1));
                }
            }
        }

        private static long number(String value) {
            try {
                return Long.parseLong(value);
            } catch (NumberFormatException e) {
                return 0;
            }
        }
    }
}
