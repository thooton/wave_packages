package com.dreamingspanish.xp3.catalog;

import com.xp3.common.Disk;
import com.xp3.common.Http;
import com.xp3.common.Json;

import java.io.File;
import java.io.IOException;
import java.net.URI;
import java.util.Map;
import java.util.regex.Pattern;

/**
 * Dreaming's sign-in and its lesson streams. Like Dreaming's own app, only a
 * verified account plays: the API hands lesson sources to guests too, but the
 * app must not use them. The guest here only asks for codes and creates accounts.
 */
final class AccountPlayback {
    private static final Pattern OPAQUE_TOKEN = Pattern.compile("[A-Za-z0-9._~-]{1,4096}");
    static final String SITE = "app.dreaming.com";
    static final String CLOUDFLARE = "customer-l8n40akujbwklfhd.cloudflarestream.com";
    private final Http http;
    private final URI origin;
    private final File guestFile;
    private final File accountFile;
    private final Hls.Reader playlists;
    private final boolean inspectRendition;
    private String guest;
    /** The verified session, or null. Never sent to media hosts. Volatile: the screens ask signedIn(). */
    private volatile String account;
    /** Whether a code is awaited, and the email it is for; null for a code that creates the account. */
    private boolean challenged;
    private String challengeEmail;

    AccountPlayback(Http http, URI origin, File privateDir, Hls.Reader playlists, boolean inspectRendition) {
        this.http = http;
        this.origin = origin;
        this.playlists = playlists;
        this.inspectRendition = inspectRendition;
        guestFile = privateDir == null ? null : new File(privateDir, "dreaming-guest-v1");
        accountFile = privateDir == null ? null : new File(privateDir, "dreaming-account-v1");
        guest = saved(guestFile);
        account = saved(accountFile);
    }

    boolean signedIn() {
        return account != null;
    }

    void signOut() {
        account = null;
        if (accountFile != null) accountFile.delete();
    }

    synchronized Playback resolve(String id) throws IOException {
        String session = account;
        if (session == null) return Playback.SIGN_IN;
        Http.Response current = request("/api/user?timezone=0", session);
        if (current.status() == 401) {
            signOut();
            return Playback.SIGN_IN;
        }
        Map<String, Object> reply = body(current);
        if (reply == null) return Playback.UNAVAILABLE;
        Map<String, Object> user = Json.child(reply, "user");
        if (!Json.flag(user, "verified")) {
            signOut();
            return Playback.SIGN_IN;
        }

        Http.Response lesson = request("/api/video?id=" + id, session);
        if (lesson.status() == 401) {
            signOut();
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
        if (Json.flag(user, "parentalControls") && adult(video)) {
            return new Playback(Playback.Status.UNAVAILABLE, null, diagnostic.append("; parental controls").toString());
        }
        Map<String, Object> sources = Json.child(video, "sources");
        URI hls = rendition(Json.text(sources, "bunny"), id, "Bunny", diagnostic);
        if (hls == null && !Thread.currentThread().isInterrupted()) {
            hls = rendition(Json.text(sources, "cloudflare"), id, "Cloudflare", diagnostic);
        }
        return hls == null ? new Playback(Playback.Status.UNAVAILABLE, null, diagnostic.toString())
            : new Playback(Playback.Status.STREAM, hls.toASCIIString(), diagnostic.toString());
    }

    private static boolean adult(Map<String, Object> video) {
        for (Object tag : Json.children(video, "tags")) {
            if ("18+".equals(tag) || "+18".equals(tag)) return true;
        }
        return false;
    }

    synchronized SignIn requestCode(String email) throws IOException {
        challenged = false;
        if (!address(email)) return SignIn.REJECTED;
        Http.Response response = asGuest("/api/signIn", Json.map("email", email));
        if (response.status() != 200) return refusal(response);
        Map<String, Object> result = body(response);
        if (result == null) return SignIn.UNAVAILABLE;
        if (!Json.flag(result, "loginWithCodeEnabled")) return SignIn.CODES_PAUSED;
        haveCode(email);
        return SignIn.CODE_SENT;
    }

    synchronized SignIn createAccount(String name, String email) throws IOException {
        challenged = false;
        if (name == null || name.trim().isEmpty()) return SignIn.NAME_REFUSED;
        if (!address(email)) return SignIn.REJECTED;
        Http.Response response = asGuest("/api/signUp",
            Json.map("name", name.trim(), "email", email, "language", "es"));
        if (response.status() != 200) return refusal(response);
        haveCode(null);
        return SignIn.CODE_SENT;
    }

    synchronized void haveCode(String email) {
        challenged = email == null || address(email);
        challengeEmail = email;
    }

    synchronized SignIn verifyCode(String code) throws IOException {
        if (!challenged || code == null || !code.matches("[0-9]{4}")) return SignIn.REJECTED;
        if (guest == null) {
            if (challengeEmail == null) return SignIn.CODE_EXPIRED; // It belonged to a guest that has gone.
            Http.Response none = newGuest();
            if (none != null) return refusal(none);
        }
        // A new account's code belongs to the guest that asked for it; any other names its account.
        Http.Response response = request("/api/verify", guest, Json.write(challengeEmail == null
            ? Json.map("code", code) : Json.map("code", code, "email", challengeEmail)));
        if (response.status() == 401) {
            dropGuest();
            challenged = false;
            return SignIn.CODE_EXPIRED;
        }
        if (response.status() != 200) return refusal(response);
        challenged = false;
        Map<String, Object> result = body(response);
        String session = result == null ? null : Json.text(result, "token");
        if (session == null || !OPAQUE_TOKEN.matcher(session).matches()) return SignIn.UNAVAILABLE;
        try {
            Map<String, Object> reply = body(request("/api/user?timezone=0", session));
            if (reply == null || !Json.flag(Json.child(reply, "user"), "verified")) return SignIn.UNAVAILABLE;
        } catch (IOException e) {
            // The code is spent, so don't lose the session to a dropped connection.
            // resolve() checks the account again before every lesson.
        }
        account = session;
        save(accountFile, session);
        return SignIn.SIGNED_IN;
    }

    private static boolean address(String email) {
        return email != null && email.length() <= 254 && email.matches("[^\\s@]+@[^\\s@]+");
    }

    /** Dreaming's reason for refusing a sign-in, from its status and error type only. */
    private static SignIn refusal(Http.Response response) {
        String type = null;
        String message = null;
        try {
            Map<String, Object> error = Json.object(Json.parse(response.body()));
            type = Json.text(error, "errorType");
            message = Json.text(error, "message");
        } catch (IllegalArgumentException ignored) {
            // Not one of Dreaming's own error replies.
        }
        if (type == null) type = "";
        switch (response.status()) {
            case 429:
                return "too_many_login_attempts".equals(type) || "too_many_signup_attempts".equals(type)
                    ? SignIn.EMAIL_LIMIT : SignIn.RATE_LIMITED;
            case 406:
                return SignIn.EMAIL_REFUSED;
            case 422:
                return "name_not_allowed".equals(type) ? SignIn.NAME_REFUSED : SignIn.REJECTED;
            case 400:
                return "captcha_required".equals(type) ? SignIn.CAPTCHA : SignIn.REJECTED;
            case 403:
                break;
            default:
                return SignIn.UNAVAILABLE;
        }
        switch (type) {
            case "no_user": return SignIn.NO_ACCOUNT;
            case "user_exists":
            case "email_already_in_use": return SignIn.HAS_ACCOUNT;
            case "wrong_code": return SignIn.REJECTED;
            case "max_retries_reached": return SignIn.CODES_PAUSED;
            case "token_expired": return SignIn.CODE_EXPIRED;
            default: return "Max retries reached.".equals(message) ? SignIn.CODES_PAUSED : SignIn.UNAVAILABLE;
        }
    }

    /** Asks as this install's guest, replacing one Dreaming has expired, once. */
    private Http.Response asGuest(String path, Map<String, Object> ask) throws IOException {
        String json = Json.write(ask);
        if (guest != null) {
            Http.Response response = request(path, guest, json);
            if (response.status() != 401) return response;
            dropGuest();
        }
        Http.Response none = newGuest();
        return none != null ? none : request(path, guest, json);
    }

    private void dropGuest() {
        guest = null;
        if (guestFile != null) guestFile.delete();
    }

    /** Null once there is a guest; otherwise Dreaming's refusal. */
    private Http.Response newGuest() throws IOException {
        Http.Response response = request("/api/newEphemeralAccount?language=es", null);
        if (response.status() != 200) return response;
        Map<String, Object> reply = body(response);
        String token = reply == null ? null : Json.text(reply, "token");
        if (token == null || !OPAQUE_TOKEN.matcher(token).matches()) {
            throw new IOException("Dreaming didn't start a sign-in.");
        }
        guest = token;
        save(guestFile, token);
        return null;
    }

    private static String saved(File file) {
        String token = file == null ? null : Disk.read(file, 4096);
        return token != null && OPAQUE_TOKEN.matcher(token).matches() ? token : null;
    }

    private static void save(File file, String token) {
        if (file == null) return;
        try {
            Disk.write(file, token, true);
        } catch (IOException e) {
            // It still works until the app's process ends.
            file.delete();
        }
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
