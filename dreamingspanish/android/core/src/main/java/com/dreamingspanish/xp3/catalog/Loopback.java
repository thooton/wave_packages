package com.dreamingspanish.xp3.catalog;

import java.io.BufferedReader;
import java.io.ByteArrayInputStream;
import java.io.Closeable;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.math.BigInteger;
import java.net.InetAddress;
import java.net.ServerSocket;
import java.net.Socket;
import java.security.SecureRandom;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * Hands one playlist and its numbered parts to Android's player, which reads
 * HLS only over HTTP. It listens only inside the phone, and answers only
 * addresses that start with a random name made for this lesson, so other apps
 * can't read it. One request per connection.
 */
final class Loopback implements Closeable {
    private static final int READ_MS = 10000;
    private static final Pattern GET = Pattern.compile("GET /([0-9a-z]+)/([0-9]{1,6}|lesson)(?:\\.ts|\\.m3u8)? HTTP/1\\.[01]");
    private static final Pattern RANGE = Pattern.compile("(?i)range:\\s*bytes=([0-9]{1,18})-");

    interface Parts {
        /** Waits for a part. Null when it can't be had. */
        Body get(int i) throws InterruptedException;
    }

    static final class Body {
        final long length;
        private final File file;
        private final byte[] bytes;

        Body(File file) {
            this.file = file;
            this.bytes = null;
            this.length = file.length();
        }

        Body(byte[] bytes) {
            this.file = null;
            this.bytes = bytes;
            this.length = bytes.length;
        }

        InputStream open() throws IOException {
            return file != null ? new FileInputStream(file) : new ByteArrayInputStream(bytes);
        }
    }

    private final ServerSocket socket;
    private final String secret = new BigInteger(160, new SecureRandom()).toString(36);
    private final byte[] playlist;
    private final Parts parts;
    private volatile boolean closed;

    Loopback(String playlist, Parts parts) throws IOException {
        this.playlist = playlist.getBytes("UTF-8");
        this.parts = parts;
        socket = new ServerSocket(0, 8, InetAddress.getByName("127.0.0.1"));
        Thread accept = new Thread(this::accept, "dreaming-loopback");
        accept.setDaemon(true);
        accept.start();
    }

    String url() {
        return "http://127.0.0.1:" + socket.getLocalPort() + "/" + secret + "/lesson.m3u8";
    }

    @Override public void close() {
        closed = true;
        try {
            socket.close();
        } catch (IOException ignored) {
            // It isn't listening either way.
        }
    }

    private void accept() {
        while (true) {
            Socket client;
            try {
                client = socket.accept();
            } catch (IOException e) {
                return; // Closed.
            }
            Thread thread = new Thread(() -> {
                try (Socket s = client) {
                    if (closed) return; // It connected as the socket was closing.
                    s.setSoTimeout(READ_MS);
                    answer(s);
                } catch (IOException | InterruptedException ignored) {
                    // The player hung up, as it does on every seek.
                }
            }, "dreaming-loopback-reply");
            thread.setDaemon(true);
            thread.start();
        }
    }

    private void answer(Socket client) throws IOException, InterruptedException {
        BufferedReader in = new BufferedReader(new InputStreamReader(client.getInputStream(), "ISO-8859-1"));
        String first = in.readLine();
        long from = 0;
        for (String line; (line = in.readLine()) != null && !line.isEmpty(); ) {
            Matcher range = RANGE.matcher(line);
            if (range.lookingAt()) from = Long.parseLong(range.group(1));
        }
        OutputStream out = client.getOutputStream();
        Matcher get = GET.matcher(first == null ? "" : first);
        boolean known = get.matches() && secret.equals(get.group(1));
        boolean list = known && !Character.isDigit(get.group(2).charAt(0));
        Body body = !known ? null : list ? new Body(playlist) : parts.get(Integer.parseInt(get.group(2)));
        if (body == null) {
            head(out, known ? "503 Unavailable" : "404 Not Found", null, 0);
            return;
        }
        if (from >= body.length) from = 0;
        String type = list ? "application/vnd.apple.mpegurl" : "video/mp2t";
        String status = from == 0 ? "200 OK"
            : "206 Partial Content\r\nContent-Range: bytes " + from + "-" + (body.length - 1) + "/" + body.length;
        try (InputStream bytes = body.open()) {
            for (long skip = from; skip > 0; ) {
                long skipped = bytes.skip(skip);
                if (skipped <= 0) throw new IOException("Cut short");
                skip -= skipped;
            }
            head(out, status, type, body.length - from);
            byte[] buffer = new byte[32 * 1024];
            for (int count; (count = bytes.read(buffer)) >= 0; ) out.write(buffer, 0, count);
        }
        out.flush();
    }

    private static void head(OutputStream out, String status, String type, long length) throws IOException {
        out.write(("HTTP/1.1 " + status + "\r\n" + (type == null ? "" : "Content-Type: " + type + "\r\n")
            + "Content-Length: " + length + "\r\nConnection: close\r\n\r\n").getBytes("ISO-8859-1"));
    }
}
