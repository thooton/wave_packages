package com.dreamingspanish.xp3.catalog;

import com.xp3.common.Disk;
import com.xp3.common.Http;
import com.xp3.common.Json;

import java.io.File;
import java.io.IOException;
import java.net.URI;
import java.util.Map;
import java.util.regex.Pattern;

/** Resolves native streams only after Dreaming grants a guest or verified account access. */
final class GuestPlayback {
    private static final Pattern OPAQUE_TOKEN = Pattern.compile("[A-Za-z0-9._~-]{1,4096}");
    static final String SITE = "app.dreaming.com";
    static final String CLOUDFLARE = "customer-l8n40akujbwklfhd.cloudflarestream.com";
    private final Http http;
    private final URI origin;
    private final File sessionFile;
    private final Hls.Reader playlists;
    private final boolean inspectRendition;
    private String guest;
    // A verified session is not persisted, linked to the web viewer, or sent to media hosts.
    private String accountToken;
    private String challengeEmail;

    GuestPlayback(Http http, URI origin, File privateDir, Hls.Reader playlists, boolean inspectRendition) {
        this.http = http;
        this.origin = origin;
        this.playlists = playlists;
        this.inspectRendition = inspectRendition;
        sessionFile = privateDir == null ? null : new File(privateDir, "dreaming-guest-v1");
    }

    synchronized Playback resolve(String id) throws IOException {
        String authorizedAs = accountToken;
        if (authorizedAs == null) {
            if (watchGuest() == null) return Playback.UNAVAILABLE;
            authorizedAs = guest;
        }
        Http.Response current = request(accountToken == null ? "/api/user?timezone=0" : "/api/user", authorizedAs);
        if (current.status() == 401 || current.status() == 403) {
            accountToken = null;
            return Playback.SIGN_IN;
        }
        Map<String, Object> account = body(current);
        if (account == null) return Playback.UNAVAILABLE;
        Map<String, Object> user = Json.child(account, "user");
        if (accountToken != null) {
            if (!Json.flag(user, "verified")) {
                accountToken = null;
                return Playback.SIGN_IN;
            }
        } else {
            // The guest's explicit grant is unchanged. Don't rotate its assignment.
            String flow = Json.text(Json.child(user, "abTests"), "conversionFlow");
            if ("A".equals(flow)) return Playback.SIGN_IN;
            if (!"B".equals(flow)) return Playback.UNAVAILABLE;
        }

        Http.Response lesson = request("/api/video?id=" + id, authorizedAs);
        if (accountToken != null && lesson.status() == 401) {
            accountToken = null;
            return Playback.SIGN_IN;
        }
        StringBuilder diagnostic = new StringBuilder("Lesson API: HTTP ").append(lesson.status());
        if (lesson.status() != 200) return new Playback(Playback.Status.UNAVAILABLE, null, diagnostic.toString());
        Map<String, Object> details = body(lesson);
        if (details == null) return new Playback(Playback.Status.UNAVAILABLE, null, diagnostic.toString());
        Map<String, Object> video = Json.child(details, "video");
        if (!id.equals(Json.text(video, "_id")) || !"es".equals(Json.text(video, "language"))
            || !Boolean.FALSE.equals(video.get("private")) || !Boolean.TRUE.equals(video.get("hasAccess"))) {
            return new Playback(Playback.Status.UNAVAILABLE, null, diagnostic.append("; not authorized").toString());
        }
        Map<String, Object> sources = Json.child(video, "sources");
        URI hls = rendition(Json.text(sources, "bunny"), id, "Bunny", diagnostic);
        if (hls == null && !Thread.currentThread().isInterrupted()) {
            hls = rendition(Json.text(sources, "cloudflare"), id, "Cloudflare", diagnostic);
        }
        return hls == null ? new Playback(Playback.Status.UNAVAILABLE, null, diagnostic.toString())
            : new Playback(Playback.Status.STREAM, hls.toASCIIString(), diagnostic.toString());
    }

    synchronized SignIn requestCode(String email) throws IOException {
        challengeEmail = null;
        if (email == null || email.length() > 254 || !email.matches("[^\\s@]+@[^\\s@]+")) {
            return SignIn.REJECTED;
        }
        if (watchGuest() == null) return SignIn.UNAVAILABLE;
        Http.Response response = request("/api/signIn", guest, Json.write(Json.map("email", email)));
        if (response.status() != 200) return signInFailure(response.status());
        Map<String, Object> result = body(response);
        if (result == null || !Json.flag(result, "loginWithCodeEnabled")) return SignIn.UNAVAILABLE;
        challengeEmail = email;
        return SignIn.CODE_SENT;
    }

    synchronized SignIn verifyCode(String code) throws IOException {
        if (challengeEmail == null || guest == null || code == null || !code.matches("[0-9]{4}")) {
            return SignIn.REJECTED;
        }
        Http.Response response = request("/api/verify", guest, Json.write(Json.map("email", challengeEmail, "code", code)));
        if (response.status() != 200) return signInFailure(response.status());
        challengeEmail = null;
        Map<String, Object> result = body(response);
        String candidate = result == null ? null : Json.text(result, "token");
        if (candidate == null || candidate.equals(guest) || !OPAQUE_TOKEN.matcher(candidate).matches()) {
            return SignIn.UNAVAILABLE;
        }
        Map<String, Object> confirmation = body(request("/api/user", candidate));
        if (confirmation == null || !Json.flag(Json.child(confirmation, "user"), "verified")) {
            return SignIn.REJECTED;
        }
        accountToken = candidate;
        return SignIn.SIGNED_IN;
    }

    private static SignIn signInFailure(int status) {
        if (status == 429) return SignIn.RATE_LIMITED;
        if (status == 400 || status == 401 || status == 403 || status == 404 || status == 422) {
            return SignIn.REJECTED;
        }
        return SignIn.UNAVAILABLE;
    }

    synchronized String watchGuest() throws IOException {
        // Web sign-in starts from this same guest, not a new assignment.
        return guest != null || startGuest() ? guest : null;
    }

    private URI rendition(String source, String id, String name, StringBuilder diagnostic) throws IOException {
        String hls = manifest(source, id);
        diagnostic.append("\n").append(name).append(": ");
        if (hls == null) {
            diagnostic.append("no accepted source");
            return null;
        }
        try {
            Hls.Manifest manifest = playlists.read(URI.create(hls));
            Hls.Selection selected = Hls.inspect(manifest);
            diagnostic.append(selected.diagnostic);
            if (inspectRendition && selected.uri != null && !selected.uri.equals(manifest.uri)) {
                Hls.Manifest child = playlists.read(selected.uri);
                Hls.Selection inspected = Hls.inspect(child);
                diagnostic.append("\nSelected playlist: ").append(inspected.diagnostic);
                // A resolved media playlist must select itself. Don't recurse into nested masters.
                return child.uri.equals(inspected.uri) ? child.uri : null;
            }
            return selected.uri;
        } catch (IOException e) {
            if (Thread.currentThread().isInterrupted()) throw new IOException("Request cancelled.");
            diagnostic.append("request failed");
            return null;
        }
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
        return request(path, token, null);
    }

    private Http.Response request(String path, String token, String json) throws IOException {
        Http.Request request = Http.Request.to(origin.resolve(path)).timeout(15000);
        if (token == null) request.header("Cache-Control", "no-cache");
        else request.header("Authorization", "Bearer " + token);
        if (json != null) request.header("Content-Type", "application/json").post(json);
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
