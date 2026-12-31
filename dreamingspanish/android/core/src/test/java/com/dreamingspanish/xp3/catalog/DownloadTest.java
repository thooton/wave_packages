package com.dreamingspanish.xp3.catalog;

import com.xp3.common.Check;
import com.xp3.common.TestServer;
import com.xp3.common.TestServer.Reply;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URI;
import java.nio.file.Files;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicInteger;

/** A lesson downloaded from a loopback server, read back the way the phone's player reads it. */
public final class DownloadTest {
    private static final int SEGMENTS = 12;

    public static void run() throws Exception {
        Check t = new Check();
        t.run("whole lesson", () -> whole(t));
        t.run("seek goes first", () -> seek(t));
        t.run("failures", () -> failures(t));
        t.run("playlists it can't keep", () -> refused(t));
        if (!t.report()) throw new AssertionError("Dreaming Spanish download tests failed");
    }

    private static String playlist(int segments, String prefix, String query) {
        StringBuilder list = new StringBuilder("#EXTM3U\n#EXT-X-TARGETDURATION:4\n#EXT-X-MEDIA-SEQUENCE:0\n");
        for (int i = 0; i < segments; i++) list.append("#EXTINF:4,\n").append(prefix).append("video").append(i).append(".ts").append(query).append('\n');
        return list.append("#EXT-X-ENDLIST\n").toString();
    }

    private static Hls.Manifest manifest(TestServer server, String body) {
        return new Hls.Manifest(server.uri("/l/list.m3u8?signature=one"), 200, body, null, false);
    }

    private static void whole(Check t) throws Exception {
        File root = Files.createTempDirectory("ds-lesson").toFile();
        File old = new File(root, "old");
        old.mkdirs();
        new File(old, "0.seg").createNewFile();
        AtomicBoolean down = new AtomicBoolean();
        try (TestServer server = new TestServer(r -> down.get() ? Reply.of(503, "text/plain", "")
                : r.path.startsWith("/key") ? Reply.of(200, "x", "0123456789abcdef")
                : r.path.startsWith("/l/video3.ts") ? Reply.of(302, "x", "").header("Location: /moved3")
                : Reply.of(200, "x", "bytes of " + r.path.replaceAll("\\?.*", "")))) {
            String list = playlist(SEGMENTS, "", "?signature=one").replaceFirst("#EXTINF",
                "#EXT-X-KEY:METHOD=AES-128,URI=\"/key?signature=one\",IV=0x01\n#EXTINF");
            Download download = Download.start(manifest(server, list), "id", root);
            String local = get(download.url(), 0).text;
            t.ok("no signed address in what the player reads", !local.contains("signature") && !local.contains("video"));
            t.ok("key and segments renamed", local.contains("URI=\"0\",IV=0x01\n#EXTINF:4,\n1.ts\n"));
            t.same("same number of lines", list.split("\n").length, local.split("\n").length);
            t.same("key", "0123456789abcdef", get(beside(download, "0"), 0).text);
            t.same("first segment", "bytes of /l/video0.ts", get(beside(download, "1.ts"), 0).text);
            t.same("redirected segment", "bytes of /moved3", get(beside(download, "4.ts"), 0).text);
            Got middle = get(beside(download, "2.ts"), 9);
            t.same("range status", 206, middle.status);
            t.same("range", "/l/video1.ts", middle.text);
            until(t, "all of it arrives without being asked for", () -> files(root) == SEGMENTS);
            t.same("last segment", "bytes of /l/video11.ts", get(beside(download, "12.ts"), 0).text);
            t.same("each fetched once, besides the redirect", SEGMENTS + 2, server.seen.size());
            t.ok("the lesson before it is gone", !old.exists());
            t.same("a part there isn't", 503, get(beside(download, "99.ts"), 0).status);
            t.same("without the secret", 404, get(download.url().replaceFirst("/[0-9a-z]+/", "/other/"), 0).status);

            down.set(true);
            t.same("plays with the network gone", "bytes of /l/video5.ts", get(beside(download, "6.ts"), 0).text);
            down.set(false);
            download.close();
            t.fails("closed", () -> get(download.url(), 0));
            t.same("kept for coming back", SEGMENTS, files(root));

            int before = server.seen.size();
            String again = list.replace("signature=one", "signature=two");
            Download second = Download.start(manifest(server, again), "id", root);
            t.same("reused under a new signature", "bytes of /l/video8.ts", get(beside(second, "9.ts"), 0).text);
            t.same("the key, never written down", "0123456789abcdef", get(beside(second, "0"), 0).text);
            t.same("only that fetched again", before + 1, server.seen.size());
            second.discard();
            t.same("discarded", 0, root.listFiles().length);
        } finally {
            Download.clear(root, null);
            root.delete();
        }
    }

    private static void seek(Check t) throws Exception {
        File root = Files.createTempDirectory("ds-lesson").toFile();
        CountDownLatch slow = new CountDownLatch(1);
        CountDownLatch sought = new CountDownLatch(1);
        try (TestServer server = new TestServer(r -> {
            // The first two hold up both connections, until the seek has been made.
            if (r.path.matches("/l/video[01]\\.ts")) slow.await(10, TimeUnit.SECONDS);
            // The rest wait for the seek's segment, or a quick connection could take several before it.
            else if (r.path.equals("/l/video9.ts")) sought.countDown();
            else if (r.path.endsWith(".ts")) sought.await(10, TimeUnit.SECONDS);
            return Reply.of(200, "x", r.path);
        })) {
            Download download = Download.start(manifest(server, playlist(SEGMENTS, "", "")), "id", root);
            until(t, "two at a time", () -> server.seen.size() == 2);
            Thread release = new Thread(() -> {
                try {
                    Thread.sleep(1000);
                } catch (InterruptedException ignored) { }
                slow.countDown();
            });
            release.start();
            t.same("seek", "/l/video9.ts", get(beside(download, "9.ts"), 0).text);
            // Both connections came free at once, so either order.
            t.ok("fetched next", "/l/video9.ts".equals(server.seen.get(2).path) || "/l/video9.ts".equals(server.seen.get(3).path));
            until(t, "then on to the end", () -> files(root) == 5);
            t.same("not what was skipped", 5, server.seen.size());
            t.same("which is fetched when gone back to", "/l/video4.ts", get(beside(download, "4.ts"), 0).text);
            until(t, "and on from there", () -> files(root) == 10);
            download.close();
        } finally {
            Download.clear(root, null);
            root.delete();
        }
    }

    private static void failures(Check t) throws Exception {
        File root = Files.createTempDirectory("ds-lesson").toFile();
        AtomicInteger tries = new AtomicInteger();
        try (TestServer server = new TestServer(r ->
                r.path.equals("/l/video1.ts") && tries.incrementAndGet() < 2 ? Reply.of(503, "x", "")
                : r.path.equals("/l/video2.ts") ? Reply.of(403, "x", "")
                : r.path.equals("/l/video3.ts") ? Reply.of(302, "x", "").header("Location: http://elsewhere.example/x")
                : Reply.of(200, "x", r.path))) {
            Download download = Download.start(manifest(server, playlist(5, "", "")), "id", root);
            t.same("tried again", "/l/video1.ts", get(beside(download, "1.ts"), 0).text);
            t.same("refused", 503, get(beside(download, "2.ts"), 0).status);
            t.same("sent elsewhere", 503, get(beside(download, "3.ts"), 0).status);
            t.same("after them", "/l/video4.ts", get(beside(download, "4.ts"), 0).text);
            File file = new File(root.listFiles()[0], "4.seg");
            t.ok("taken away", file.delete());
            t.same("fetched again", "/l/video4.ts", get(beside(download, "4.ts"), 0).text);
            t.ok("no trouble with the folder", !download.unwritable());
            for (File left : root.listFiles()[0].listFiles()) left.delete();
            root.listFiles()[0].delete();
            t.same("nowhere to write", 503, get(beside(download, "4.ts"), 0).status);
            t.ok("says so", download.unwritable());
            download.close();
        } finally {
            Download.clear(root, null);
            root.delete();
        }
    }

    private static void refused(Check t) throws Exception {
        File root = Files.createTempDirectory("ds-lesson").toFile();
        try (TestServer server = new TestServer(r -> Reply.of(200, "x", ""))) {
            String good = playlist(2, "", "");
            String[] bad = {
                "", "<html>", "#EXTM3U\n#EXT-X-ENDLIST\n",
                "#EXTM3U\n#EXT-X-STREAM-INF:BANDWIDTH=1\n240.m3u8\n",
                good.replace("#EXT-X-ENDLIST\n", ""),
                good.replaceFirst("#EXTINF", "#EXT-X-MAP:URI=\"init.mp4\"\n#EXTINF"),
                good.replaceFirst("#EXTINF", "#EXT-X-BYTERANGE:10@0\n#EXTINF"),
                good.replaceFirst("#EXTINF", "#EXT-X-KEY:METHOD=SAMPLE-AES,URI=\"k\"\n#EXTINF"),
                good.replaceFirst("#EXTINF", "#EXT-X-KEY:METHOD=AES-128,URI=\"k\",KEYFORMAT=\"com.example\"\n#EXTINF"),
                good.replaceFirst("#EXTINF", "#EXT-X-KEY:METHOD=AES-128\n#EXTINF"),
                playlist(2, "https://elsewhere.example/", ""), playlist(2, "file:///", ""),
            };
            for (String body : bad) t.same("refused: " + body, null, Download.start(manifest(server, body), "id", root));
            t.same("nothing asked for", 0, server.seen.size());
            t.same("nothing made", 0, root.listFiles().length);
        } finally {
            root.delete();
        }
    }

    // ---- As the phone's player reads it -------------------------------------

    private static final class Got {
        final int status;
        final String text;

        Got(int status, String text) {
            this.status = status;
            this.text = text;
        }
    }

    private static String beside(Download download, String name) {
        return URI.create(download.url()).resolve(name).toString();
    }

    private static Got get(String url, int from) throws Exception {
        HttpURLConnection connection = (HttpURLConnection) URI.create(url).toURL().openConnection(java.net.Proxy.NO_PROXY);
        if (from > 0) connection.setRequestProperty("Range", "bytes=" + from + "-");
        int status = connection.getResponseCode();
        if (status >= 400) return new Got(status, "");
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        try (InputStream in = connection.getInputStream()) {
            for (int b; (b = in.read()) >= 0; ) out.write(b);
        }
        return new Got(status, out.toString("UTF-8"));
    }

    private static int files(File root) {
        int count = 0;
        for (File lesson : root.listFiles()) {
            File[] files = lesson.listFiles();
            if (files != null) for (File file : files) if (file.getName().endsWith(".seg")) count++;
        }
        return count;
    }

    private interface Condition { boolean met() throws Exception; }

    private static void until(Check t, String what, Condition condition) throws Exception {
        for (int i = 0; i < 500 && !condition.met(); i++) Thread.sleep(10);
        t.ok(what, condition.met());
    }
}
