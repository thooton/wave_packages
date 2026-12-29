package com.dreamingspanish.xp3.catalog;

import com.xp3.common.Check;
import com.xp3.common.Disk;
import com.xp3.common.Json;
import com.xp3.common.TestServer;
import com.xp3.common.TestServer.Reply;

import java.io.File;
import java.io.IOException;
import java.net.URI;
import java.nio.file.Files;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.atomic.AtomicReference;

public final class CatalogTest {
    private static final String ID = id(0);
    private static final String GUEST = "synthetic-test-token";
    private static final String BUNNY = "https://app.dreaming.com/api/bunny/test-url-token/" + ID;
    private static final String CF = "https://customer-l8n40akujbwklfhd.cloudflarestream.com/test-token";
    private static final String MEDIA = "#EXTM3U\n#EXT-X-TARGETDURATION:6\n#EXTINF:6,\nsegment.ts\n";
    private static final String MASTER = "#EXTM3U\r\n"
        + "#EXT-X-MEDIA:TYPE=SUBTITLES,GROUP-ID=\"subs\",URI=\"subs.m3u8\"\r\n"
        + "#EXT-X-STREAM-INF:AVERAGE-BANDWIDTH=100,RESOLUTION=720x360,CODECS=\"avc1.64001e,mp4a.40.2\",BANDWIDTH=3000\r\n"
        + "360p.m3u8\r\n"
        + "#EXT-X-STREAM-INF:BANDWIDTH=2000,RESOLUTION=480x240\r\n"
        + "240p.m3u8\r\n"
        + "#EXT-X-STREAM-INF:BANDWIDTH=1000,RESOLUTION=240x120\r\n"
        + "120p.m3u8\r\n"
        + "#EXT-X-STREAM-INF:BANDWIDTH=2500,RESOLUTION=960x480\r\n"
        + "480p.m3u8\r\n";

    public static void run() throws Exception {
        Check t = new Check();
        t.run("free catalog", () -> catalog(t));
        t.run("fixture lesson neighbors", () -> fixtureNeighbors(t));
        t.run("private storage and refresh", () -> cache(t));
        t.run("account playback", () -> playback(t));
        t.run("sign-in", () -> signingIn(t));
        t.run("pin HLS renditions", () -> hls(t));
        if (!t.report()) throw new AssertionError("Dreaming Spanish catalog tests failed");
    }

    private static void catalog(Check t) throws Exception {
        List<Object> rows = new ArrayList<>();
        for (int i = 54; i >= 0; i--) rows.add(row(i, false, 200 + i * 32));
        rows.add(row(55, false, -80)); // lower clamp
        rows.add(row(56, false, 3000)); // upper clamp
        rows.add(row(57, true, 20));
        rows.add(row(58, null, 200));
        rows.add(row(59, "false", 200));
        rows.add(row(60, false, null));
        rows.add(row(61, false, "200"));
        rows.add(row(62, false, 200));
        rows.add(row(62, true, 200)); // ambiguous access
        rows.add(row(63, false, 199.5)); // fractional score, round after scaling
        rows.add(row(65, false, 212)); // same score, higher id
        rows.add(row(64, false, 212));
        try (TestServer server = new TestServer(r -> Reply.json(feed(rows)))) {
            Catalog c = new DreamingCatalog(server.uri("/"), null);
            Page first = c.page(null);
            t.same("request path", "/videos/prod/es.json", server.seen.get(0).path);
            t.same("no session for metadata", "", server.seen.get(0).header("authorization"));
            t.same("first previous", null, first.prev);
            t.same("page size", 24, first.videos.size());
            t.same("lower clamp", 0, first.videos.get(0).difficulty);
            t.same("round only after scaling", 0, first.videos.get(1).difficulty);
            t.same("round 0.5 upward", 1, first.videos.get(3).difficulty);
            t.same("guide and level", "Guide/Superbeginner", first.videos.get(0).guides.get(0)
                + "/" + first.videos.get(0).level);
            Set<String> ids = new HashSet<>();
            int previous = -1;
            for (Page p = first; ; p = c.page(p.next)) {
                for (Video v : p.videos) {
                    t.ok("difficulty increases", v.difficulty >= previous);
                    previous = v.difficulty;
                    t.ok("no overlap", ids.add(v.id));
                }
                if (p.next == null) break;
            }
            t.same("free, scored and unique only", 60, ids.size());
            t.same("upper clamp", 100, previous);
            t.same("one request across all pages", 1, server.seen.size());
            Page seek = c.from(10);
            t.same("seek lands on first matching score", id(8), seek.videos.get(0).id);
            Page before = c.page(seek.prev);
            t.same("short page before jump", 12, before.videos.size());
            t.same("short page preserves same jump page", seek.videos.get(0).id,
                c.page(before.next).videos.get(0).id);
            t.same("same page after forward and backward", seek.videos.get(0).id,
                c.page(c.page(seek.next).prev).videos.get(0).id);
            Video last = seek.videos.get(0);
            t.same("next within a page", seek.videos.get(1).id, c.next(last).id);
            t.same("next across a page", c.page(first.next).videos.get(0).id, c.next(first.videos.get(first.videos.size() - 1)).id);
            t.same("previous across a page", first.videos.get(first.videos.size() - 1),
                c.previous(c.page(first.next).videos.get(0)));
            t.same("previous breaks score ties by id", id(64), c.previous(first.videos.get(4)).id);
            t.same("no wrap before the first lesson", null, c.previous(first.videos.get(0)));
            int walked = 1;
            last = first.videos.get(0);
            for (Video v; (v = c.next(last)) != null; last = v) {
                t.same("previous returns the same lesson object", last, c.previous(v));
                walked++;
            }
            t.same("next goes through the whole feed and stops", 60, walked);
            t.same("navigation uses the snapshot without more requests", 1, server.seen.size());
            t.fails("invalid score", () -> c.from(101));
            t.fails("invalid cursor", () -> c.page("0:-1:48"));
            Catalog invalid = new DreamingCatalog(server.uri("/"), null);
            t.same("foreign video object cannot nominate an ID", Playback.Status.UNAVAILABLE,
                invalid.play(first.videos.get(0)).status);
        }
    }

    private static void fixtureNeighbors(Check t) throws Exception {
        Fixture fixture = new Fixture(null, false);
        fixture.delayMillis = 0;
        Page first = fixture.page(null);
        Video firstLesson = first.videos.get(0);
        Video pageEnd = first.videos.get(first.videos.size() - 1);
        Video pageStart = fixture.page(first.next).videos.get(0);
        Page last = fixture.from(99);
        t.same("fixture previous at the start", null, fixture.previous(firstLesson));
        t.same("fixture previous across pages", pageEnd, fixture.previous(pageStart));
        t.same("fixture next across pages", pageStart, fixture.next(pageEnd));
        t.same("fixture next at the end", null, fixture.next(last.videos.get(last.videos.size() - 1)));
    }

    private static void cache(Check t) throws Exception {
        File dir = Files.createTempDirectory("ds-metadata").toFile();
        File cache = new File(dir, "free-spanish-v1.json");
        AtomicBoolean down = new AtomicBoolean(false);
        List<Object> rows = new ArrayList<>();
        for (int i = 0; i < 25; i++) rows.add(row(i, false, 470 + i));
        rows.add(row(90, true, 199));
        try (TestServer server = new TestServer(r -> down.get() ? Reply.of(503, "text/plain", "Down")
            : Reply.json(feed(rows)))) {
            Catalog c = new DreamingCatalog(server.uri("/"), dir);
            Page first = c.page(null);
            t.same("cache written", true, cache.isFile());
            t.ok("cache excludes premium metadata", !new String(Files.readAllBytes(cache.toPath()), "UTF-8")
                .contains(id(90)));
            Catalog copy = new DreamingCatalog(server.uri("/"), dir);
            t.same("fresh cache loads", ID, copy.page(null).videos.get(0).id);
            t.same("fresh cache avoids network", 1, server.seen.size());
            c.refresh();
            t.fails("refresh invalidates cursors", () -> c.page(first.next));
            down.set(true);
            cache.setLastModified(System.currentTimeMillis() - TimeUnit.DAYS.toMillis(2));
            Catalog restart = new DreamingCatalog(server.uri("/"), dir);
            t.same("stale cache usable after failed attempt", 24, restart.page(null).videos.size());
            t.same("stale cache checked network", 3, server.seen.size());
            t.same("old cursor still works if refresh fails", id(24), c.page(c.page(null).next).videos.get(0).id);
            t.fails("network failure is reported on explicit refresh", "HTTP 503", c::refresh);
        } finally {
            Files.deleteIfExists(cache.toPath());
            Files.delete(dir.toPath());
        }
    }

    private static final String ACCOUNT = "fixture-verified-session";

    private static void playback(Check t) throws Exception {
        File dir = Files.createTempDirectory("ds-account").toFile();
        File accountFile = new File(dir, "dreaming-account-v1");
        AtomicBoolean verified = new AtomicBoolean(true);
        AtomicBoolean parental = new AtomicBoolean(false);
        AtomicBoolean premium = new AtomicBoolean(false);
        AtomicBoolean hasAccess = new AtomicBoolean(true);
        AtomicReference<List<Object>> tags = new AtomicReference<>(Json.list("news"));
        AtomicReference<String> bunny = new AtomicReference<>(BUNNY);
        AtomicReference<String> cf = new AtomicReference<>(CF);
        AtomicInteger accountStatus = new AtomicInteger(200);
        AtomicInteger videoStatus = new AtomicInteger(200);
        AtomicBoolean bunnyOffline = new AtomicBoolean(false);
        AtomicBoolean invalidPlaylist = new AtomicBoolean(false);
        List<URI> playlists = new ArrayList<>();
        Hls.Reader reader = uri -> {
            playlists.add(uri);
            if (invalidPlaylist.get()) return manifest(uri, "not a playlist");
            if ("app.dreaming.com".equals(uri.getHost())) {
                if (bunnyOffline.get()) throw new IOException("fixture network failure");
                return manifest(uri, MASTER);
            }
            return manifest(uri, MEDIA);
        };
        try (TestServer server = new TestServer(r -> {
            if (r.path.equals("/videos/prod/es.json")) return Reply.json(feed(Json.list(row(0, false, 398))));
            if (!("Bearer " + ACCOUNT).equals(r.header("authorization"))) return Reply.of(401, "text/plain", "");
            if (r.path.equals("/api/user?timezone=0")) {
                if (accountStatus.get() != 200) return Reply.of(accountStatus.get(), "text/plain", "");
                return Reply.json(Json.write(Json.map("user", Json.map("verified", verified.get(),
                    "parentalControls", parental.get()))));
            }
            if (r.path.equals("/api/video?id=" + ID)) {
                if (videoStatus.get() != 200) return Reply.of(videoStatus.get(), "text/plain", "");
                return Reply.json(Json.write(Json.map("video", Json.map("_id", ID, "language", "es",
                    "private", premium.get(), "hasAccess", hasAccess.get(), "tags", tags.get(),
                    "sources", Json.map("bunny", bunny.get(), "cloudflare", cf.get(), "youtube", "example-id")))));
            }
            return Reply.of(404, "text/plain", "");
        })) {
            // 1.0.4 kept a guest here, and played for some guests.
            Disk.write(new File(dir, "dreaming-guest-v1"), GUEST, true);
            Catalog guest = new DreamingCatalog(server.uri("/"), dir, reader);
            Video v = guest.page(null).videos.get(0);
            t.same("live score example raw 398", 8, v.difficulty);
            Playback blocked = guest.play(v);
            t.same("a guest needs to sign in", Playback.Status.SIGN_IN, blocked.status);
            t.same("no media URL on sign-in result", null, blocked.url);
            t.same("nothing but the catalog requested for a guest", 1, server.seen.size());
            t.same("no playlist fetch for a guest", 0, playlists.size());
            t.ok("a guest isn't signed in", !guest.signedIn());

            Disk.write(accountFile, ACCOUNT, true);
            Catalog c = new DreamingCatalog(server.uri("/"), dir, reader);
            t.ok("sign-in kept across restarts", c.signedIn());
            Video video = c.page(null).videos.get(0);
            Playback p = c.play(video);
            t.same("official Bunny master read", URI.create(BUNNY + "/playlist.m3u8"), playlists.get(0));
            t.same("official Bunny media playlist pinned", BUNNY + "/240p.m3u8", p.url);
            t.same("stream is explicitly available", Playback.Status.STREAM, p.status);
            videoStatus.set(403);
            t.same("lesson-level refusal is unavailable", Playback.Status.UNAVAILABLE, c.play(video).status);
            videoStatus.set(200);
            premium.set(true);
            t.same("recently moved to premium", Playback.Status.UNAVAILABLE, c.play(video).status);
            premium.set(false);
            hasAccess.set(false);
            t.same("details refuse playback", Playback.Status.UNAVAILABLE, c.play(video).status);
            hasAccess.set(true);
            parental.set(true);
            t.same("parental controls allow ordinary lessons", Playback.Status.STREAM, c.play(video).status);
            tags.set(Json.list("crime", "18+"));
            t.same("parental controls block 18+ lessons", Playback.Status.UNAVAILABLE, c.play(video).status);
            parental.set(false);
            t.same("18+ lessons without them", Playback.Status.STREAM, c.play(video).status);
            bunnyOffline.set(true);
            t.same("approved alternate source after Bunny connection failure", CF + "/manifest/video.m3u8",
                c.play(video).url);
            bunnyOffline.set(false);
            invalidPlaylist.set(true);
            t.same("neither approved provider returned a usable playlist", Playback.Status.UNAVAILABLE,
                c.play(video).status);
            invalidPlaylist.set(false);
            Catalog trial = new DreamingCatalog(server.uri("/"), dir, uri -> {
                if (uri.toString().endsWith("/240p.m3u8")) {
                    return manifest(uri, MEDIA + "#EXT-X-MAP:URI=\"private-init-path.mp4\"\n");
                }
                return reader.read(uri);
            }, true);
            Playback inspected = trial.play(trial.page(null).videos.get(0));
            t.same("trial rejects fMP4 in the selected rendition, tries an issued fallback", CF + "/manifest/video.m3u8",
                inspected.url);
            t.ok("trial reports selected media playlist format without its path",
                inspected.diagnostic.contains("Selected playlist: HTTP 200") && inspected.diagnostic.contains("EXT-X-MAP: yes")
                    && !inspected.diagnostic.contains("private-init-path") && !inspected.diagnostic.contains("test-url-token"));
            bunny.set("https://lookalike.example/api/bunny/test-token/" + ID);
            t.same("Cloudflare HLS from official source", CF + "/manifest/video.m3u8", c.play(video).url);
            cf.set("http://customer-l8n40akujbwklfhd.cloudflarestream.com/token");
            t.same("unsafe media URLs and YouTube-only fallback", Playback.Status.UNAVAILABLE, c.play(video).status);
            bunny.set("https://app.dreaming.com/api/bunny/" + ID);
            t.same("source without opaque token", Playback.Status.UNAVAILABLE, c.play(video).status);

            accountStatus.set(403);
            t.same("a refused check isn't a sign-out", Playback.Status.UNAVAILABLE, c.play(video).status);
            accountStatus.set(503);
            t.fails("Dreaming down isn't a sign-out", () -> c.play(video));
            t.ok("still signed in", c.signedIn() && accountFile.isFile());
            accountStatus.set(401);
            t.same("ended session needs sign-in", Playback.Status.SIGN_IN, c.play(video).status);
            t.ok("ended session forgotten", !c.signedIn() && !accountFile.exists());

            accountStatus.set(200);
            Disk.write(accountFile, ACCOUNT, true);
            Catalog again = new DreamingCatalog(server.uri("/"), dir, reader);
            verified.set(false);
            t.same("unverified account needs sign-in", Playback.Status.SIGN_IN,
                again.play(again.page(null).videos.get(0)).status);
            t.ok("unverified session forgotten", !again.signedIn() && !accountFile.exists());
            Disk.write(accountFile, ACCOUNT, true);
            Catalog out = new DreamingCatalog(server.uri("/"), dir, reader);
            out.signOut();
            t.ok("sign out deletes the session", !out.signedIn() && !accountFile.exists());
        } finally {
            Files.deleteIfExists(new File(dir, "free-spanish-v1.json").toPath());
            Files.deleteIfExists(new File(dir, "dreaming-guest-v1").toPath());
            Files.deleteIfExists(accountFile.toPath());
            Files.delete(dir.toPath());
        }
    }

    private static void signingIn(Check t) throws Exception {
        String email = "learner@example.invalid";
        String stale = "expired-guest-token";
        File dir = Files.createTempDirectory("ds-sign-in").toFile();
        File guestFile = new File(dir, "dreaming-guest-v1");
        File accountFile = new File(dir, "dreaming-account-v1");
        Disk.write(guestFile, stale, true);
        AtomicReference<Reply> guest = new AtomicReference<>(Reply.json(Json.write(Json.map("token", GUEST))));
        AtomicReference<Reply> ask = new AtomicReference<>();
        AtomicReference<Reply> verify = new AtomicReference<>();
        AtomicBoolean verified = new AtomicBoolean(true);
        AtomicInteger userStatus = new AtomicInteger(200);
        AtomicInteger guests = new AtomicInteger();
        AtomicReference<String> sent = new AtomicReference<>("");
        Reply session = Reply.json(Json.write(Json.map("token", ACCOUNT)));
        Reply codeSent = Reply.json("{\"loginWithCodeEnabled\":true}");
        try (TestServer server = new TestServer(r -> {
            String bearer = r.header("authorization");
            if (r.path.equals("/videos/prod/es.json")) return Reply.json(feed(Json.list(row(0, false, 398))));
            if (r.path.equals("/api/newEphemeralAccount?language=es") && bearer.isEmpty()) {
                guests.incrementAndGet();
                return guest.get();
            }
            if (r.path.equals("/api/user?timezone=0") && ("Bearer " + ACCOUNT).equals(bearer)) {
                if (userStatus.get() != 200) return Reply.of(userStatus.get(), "text/plain", "");
                return Reply.json(Json.write(Json.map("user", Json.map("verified", verified.get()))));
            }
            if (!("Bearer " + GUEST).equals(bearer)) return error(401, "unauthorized");
            sent.set(r.method + " " + r.path + " " + r.header("content-type") + " " + r.body);
            if (r.path.equals("/api/signIn") || r.path.equals("/api/signUp")) return ask.get();
            if (r.path.equals("/api/verify")) return verify.get();
            return Reply.of(404, "text/plain", "");
        })) {
            Catalog c = new DreamingCatalog(server.uri("/"), dir, uri -> manifest(uri, MEDIA));
            t.same("no code without asking for one", SignIn.REJECTED, c.verifyCode("0214"));
            t.same("invalid email rejected locally", SignIn.REJECTED, c.requestCode("not-an-address"));
            t.same("a new account needs a name", SignIn.NAME_REFUSED, c.createAccount(" ", email));
            t.same("a new account needs an email", SignIn.REJECTED, c.createAccount("Ana", "ana"));
            t.same("nothing requested yet", 0, server.seen.size());

            ask.set(codeSent);
            t.same("expired guest is replaced to ask for a code", SignIn.CODE_SENT, c.requestCode(email));
            t.same("one new guest", 1, guests.get());
            t.same("new guest kept", GUEST, Disk.read(guestFile, 4096));
            t.same("asks for a code", "POST /api/signIn application/json {\"email\":\"" + email + "\"}", sent.get());
            t.same("invalid format rejected locally", SignIn.REJECTED, c.verifyCode("12345"));
            verify.set(error(403, "wrong_code"));
            t.same("wrong code", SignIn.REJECTED, c.verifyCode("1111"));
            verify.set(session);
            verified.set(false);
            t.same("a token without a verified account is not enough", SignIn.UNAVAILABLE, c.verifyCode("0214"));
            t.ok("not signed in", !c.signedIn() && !accountFile.exists());
            t.same("a code is only used once", SignIn.REJECTED, c.verifyCode("0214"));

            verified.set(true);
            t.same("ask again", SignIn.CODE_SENT, c.requestCode(email));
            t.same("code signs in", SignIn.SIGNED_IN, c.verifyCode("0214"));
            t.same("sends the code and email", "POST /api/verify application/json "
                + Json.write(Json.map("code", "0214", "email", email)), sent.get());
            t.ok("signed in and kept", c.signedIn() && ACCOUNT.equals(Disk.read(accountFile, 4096)));
            c.signOut();

            ask.set(Reply.json("{}"));
            t.same("account created", SignIn.CODE_SENT, c.createAccount(" Ana ", email));
            t.same("asks for the account", "POST /api/signUp application/json "
                + Json.write(Json.map("name", "Ana", "email", email, "language", "es")), sent.get());
            t.same("new account's code signs in", SignIn.SIGNED_IN, c.verifyCode("0007"));
            t.same("sends only the code", "POST /api/verify application/json {\"code\":\"0007\"}", sent.get());
            c.signOut();
            Catalog restart = new DreamingCatalog(server.uri("/"), dir, uri -> manifest(uri, MEDIA));
            restart.haveCode(null);
            t.same("new account's code works after a restart", SignIn.SIGNED_IN, restart.verifyCode("0007"));
            t.same("same guest throughout", 1, guests.get());
            c.haveCode(email);
            t.same("earlier code for an account", SignIn.SIGNED_IN, c.verifyCode("0214"));
            c.signOut();
            c.haveCode("not-an-address");
            t.same("earlier code needs an email", SignIn.REJECTED, c.verifyCode("0214"));

            Object[][] refusals = {
                {error(403, "no_user"), SignIn.NO_ACCOUNT},
                {error(403, "user_exists"), SignIn.HAS_ACCOUNT},
                {error(403, "email_already_in_use"), SignIn.HAS_ACCOUNT},
                {error(406, "email_not_found"), SignIn.EMAIL_REFUSED},
                {error(406, "inactive_recipient"), SignIn.EMAIL_REFUSED},
                {error(422, "name_not_allowed"), SignIn.NAME_REFUSED},
                {error(429, "too_many_login_attempts"), SignIn.EMAIL_LIMIT},
                {error(429, "too_many_signup_attempts"), SignIn.EMAIL_LIMIT},
                {Reply.of(429, "text/html", "<html>"), SignIn.RATE_LIMITED},
                {error(400, "captcha_required"), SignIn.CAPTCHA},
                {error(400, "bad"), SignIn.REJECTED},
                {Reply.of(403, "text/html", "<html>"), SignIn.UNAVAILABLE},
                {Reply.of(503, "text/plain", ""), SignIn.UNAVAILABLE},
            };
            for (Object[] refusal : refusals) {
                ask.set((Reply) refusal[0]);
                t.same("code refused: " + refusal[1], refusal[1], c.requestCode(email));
                t.same("account refused: " + refusal[1], refusal[1], c.createAccount("Ana", email));
                t.same("no code to enter after " + refusal[1], SignIn.REJECTED, c.verifyCode("0214"));
            }
            for (String off : Arrays.asList("{\"loginWithCodeEnabled\":false}", "{}")) {
                ask.set(Reply.json(off));
                t.same("codes paused: " + off, SignIn.CODES_PAUSED, c.requestCode(email));
            }

            c.haveCode(email);
            verify.set(error(403, "max_retries_reached"));
            t.same("too many wrong codes", SignIn.CODES_PAUSED, c.verifyCode("0214"));
            verify.set(error(403, "token_expired"));
            t.same("expired code", SignIn.CODE_EXPIRED, c.verifyCode("0214"));
            verify.set(Reply.of(429, "application/json", "{}"));
            t.same("verify rate limit", SignIn.RATE_LIMITED, c.verifyCode("0214"));
            verify.set(Reply.json("{}"));
            t.same("no session in the reply", SignIn.UNAVAILABLE, c.verifyCode("0214"));

            c.haveCode(email);
            verify.set(session);
            userStatus.set(503);
            t.same("a spent code survives a failed confirmation", SignIn.SIGNED_IN, c.verifyCode("0214"));
            Video video = c.page(null).videos.get(0);
            t.fails("account is checked before playback", () -> c.play(video));
            userStatus.set(401);
            t.same("refused session signs out", Playback.Status.SIGN_IN, c.play(video).status);

            c.haveCode(null);
            verify.set(error(401, "unauthorized"));
            t.same("code for a guest that has gone", SignIn.CODE_EXPIRED, c.verifyCode("0214"));
            t.ok("that guest is forgotten", !guestFile.exists());
            guest.set(Reply.of(429, "text/plain", "Too many"));
            t.same("no more guests from this network", SignIn.RATE_LIMITED, c.requestCode(email));
        } finally {
            Files.deleteIfExists(new File(dir, "free-spanish-v1.json").toPath());
            Files.deleteIfExists(guestFile.toPath());
            Files.deleteIfExists(accountFile.toPath());
            Files.delete(dir.toPath());
        }
    }

    private static Reply error(int status, String type) {
        return Reply.of(status, "application/json", Json.write(Json.map("message", "No.", "errorType", type)));
    }

    private static Hls.Manifest manifest(URI uri, String body) {
        return new Hls.Manifest(uri, 200, body, null, false);
    }

    private static void hls(Check t) throws Exception {
        URI master = URI.create(BUNNY + "/playlist.m3u8");
        t.same("lowest bandwidth among variants at least 240p", BUNNY + "/240p.m3u8", Hls.select(master, MASTER));
        t.same("fallback to lowest bandwidth if none meets minimum", BUNNY + "/120p.m3u8",
            Hls.select(master, MASTER.replaceAll("RESOLUTION=[0-9]+x[0-9]+", "RESOLUTION=320x180")));
        t.same("already media playlist", master.toString(), Hls.select(master, MEDIA));
        t.same("HTML or empty body rejected", null, Hls.select(master, "\n\n"));
        t.same("empty playlist rejected", null, Hls.select(master, "#EXTM3U\n"));
        String variants = "#EXTM3U\n#EXT-X-STREAM-INF:BANDWIDTH=1230,RESOLUTION=480x240\n";
        String cdn = "https://example.b-cdn.net/token_path=%2F&expires=123/item/video.m3u8?token=example";
        t.same("keep the emitted signed path and query exactly", cdn, Hls.select(master, variants + cdn));
        t.same("reject non-HTTPS", null, Hls.select(master, variants + cdn.replace("https:", "http:")));
        t.same("reject off-service host", null,
            Hls.select(master, variants + cdn.replace("b-cdn.net", "b-cdn.net.example")));
        t.same("reject empty master", null, Hls.select(master, variants));
        t.same("ignore iframe-only rendition", null,
            Hls.select(master, "#EXTM3U\n#EXT-X-I-FRAME-STREAM-INF:BANDWIDTH=40,URI=\"iframe.m3u8\""));
        String header = "#EXTM3U\n";
        String avc = "#EXT-X-STREAM-INF:BANDWIDTH=400,RESOLUTION=480x240,CODECS=\"avc1.42E01E,mp4a.40.2\"\nmain.m3u8\n";
        String hevc = "#EXT-X-STREAM-INF:BANDWIDTH=100,RESOLUTION=480x240,CODECS=\"hvc1.1.6.L63.B0\"\nfaster.m3u8\n";
        String separate = "#EXT-X-STREAM-INF:BANDWIDTH=50,RESOLUTION=480x240,CODECS=\"avc3.42E01E,mp4a.40.2\",AUDIO=\"g\"\nvideo-only.m3u8\n";
        String group = "#EXT-X-MEDIA:TYPE=AUDIO,GROUP-ID=\"g\",URI=\"audio.m3u8\"\n";
        t.same("AVC preferred over unsupported video codec", BUNNY + "/main.m3u8", Hls.select(master, header + hevc + avc));
        t.same("no supported video codec", null, Hls.select(master, header + hevc));
        t.same("pinning preserves audio even for late audio declaration", BUNNY + "/main.m3u8",
            Hls.select(master, header + separate + avc + group));
        t.same("refuse to pin separate audio alone", null, Hls.select(master, header + group + separate));
        t.same("known muxed audio with no URI is allowed", BUNNY + "/video-only.m3u8",
            Hls.select(master, header + group.replace(",URI=\"audio.m3u8\"", "") + separate + avc));
        String map = MEDIA + "#EXT-X-MAP:URI=\"secret-init.mp4\"\n";
        t.same("reject direct fMP4", null, Hls.select(master, map));
        String mediaDiag = Hls.inspect(manifest(master, map)).diagnostic;
        t.ok("summary detects EXT-X-MAP", mediaDiag.contains("EXT-X-MAP: yes"));
        t.ok("diagnostic does not quote the init URL", !mediaDiag.contains("secret-init"));
        String masterDiag = Hls.inspect(manifest(master, header + group + avc + hevc.replace("hvc1", "token-in-codecs"))).diagnostic;
        t.ok("master diagnostic includes approved codec name", masterDiag.contains("avc1"));
        t.ok("master diagnostic includes bounded sizes and flags", masterDiag.contains("480x240")
            && masterDiag.contains("Separate audio: yes") && masterDiag.contains("variants 2"));
        t.ok("no raw values from unrecognized codec or audio URI", !masterDiag.contains("token-in-codecs")
            && !masterDiag.contains("audio.m3u8") && !masterDiag.contains(".42E01E"));

        List<URI> hops = new ArrayList<>();
        URI finalMaster = URI.create("https://media.b-cdn.net/signed/playlist.m3u8?masked-token");
        Hls.Manifest fetched = Hls.fetch(master, uri -> {
            hops.add(uri);
            if (uri.equals(master)) return new Hls.Manifest(uri, 302, null, finalMaster.toString(), false);
            return manifest(uri, header + avc);
        });
        t.same("follow allowed redirect exactly once", Arrays.asList(master, finalMaster), hops);
        t.same("relative variant uses final origin and path", URI.create("https://media.b-cdn.net/signed/main.m3u8"),
            Hls.inspect(fetched).uri);
        t.ok("status and redirect only, never location", Hls.inspect(fetched).diagnostic.contains("HTTP 200; redirect yes")
            && !Hls.inspect(fetched).diagnostic.contains("masked-token"));
        for (String loc : Arrays.asList("http://media.b-cdn.net/playlist.m3u8", "https://b-cdn.net.example/preflight",
            "https://user@media.b-cdn.net/preflight", "https://media.b-cdn.net:8443/preflight")) {
            hops.clear();
            Hls.Manifest refused = Hls.fetch(master, uri -> {
                hops.add(uri);
                return new Hls.Manifest(uri, 302, null, loc, false);
            });
            t.same("refuse destination without requesting it", Arrays.asList(master), hops);
            t.same("refused redirect not playable", null, Hls.inspect(refused).uri);
        }
        hops.clear();
        Hls.fetch(master, uri -> {
            hops.add(uri);
            if (uri.equals(master)) return new Hls.Manifest(uri, 302, null, "?new=1", false);
            return manifest(uri, MEDIA);
        });
        t.same("query-only redirect retains full path", URI.create(master + "?new=1"), hops.get(1));
        hops.clear();
        Hls.Manifest loop = Hls.fetch(master, uri -> {
            hops.add(uri);
            return new Hls.Manifest(uri, 302, null, "./playlist.m3u8", false);
        });
        t.same("stops after three redirect hops", 4, hops.size());
        t.same("redirect loop not playable", null, Hls.inspect(loop).uri);
    }

    private static String id(int index) {
        return String.format(Locale.ROOT, "%024x", index);
    }

    private static Object row(int index, Object privacy, Object score) {
        return Json.map("_id", id(index), "title", "Video " + index, "duration", 120,
            "language", "es", "level", "superbeginner", "guides", Json.list("Guide"),
            "private", privacy, "difficultyScore", score);
    }

    private static String feed(List<Object> rows) {
        return Json.write(Json.map("videos", rows));
    }
}
