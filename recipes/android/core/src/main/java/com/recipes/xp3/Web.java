package com.recipes.xp3;

import com.xp3.common.Http;

import java.io.IOException;
import java.io.UnsupportedEncodingException;
import java.net.URI;
import java.net.URISyntaxException;
import java.net.URLEncoder;
import java.util.LinkedHashMap;
import java.util.Locale;
import java.util.Map;

/**
 * Pages off the web for a source: a GET with a deadline and a bounded body,
 * redirects followed (a few, https only), and every status that isn't 200
 * turned into a {@link Failure} the screens can show. Behind a
 * {@link Transport} so the tests can serve their own pages.
 *
 * Nothing here retries: a site that turns a request away is not asked again
 * until the user asks, which is also what keeps a phone from looking like
 * a crawler.
 */
public final class Web {

    static final int TIMEOUT_MS = 30000;
    static final int MAX_REDIRECTS = 4;
    /** A phone's browser, roughly: some sites refuse a bare Java client outright. */
    static final String AGENT = "Mozilla/5.0 (Linux; Android 8.1.0; XP3800) AppleWebKit/537.36 (KHTML, like Gecko) Mobile Safari/537.36";

    /** How a GET reaches a site: the network, or a test's pages. */
    public interface Transport {
        Reply get(URI uri, Map<String, String> headers, int timeoutMs) throws IOException, InterruptedException;
    }

    /** A status, a body's bytes, and where a redirect points ("" when it doesn't). */
    public static final class Reply {
        public final int status;
        public final byte[] body;
        public final String location;

        public Reply(int status, byte[] body, String location) {
            this.status = status;
            this.body = body == null ? new byte[0] : body;
            this.location = location == null ? "" : location;
        }

        public Reply(int status, String body, String location) {
            this(status, body == null ? null : body.getBytes(UTF8), location);
        }
    }

    static final java.nio.charset.Charset UTF8 = java.nio.charset.Charset.forName("UTF-8");
    /** A recipe page is rarely past 1.5 MB; past this it is cut (its JSON-LD is usually early on). */
    static final int MAX_PAGE = 4 * 1024 * 1024;
    /** A picture bigger than this isn't one meant for a phone, and is refused. */
    static final int MAX_IMAGE = 1536 * 1024;

    /** The real network, through common's Http (which follows no redirects itself), read up to MAX_PAGE. */
    public static final Transport NETWORK = (uri, headers, timeoutMs) -> {
        Http.Request request = Http.Request.to(uri).timeout(timeoutMs);
        for (Map.Entry<String, String> header : headers.entrySet()) request.header(header.getKey(), header.getValue());
        try (Http.Stream response = new Http().stream(request)) {
            java.io.ByteArrayOutputStream out = new java.io.ByteArrayOutputStream();
            byte[] buffer = new byte[16 * 1024];
            java.io.InputStream in = response.stream();
            for (int n; out.size() < MAX_PAGE && (n = in.read(buffer)) > 0; ) {
                out.write(buffer, 0, n);
                if (Thread.interrupted()) throw new InterruptedException();
            }
            return new Reply(response.status(), out.toByteArray(), response.header("Location"));
        }
    };

    private final Transport transport;
    /** Headers only the first address's own origin gets, such as a bearer token; never a redirect's target elsewhere. */
    private final Map<String, String> credentials;

    public Web(Transport transport) {
        this(transport, null);
    }

    public Web(Transport transport, Map<String, String> credentials) {
        this.transport = transport;
        this.credentials = credentials == null ? new LinkedHashMap<String, String>()
            : new LinkedHashMap<String, String>(credentials);
    }

    /** The body of the page at `uri`, as UTF-8 text, after any redirects; a Failure for anything but a 200 in the end. */
    public String get(URI uri, String accept) throws Failure, InterruptedException {
        return new String(bytes(uri, accept), UTF8);
    }

    /** As {@link #get}, the body as it came. */
    public byte[] bytes(URI uri, String accept) throws Failure, InterruptedException {
        Map<String, String> headers = new LinkedHashMap<String, String>();
        headers.put("User-Agent", AGENT);
        headers.put("Accept", accept);
        headers.put("Accept-Language", "en-US,en;q=0.8");
        URI at = check(uri);
        for (int hop = 0; ; hop++) {
            Map<String, String> sent = headers;
            if (!credentials.isEmpty() && sameOrigin(uri, at)) {
                sent = new LinkedHashMap<String, String>(headers);
                sent.putAll(credentials);
            }
            Reply reply;
            try {
                reply = transport.get(at, sent, TIMEOUT_MS);
            } catch (Failure e) {
                throw e;
            } catch (InterruptedException e) {
                throw e;
            } catch (IOException e) {
                String message = e.getMessage();
                throw message == null || message.length() == 0 ? Failure.of(Failure.Kind.NETWORK)
                    : new Failure(Failure.Kind.NETWORK, message);
            }
            if (reply.status == 200) return reply.body;
            boolean redirect = reply.status == 301 || reply.status == 302 || reply.status == 303
                || reply.status == 307 || reply.status == 308;
            if (!redirect) throw failure(reply.status);
            if (hop + 1 >= MAX_REDIRECTS || reply.location.length() == 0) throw Failure.of(Failure.Kind.UNAVAILABLE);
            try {
                at = check(at.resolve(new URI(reply.location.trim())));
            } catch (URISyntaxException | IllegalArgumentException e) {
                throw Failure.of(Failure.Kind.UNAVAILABLE);
            }
        }
    }

    public String html(URI uri) throws Failure, InterruptedException {
        return get(uri, "text/html,application/xhtml+xml;q=0.9,*/*;q=0.8");
    }

    public String json(URI uri) throws Failure, InterruptedException {
        return get(uri, "application/json");
    }

    /**
     * A picture a source named as its key, a colon and an https address
     * ("foodcom:https://img.example/1.jpg"), which is how {@link JsonLd}
     * names the pictures it finds. Too big, or not a picture, is a Failure.
     */
    public byte[] image(String ref) throws Failure, InterruptedException {
        int colon = ref.indexOf(':');
        URI uri;
        try {
            uri = new URI(ref.substring(colon + 1));
        } catch (URISyntaxException e) {
            throw Failure.of(Failure.Kind.GONE);
        }
        byte[] body = bytes(uri, "image/webp,image/jpeg,image/png,image/*;q=0.8");
        if (body.length > MAX_IMAGE || !isImage(body)) throw Failure.of(Failure.Kind.UNREADABLE);
        return body;
    }

    /** Whether the bytes start as a JPEG, PNG, GIF or WebP does. */
    public static boolean isImage(byte[] b) {
        if (b.length < 12) return false;
        if ((b[0] & 0xff) == 0xff && (b[1] & 0xff) == 0xd8) return true;
        if ((b[0] & 0xff) == 0x89 && b[1] == 'P' && b[2] == 'N' && b[3] == 'G') return true;
        if (b[0] == 'G' && b[1] == 'I' && b[2] == 'F') return true;
        return b[0] == 'R' && b[1] == 'I' && b[2] == 'F' && b[3] == 'F' && b[8] == 'W' && b[9] == 'E' && b[10] == 'B' && b[11] == 'P';
    }

    /** A status that isn't an answer, as a Failure. */
    static Failure failure(int status) {
        if (status == 401 || status == 403 || status == 429) return Failure.of(Failure.Kind.BLOCKED, status);
        if (status == 404 || status == 410) return Failure.of(Failure.Kind.GONE, status);
        if (status >= 500) return Failure.of(Failure.Kind.UNAVAILABLE, status);
        return new Failure(Failure.Kind.UNAVAILABLE, "The site answered HTTP " + status + ".", status);
    }

    /** The same scheme, host and port. */
    static boolean sameOrigin(URI a, URI b) {
        return String.valueOf(a.getScheme()).equalsIgnoreCase(String.valueOf(b.getScheme()))
            && String.valueOf(a.getHost()).equalsIgnoreCase(String.valueOf(b.getHost()))
            && port(a) == port(b);
    }

    private static int port(URI uri) {
        if (uri.getPort() >= 0) return uri.getPort();
        return "https".equalsIgnoreCase(uri.getScheme()) ? 443 : 80;
    }

    /** Only https leaves the phone (plain http only to this machine, for the tests). */
    static URI check(URI uri) throws Failure {
        String scheme = uri.getScheme() == null ? "" : uri.getScheme().toLowerCase(Locale.US);
        String host = uri.getHost() == null ? "" : uri.getHost();
        boolean local = host.equals("127.0.0.1") || host.equalsIgnoreCase("localhost");
        if (scheme.equals("https") || (scheme.equals("http") && local)) return uri;
        throw new Failure(Failure.Kind.UNAVAILABLE, "The site sent the request somewhere unsafe.");
    }

    /** Text for a query string, UTF-8 and form-encoded. */
    public static String encode(String text) {
        try {
            return URLEncoder.encode(text, "UTF-8");
        } catch (UnsupportedEncodingException e) {
            throw new IllegalStateException(e);
        }
    }
}
