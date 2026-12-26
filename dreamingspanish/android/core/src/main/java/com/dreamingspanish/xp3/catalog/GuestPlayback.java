package com.dreamingspanish.xp3.catalog;

import com.xp3.common.Disk;
import com.xp3.common.Http;
import com.xp3.common.Json;

import java.io.File;
import java.io.IOException;
import java.net.URI;
import java.util.Map;
import java.util.regex.Pattern;

/** Uses the same guest account and authorization checks as the official web client. */
final class GuestPlayback {
    private static final Pattern OPAQUE_TOKEN = Pattern.compile("[A-Za-z0-9._~-]{1,4096}");
    static final String SITE = "app.dreaming.com";
    static final String CLOUDFLARE = "customer-l8n40akujbwklfhd.cloudflarestream.com";
    private final Http http;
    private final URI origin;
    private final File sessionFile;
    private final Hls.Reader playlists;
    private String guest;

    GuestPlayback(Http http, URI origin, File privateDir, Hls.Reader playlists) {
        this.http = http;
        this.origin = origin;
        this.playlists = playlists;
        sessionFile = privateDir == null ? null : new File(privateDir, "dreaming-guest-v1");
    }

    synchronized Playback resolve(String id) throws IOException {
        if (watchGuest() == null) return Playback.UNAVAILABLE;

        // Only the known guest-enabled assignment plays natively. An unknown
        // response never authorizes media, nor does a catalog "free" label alone.
        Http.Response current = request("/api/user?timezone=0", guest);
        if (current.status() == 401 || current.status() == 403) return Playback.SIGN_IN;
        Map<String, Object> account = body(current);
        if (account == null) return Playback.UNAVAILABLE;
        Map<String, Object> user = Json.child(account, "user");
        String flow = Json.text(Json.child(user, "abTests"), "conversionFlow");
        if ("A".equals(flow)) return Playback.SIGN_IN;
        if (!"B".equals(flow)) return Playback.UNAVAILABLE;

        Map<String, Object> details = body(request("/api/video?id=" + id, guest));
        if (details == null) return Playback.UNAVAILABLE;
        Map<String, Object> video = Json.child(details, "video");
        if (!id.equals(Json.text(video, "_id")) || !"es".equals(Json.text(video, "language"))
            || !Boolean.FALSE.equals(video.get("private")) || !Boolean.TRUE.equals(video.get("hasAccess"))) {
            return Playback.UNAVAILABLE;
        }
        Map<String, Object> sources = Json.child(video, "sources");
        String hls;
        try {
            hls = rendition(Json.text(sources, "bunny"), id);
        } catch (IOException e) {
            if (Thread.currentThread().isInterrupted()) throw e;
            // Try only the other source the service already issued for this video.
            hls = rendition(Json.text(sources, "cloudflare"), id);
            if (hls == null) throw e;
        }
        if (hls == null) hls = rendition(Json.text(sources, "cloudflare"), id);
        return hls == null ? Playback.UNAVAILABLE : new Playback(hls);
    }

    synchronized String watchGuest() throws IOException {
        // Web sign-in starts from this same guest, not a new assignment.
        return guest != null || startGuest() ? guest : null;
    }

    private String rendition(String source, String id) throws IOException {
        String hls = manifest(source, id);
        if (hls == null) return null;
        URI manifest = URI.create(hls);
        return Hls.select(manifest, playlists.read(manifest));
    }

    private boolean startGuest() throws IOException {
        if (sessionFile != null) {
            String saved = Disk.read(sessionFile, 4096);
            if (saved != null && OPAQUE_TOKEN.matcher(saved).matches()) {
                guest = saved;
                return true;
            }
        }
        Map<String, Object> account = body(request("/api/newEphemeralAccount", null));
        if (account == null) return false;
        String token = Json.text(account, "token");
        if (token == null || !OPAQUE_TOKEN.matcher(token).matches()) return false;
        guest = token;
        // Fail if persistence fails rather than repeatedly registering new guests.
        // This in-memory instance still retains the original assignment.
        if (sessionFile != null) Disk.write(sessionFile, guest, true);
        return true;
    }

    private Http.Response request(String path, String token) throws IOException {
        Http.Request request = Http.Request.to(origin.resolve(path)).timeout(15000);
        if (token == null) request.header("Cache-Control", "no-cache");
        else request.header("Authorization", "Bearer " + token);
        return DreamingCatalog.request(http, request);
    }

    private static Map<String, Object> body(Http.Response response) throws IOException {
        if (response.status() == 401 || response.status() == 403 || response.status() == 404) return null;
        Http.requireSuccess(response.status(), "Dreaming Spanish playback");
        try {
            return Json.object(Json.parse(response.body()));
        } catch (IllegalArgumentException e) {
            return null;
        }
    }

    private static String manifest(String source, String id) {
        if (source == null || source.length() > 8192) return null;
        // Accept only first-party signed HLS bases in the formats the watch service returns.
        // Not a CDN search, public YouTube URL builder, or method of signing a URL.
        try {
            URI url = URI.create(source);
            if (!"https".equals(url.getScheme()) || url.getUserInfo() != null || url.getPort() != -1
                || url.getRawFragment() != null || url.getRawQuery() != null) return null;
            String path = url.getRawPath();
            String bunnyPrefix = "/api/bunny/";
            if (SITE.equals(url.getHost()) && path.startsWith(bunnyPrefix) && path.endsWith("/" + id)
                && path.length() > bunnyPrefix.length() + id.length() + 1) {
                String token = path.substring(bunnyPrefix.length(), path.length() - id.length() - 1);
                if (!".".equals(token) && !"..".equals(token) && OPAQUE_TOKEN.matcher(token).matches()) {
                    return source + "/playlist.m3u8";
                }
            }
            if (CLOUDFLARE.equals(url.getHost()) && path.startsWith("/")) {
                String token = path.substring(1);
                if (!".".equals(token) && !"..".equals(token) && OPAQUE_TOKEN.matcher(token).matches()) {
                    return source + "/manifest/video.m3u8";
                }
            }
        } catch (IllegalArgumentException ignored) { }
        return null;
    }
}
