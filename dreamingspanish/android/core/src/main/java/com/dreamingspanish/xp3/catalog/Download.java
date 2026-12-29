package com.dreamingspanish.xp3.catalog;

import com.xp3.common.Http;

import java.io.Closeable;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URI;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * One lesson fetched as fast as the network allows while it plays, so that the
 * phone's radio can sleep for the rest of it. Left to itself Android's player
 * asks for one segment every few seconds, and an LTE radio stays connected for
 * about ten seconds after each, so it never sleeps.
 *
 * The player is given url(), a playlist on this phone (see Loopback) with the
 * same segments. A segment it asks for that isn't here yet is fetched next,
 * and the ones after it follow, up to the end. Segments are temporary files in
 * the folder given to start(); keys, if any, and addresses stay in memory.
 * Nothing here may log or report an address: they are signed.
 */
public final class Download implements Closeable {
    private static final int WORKERS = 2;
    private static final int MOST_PARTS = 10000;
    private static final int MOST_KEY = 4096;
    private static final int CONNECT_MS = 20000;
    private static final int READ_MS = 20000;
    private static final int MAX_REDIRECTS = 3;
    /** The player gives up on a segment, and asks again or fails, after this long. */
    private static final int WAIT_MS = 30000;
    private static final Pattern URI_ATTRIBUTE = Pattern.compile("([:,]\\s*URI=)\"([^\"]*)\"");

    private enum State { MISSING, BUSY, HERE, REFUSED }

    /** One segment, or one key (held only in memory). */
    private static final class Part {
        final URI uri;
        final boolean key;
        State state = State.MISSING;
        byte[] bytes;

        Part(URI uri, boolean key) {
            this.uri = uri;
            this.key = key;
        }
    }

    private final List<Part> parts;
    private final File folder;
    private final Loopback server;
    private final Set<HttpURLConnection> open = new HashSet<>();
    /** The part the player last asked for: fetching goes on from there to the end. */
    private int next;
    private boolean closed;
    /** The folder stopped taking files: the card was pulled out, or is full. */
    private boolean unwritable;
    private int failures;

    /**
     * Starts fetching a STREAM into its own folder inside `root`, replacing
     * any other lesson kept there. Null when it isn't a whole lesson of plain
     * segments: then play its own address.
     */
    public static Download start(Playback stream, String id, File root) throws IOException {
        URI uri = URI.create(stream.url);
        return start(stream.sample ? sample(uri) : Hls.fetch(new Http(), uri), id, root);
    }

    private static Hls.Manifest sample(URI uri) throws IOException {
        try {
            Http.Response response = new Http().send(Http.Request.to(uri).timeout(15000));
            return new Hls.Manifest(uri, response.status(), response.body(), null, false);
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            throw new IOException("Request cancelled.");
        }
    }

    static Download start(Hls.Manifest playlist, String id, File root) throws IOException {
        List<Part> parts = new ArrayList<>();
        StringBuilder shape = new StringBuilder(id);
        String text = playlist.status == 200 ? rewrite(playlist, parts, shape) : null;
        if (text == null) return null;
        File folder = new File(root, name(shape.toString()));
        clear(root, folder);
        if (!folder.isDirectory() && !folder.mkdirs()) throw new IOException("Can't keep the lesson.");
        return new Download(text, parts, folder);
    }

    private Download(String playlist, List<Part> parts, File folder) throws IOException {
        this.parts = parts;
        this.folder = folder;
        for (int i = 0; i < parts.size(); i++) {
            Part part = parts.get(i);
            if (!part.key && file(i).isFile()) part.state = State.HERE;
        }
        server = new Loopback(playlist, this::await);
        for (int i = 0; i < WORKERS; i++) {
            Thread worker = new Thread(this::work, "dreaming-download");
            worker.setDaemon(true);
            worker.start();
        }
    }

    /** What the player opens. Only this phone can reach it, and only with this address. */
    public String url() {
        return server.url();
    }

    /** Whether the folder stopped taking files, as when the card is taken out: play the stream itself. */
    public synchronized boolean unwritable() {
        return unwritable;
    }

    /** Stops fetching and serving. The segments stay until discard(), clear() or another lesson. */
    @Override public void close() {
        List<HttpURLConnection> cut;
        synchronized (this) {
            closed = true;
            cut = new ArrayList<>(open);
            notifyAll();
        }
        server.close();
        if (cut.isEmpty()) return;
        // Dropping a connection can use the network, which the main thread mustn't.
        new Thread(() -> {
            for (HttpURLConnection connection : cut) connection.disconnect();
        }, "dreaming-download-close").start();
    }

    /** Closes, and deletes the segments: the lesson was finished. */
    public void discard() {
        close();
        delete(folder);
    }

    /** Deletes the lessons kept in `root`, except `keep` (which loses only its unfinished files). */
    public static void clear(File root, File keep) {
        File[] kept = root.listFiles();
        if (kept == null) return;
        for (File lesson : kept) {
            if (!lesson.equals(keep)) {
                delete(lesson);
                continue;
            }
            File[] files = lesson.listFiles();
            if (files == null) continue;
            for (File file : files) if (file.getName().endsWith(".part")) file.delete();
        }
    }

    private static void delete(File folder) {
        File[] files = folder.listFiles();
        if (files != null) for (File file : files) file.delete();
        folder.delete();
    }

    // ---- The playlist -------------------------------------------------------

    /** The playlist with each address replaced by its number in `parts`, or null if it can't be kept. */
    private static String rewrite(Hls.Manifest playlist, List<Part> parts, StringBuilder shape) {
        String text = playlist.body;
        if (text == null || !text.startsWith("#EXTM3U")) return null;
        StringBuilder out = new StringBuilder();
        boolean ended = false;
        int segments = 0;
        for (String raw : text.split("\\r?\\n")) {
            String line = raw.trim();
            if (line.isEmpty()) continue;
            if (line.startsWith("#EXT-X-STREAM-INF:") || line.startsWith("#EXT-X-MAP:")
                || line.startsWith("#EXT-X-BYTERANGE:")) return null;
            if (line.startsWith("#EXT-X-ENDLIST")) ended = true;
            boolean key = line.startsWith("#EXT-X-KEY:");
            if (key && !line.contains("METHOD=NONE")) {
                Matcher address = URI_ATTRIBUTE.matcher(line);
                if (!line.contains("METHOD=AES-128") || line.contains("KEYFORMAT=") && !line.contains("KEYFORMAT=\"identity\"")
                    || !address.find()) return null;
                URI uri = address(playlist.uri, address.group(2));
                if (uri == null) return null;
                line = line.substring(0, address.start()) + address.group(1) + "\"" + parts.size() + "\""
                    + line.substring(address.end());
                parts.add(new Part(uri, true));
            } else if (!line.startsWith("#")) {
                URI uri = address(playlist.uri, line);
                if (uri == null) return null;
                // The signature changes every time; the file's own name doesn't.
                String path = uri.getPath();
                shape.append('\n').append(path.substring(path.lastIndexOf('/') + 1));
                line = parts.size() + ".ts";
                parts.add(new Part(uri, false));
                segments++;
            } else if (line.startsWith("#EXTINF:")) {
                shape.append('\n').append(line);
            }
            if (parts.size() > MOST_PARTS) return null;
            out.append(line).append('\n');
        }
        return ended && segments > 0 ? out.toString() : null;
    }

    /** An address in a playlist or a redirect: on the site's own hosts, or beside what named it. Else null. */
    private static URI address(URI from, String target) {
        URI uri = Hls.resolve(from, target);
        boolean beside = uri != null && from.getScheme().equals(uri.getScheme()) && from.getAuthority().equals(uri.getAuthority());
        return uri != null && (beside || Hls.allowed(uri)) ? uri : null;
    }

    private static String name(String shape) throws IOException {
        try {
            StringBuilder hex = new StringBuilder();
            byte[] hash = MessageDigest.getInstance("SHA-256").digest(shape.getBytes("UTF-8"));
            for (int i = 0; i < 16; i++) hex.append(String.format(Locale.ROOT, "%02x", hash[i]));
            return hex.toString();
        } catch (NoSuchAlgorithmException e) {
            throw new IOException(e);
        }
    }

    // ---- Fetching -----------------------------------------------------------

    private File file(int i) {
        return new File(folder, i + ".seg");
    }

    /** For the server: part `i` once it is here, or null. Fetching carries on after it. */
    private Loopback.Body await(int i) throws InterruptedException {
        long until = System.nanoTime() + WAIT_MS * 1000000L;
        synchronized (this) {
            if (i < 0 || i >= parts.size()) return null;
            Part part = parts.get(i);
            // The card may have been taken out, or the files cleared, since.
            if (part.state == State.HERE && !part.key && !file(i).isFile()) part.state = State.MISSING;
            next = i;
            notifyAll();
            while (part.state != State.HERE) {
                long left = (until - System.nanoTime()) / 1000000L;
                if (closed || unwritable || part.state == State.REFUSED || left <= 0) return null;
                wait(left);
            }
            return part.key ? new Loopback.Body(part.bytes) : new Loopback.Body(file(i));
        }
    }

    private void work() {
        try {
            while (true) {
                int i;
                boolean last;
                synchronized (this) {
                    while ((i = missing()) < 0) {
                        if (closed || unwritable) return;
                        wait();
                    }
                    parts.get(i).state = State.BUSY;
                    last = missingAfter(i) <= WORKERS;
                }
                State got = State.MISSING;
                try {
                    got = fetch(i, last);
                } catch (IOException | RuntimeException e) {
                    // Tried again below. The exception can hold the signed address, so it goes no further.
                }
                synchronized (this) {
                    parts.get(i).state = got;
                    if (got != State.MISSING) {
                        failures = 0;
                        notifyAll();
                    } else if (!closed && !unwritable) {
                        // 1, 2, 4 and so on up to 32 seconds between tries while there is no
                        // network, or until the player asks for something.
                        wait(1000L << Math.min(failures++, 5));
                    }
                }
            }
        } catch (InterruptedException e) {
            // Nobody interrupts these threads but the process ending.
        }
    }

    /** What to fetch next, or -1 with nothing left to do. */
    private int missing() {
        if (closed || unwritable) return -1;
        for (int i = next; i < parts.size(); i++) if (parts.get(i).state == State.MISSING) return i;
        return -1;
    }

    private int missingAfter(int i) {
        int count = 0;
        while (++i < parts.size()) if (parts.get(i).state == State.MISSING) count++;
        return count;
    }

    private State fetch(int i, boolean last) throws IOException {
        Part part = parts.get(i);
        URI uri = part.uri;
        for (int hops = 0; uri != null && hops <= MAX_REDIRECTS; hops++) {
            HttpURLConnection connection = (HttpURLConnection) uri.toURL().openConnection();
            connection.setConnectTimeout(CONNECT_MS);
            connection.setReadTimeout(READ_MS);
            connection.setInstanceFollowRedirects(false);
            connection.setUseCaches(false);
            connection.setRequestProperty("Accept-Encoding", "identity");
            // One connection carries many segments. A finished download closes it at once, or
            // the server's own goodbye, a minute later, would wake the radio again.
            if (last) connection.setRequestProperty("Connection", "close");
            synchronized (this) {
                if (closed) return State.MISSING;
                open.add(connection);
            }
            boolean whole = false;
            try {
                int status = connection.getResponseCode();
                if (status == 200) {
                    keep(i, part, connection);
                    whole = true;
                    return State.HERE;
                }
                if (status >= 400) return status >= 500 || status == 408 || status == 429 ? State.MISSING : State.REFUSED;
                uri = address(uri, connection.getHeaderField("Location"));
            } finally {
                synchronized (this) {
                    open.remove(connection);
                }
                // Disconnecting would throw away a connection that can be used again.
                if (!whole) connection.disconnect();
            }
        }
        return State.REFUSED;
    }

    private void keep(int i, Part part, HttpURLConnection connection) throws IOException {
        long length = connection.getContentLengthLong();
        try (InputStream in = connection.getInputStream()) {
            if (part.key) {
                java.io.ByteArrayOutputStream key = new java.io.ByteArrayOutputStream();
                copy(in, key, length, MOST_KEY);
                part.bytes = key.toByteArray();
                return;
            }
            File partial = new File(folder, i + "-" + System.nanoTime() + ".part");
            try {
                try (OutputStream out = write(partial)) {
                    copy(in, out, length, Long.MAX_VALUE);
                }
                if (!partial.renameTo(file(i))) throw stuck();
            } finally {
                partial.delete();
            }
        }
    }

    private void copy(InputStream in, OutputStream out, long length, long most) throws IOException {
        byte[] buffer = new byte[32 * 1024];
        long done = 0;
        for (int count; (count = in.read(buffer)) >= 0; ) {
            done += count;
            synchronized (this) {
                if (closed) throw new IOException("Closed");
            }
            if (done > most) throw new IOException("Too large");
            try {
                out.write(buffer, 0, count);
            } catch (IOException e) {
                throw stuck();
            }
        }
        if (length >= 0 && done != length) throw new IOException("Cut short");
    }

    private OutputStream write(File file) throws IOException {
        try {
            return new FileOutputStream(file);
        } catch (IOException e) {
            throw stuck();
        }
    }

    private synchronized IOException stuck() {
        unwritable = true;
        notifyAll();
        return new IOException("Can't keep the lesson.");
    }
}
