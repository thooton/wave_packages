package com.dreamingspanish.xp3.catalog;

import com.xp3.common.Http;

import java.io.IOException;
import java.net.URI;
import java.util.HashSet;
import java.util.LinkedHashSet;
import java.util.Set;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** Selects one compatible official rendition rather than adapting on Android 8.1. */
final class Hls {
    private static final int MIN_HEIGHT = 240;
    private static final int MAX_REDIRECTS = 3;
    private static final String STREAM = "#EXT-X-STREAM-INF:";
    private static final String MEDIA = "#EXT-X-MEDIA:";
    private static final Pattern ATTRIBUTE = Pattern.compile("(?:^|,)\\s*([A-Z0-9-]+)=(\"[^\"]*\"|[^,]*)");
    private static final Pattern RESOLUTION = Pattern.compile("([0-9]{1,4})x([0-9]{1,4})");

    interface Reader {
        Manifest read(URI manifest) throws IOException;
    }

    interface Exchange {
        Manifest get(URI uri) throws IOException, InterruptedException;
    }

    static final class Manifest {
        final URI uri;
        final int status;
        final String body;
        final String location;
        final boolean redirected;

        Manifest(URI uri, int status, String body, String location, boolean redirected) {
            this.uri = uri;
            this.status = status;
            this.body = body;
            this.location = location;
            this.redirected = redirected;
        }
    }

    static final class Selection {
        final URI uri;
        final String diagnostic;

        Selection(URI uri, String diagnostic) {
            this.uri = uri;
            this.diagnostic = diagnostic;
        }
    }

    private Hls() { }

    static Manifest fetch(Http http, URI uri) throws IOException {
        return fetch(uri, current -> {
            // The signed URL is sufficient. Never attach a bearer or cookies, even on the API host.
            Http.Response response = http.send(Http.Request.to(current).timeout(15000)
                .header("Accept", "application/vnd.apple.mpegurl, application/x-mpegURL, */*"));
            return new Manifest(current, response.status(), response.body(), response.header("Location"), false);
        });
    }

    static Manifest fetch(URI current, Exchange exchange) throws IOException {
        if (!allowed(current)) return new Manifest(current, 0, null, null, false);
        for (int hops = 0; ; hops++) {
            Manifest response;
            try {
                response = exchange.get(current);
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
                throw new IOException("Request cancelled.");
            } catch (IOException e) {
                // Network exceptions can contain signed URLs.
                return new Manifest(current, 0, null, null, hops > 0);
            }
            int status = response.status;
            if (status == 200) return new Manifest(current, status, response.body, null, hops > 0);
            boolean redirect = status == 301 || status == 302 || status == 303 || status == 307 || status == 308;
            URI next = redirect && hops < MAX_REDIRECTS ? child(current, response.location) : null;
            if (next == null) return new Manifest(current, status, null, null, hops > 0 || redirect);
            current = next;
        }
    }

    static String select(URI uri, String text) {
        URI choice = inspect(new Manifest(uri, 200, text, null, false)).uri;
        return choice == null ? null : choice.toASCIIString();
    }

    static Selection inspect(Manifest manifest) {
        String prefix = "HTTP " + (manifest.status == 0 ? "not received" : manifest.status)
            + "; redirect " + yesNo(manifest.redirected);
        String text = manifest.status == 200 ? manifest.body : null;
        if (text == null || text.length() > 512_000) return new Selection(null, prefix);
        String[] lines = text.split("\\r?\\n", -1);
        if (!"#EXTM3U".equals(lines[0])) return new Selection(null, prefix + "; not an HLS playlist");

        boolean master = false;
        boolean media = false;
        boolean map = false;
        Set<String> externalAudio = new HashSet<>();
        for (int i = 1; i < lines.length; i++) {
            String line = lines[i].trim();
            if (line.startsWith("#EXTINF:")) media = true;
            if (line.startsWith("#EXT-X-MAP:")) map = true;
            if (line.startsWith("#EXT-X-I-FRAME-STREAM-INF:")) master = true;
            if (!line.startsWith(MEDIA)) continue;
            master = true;
            String attrs = line.substring(MEDIA.length());
            String group = attribute(attrs, "GROUP-ID");
            String source = attribute(attrs, "URI");
            if ("AUDIO".equals(attribute(attrs, "TYPE")) && group != null && source != null && !source.isEmpty()) {
                externalAudio.add(group);
            }
        }

        Set<String> codecs = new LinkedHashSet<>();
        Set<String> resolutions = new LinkedHashSet<>();
        int count = 0;
        Variant lowest = null;
        Variant lowestEligible = null;
        for (int i = 1; i < lines.length; i++) {
            String line = lines[i].trim();
            if (!line.startsWith(STREAM)) continue;
            master = true;
            count++;
            if (i + 1 == lines.length) break;
            String attrs = line.substring(STREAM.length());
            Variant variant = new Variant(child(manifest.uri, lines[i + 1].trim()), attrs, codecs);
            if (variant.resolution != null && resolutions.size() < 6) resolutions.add(variant.resolution);
            if (variant.url == null || variant.bandwidth <= 0 || !variant.compatible
                || externalAudio.contains(attribute(attrs, "AUDIO"))) continue;
            if (lowest == null || variant.bandwidth < lowest.bandwidth) lowest = variant;
            if (variant.height >= MIN_HEIGHT && (lowestEligible == null || variant.bandwidth < lowestEligible.bandwidth)) {
                lowestEligible = variant;
            }
        }
        Variant choice = lowestEligible == null ? lowest : lowestEligible;
        URI playable = map ? null : master ? (choice == null ? null : choice.url) : (media ? manifest.uri : null);
        return new Selection(playable, prefix + "; variants " + count + "\nCodecs: " + codecs
            + "\nSizes: " + resolutions + "\nSeparate audio: " + yesNo(!externalAudio.isEmpty())
            + "; EXT-X-MAP: " + yesNo(map));
    }

    private static String yesNo(boolean flag) { return flag ? "yes" : "no"; }

    private static String attribute(String attributes, String name) {
        Matcher attr = ATTRIBUTE.matcher(attributes);
        while (attr.find()) {
            if (!name.equals(attr.group(1))) continue;
            String value = attr.group(2);
            return value.startsWith("\"") ? value.substring(1, value.length() - 1) : value.trim();
        }
        return null;
    }

    private static URI child(URI manifest, String target) {
        URI url = resolve(manifest, target);
        return url != null && allowed(url) ? url : null;
    }

    /** Where `target` points from a playlist, or null if it isn't an address. Check it with allowed(). */
    static URI resolve(URI manifest, String target) {
        if (target == null || target.isEmpty() || target.startsWith("#") || target.length() > 8192) return null;
        try {
            if (target.charAt(0) == '?') {
                // URI.resolve loses the final path component for a query-only reference.
                String base = manifest.toASCIIString();
                int query = base.indexOf('?');
                return URI.create((query < 0 ? base : base.substring(0, query)) + target);
            }
            return manifest.resolve(target);
        } catch (IllegalArgumentException e) {
            return null;
        }
    }

    static boolean allowed(URI url) {
        String host = url.getHost();
        return "https".equals(url.getScheme()) && url.getUserInfo() == null && url.getPort() == -1
            && url.getRawFragment() == null && host != null && (AccountPlayback.SITE.equals(host)
            || AccountPlayback.CLOUDFLARE.equals(host) || host.endsWith(".b-cdn.net"));
    }

    private static final class Variant {
        final URI url;
        final long bandwidth;
        final int height;
        final String resolution;
        final boolean compatible;

        Variant(URI url, String attributes, Set<String> diagnostics) {
            this.url = url;
            bandwidth = number(attribute(attributes, "BANDWIDTH"));
            String size = attribute(attributes, "RESOLUTION");
            Matcher parsed = size == null ? null : RESOLUTION.matcher(size);
            if (parsed != null && parsed.matches()) {
                height = Integer.parseInt(parsed.group(2));
                resolution = Integer.parseInt(parsed.group(1)) + "x" + height;
            } else {
                height = 0;
                resolution = null;
            }
            String advertised = attribute(attributes, "CODECS");
            boolean avc = false;
            boolean unsupported = false;
            if (advertised == null) diagnostics.add("unspecified");
            else for (String raw : advertised.split(",", -1)) {
                String value = raw.trim();
                int dot = value.indexOf('.');
                String codec = dot == -1 ? value : value.substring(0, dot);
                // Report only known names; provider or malformed text is not displayable metadata.
                switch (codec) {
                    case "avc1": case "avc3": avc = true; diagnostics.add(codec); break;
                    case "mp4a": diagnostics.add(codec); break;
                    case "hvc1": case "hev1": case "av01": case "vp09": case "ac-3": case "ec-3":
                        diagnostics.add(codec); unsupported = true; break;
                    default: diagnostics.add("other"); unsupported = true;
                }
            }
            compatible = advertised == null || (avc && !unsupported);
        }

        private static long number(String value) {
            if (value == null) return 0;
            try {
                return Long.parseLong(value);
            } catch (NumberFormatException e) {
                return 0;
            }
        }
    }
}
