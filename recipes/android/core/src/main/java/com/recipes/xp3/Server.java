package com.recipes.xp3;

import com.xp3.common.Json;

import java.io.IOException;
import java.net.URI;
import java.net.URISyntaxException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.LinkedHashSet;
import java.util.Set;
import java.util.Locale;
import java.util.Map;

/**
 * NYT Cooking recipes from a recipe server (nytserve, which keeps a store of
 * the pages it has already fetched). Everything comes from that server and
 * nothing from NYT itself: the search, each recipe's schema.org JSON-LD, and
 * the photos, downscaled by the server for the phone.
 *
 * <pre>
 *   GET {server}/api/search?q=Q&amp;kind=recipe&amp;limit=N&amp;offset=M
 *       {"total": n, "results": [{"url", "title", "total_time", "rating", "ratings", "image"}]}
 *   GET {server}/api/page?url=U     the page's header: {"type", "url", "error", "ld": [...], "image_len"}
 *   GET {server}/api/image?url=U&amp;w=W   its cover as a JPEG W pixels wide
 * </pre>
 *
 * Every request carries "Authorization: Bearer {token}", sent only to the
 * server's own origin. Ids are "nyt:" and the recipe's path on the site
 * ("nyt:recipes/1025510-sticky-miso-salmon-bowl"); pictures "nyt:", the
 * width, ":" and the path.
 */
public final class Server implements CollectionSource {

    public static final String KEY = "nyt";
    static final String NAME = "NYT Cooking";
    static final String SITE = "https://cooking.nytimes.com/";
    /** Results a page. */
    static final int PAGE = 10;
    /** A result's thumbnail is 60dp square; the recipe's photo spans the 240px screen. */
    static final int THUMB_WIDTH = 120;
    static final int PHOTO_WIDTH = 240;

    private final String base;
    private final Web web;

    /**
     * `server` is the https address the API lives under
     * ("https://example.com/recipes"; a trailing "/" or "/api" is fine).
     */
    public Server(String server, String token, Web.Transport transport) {
        String trimmed = server == null ? "" : server.trim();
        while (trimmed.endsWith("/")) trimmed = trimmed.substring(0, trimmed.length() - 1);
        if (trimmed.toLowerCase(Locale.US).endsWith("/api")) trimmed = trimmed.substring(0, trimmed.length() - 4);
        URI uri;
        try {
            uri = new URI(trimmed + "/api/status");
            Web.check(uri);
        } catch (URISyntaxException | Failure e) {
            throw new IllegalArgumentException("The recipe server's address isn't an https address");
        }
        if (uri.getHost() == null) throw new IllegalArgumentException("The recipe server's address isn't an https address");
        if (token == null || token.trim().length() == 0) throw new IllegalArgumentException("The recipe server needs a token");
        this.base = trimmed;
        this.web = new Web(transport, Collections.singletonMap("Authorization", "Bearer " + token.trim()));
    }

    @Override
    public String key() {
        return KEY;
    }

    @Override
    public String name() {
        return NAME;
    }

    @Override
    public Results search(String query, int page) throws IOException, InterruptedException {
        int offset = Math.max(0, page) * PAGE;
        Map<String, Object> answer = object(get("search?kind=recipe&limit=" + PAGE + "&offset=" + offset
            + "&q=" + Web.encode(query)));
        List<Hit> hits = new ArrayList<Hit>();
        Object results = answer.get("results");
        if (!(results instanceof List)) throw Failure.of(Failure.Kind.UNREADABLE);
        int listed = 0;
        for (Object item : Json.array(results)) {
            listed++;
            if (!(item instanceof Map)) continue;
            Map<String, Object> r = Json.object(item);
            if (r.get("kind") != null && !"recipe".equals(r.get("kind"))) continue;
            String path = path(r.get("url"));
            if (path == null) continue;
            String image = r.get("image") instanceof String && ((String) r.get("image")).length() > 0
                ? picture(THUMB_WIDTH, path) : "";
            try {
                hits.add(new Hit(KEY + ":" + path, JsonLd.plain(JsonLd.text(r.get("title"))), NAME,
                    JsonLd.text(r.get("total_time")), JsonLd.number(r.get("rating")),
                    (int) Math.min(Integer.MAX_VALUE, JsonLd.number(r.get("ratings"))), image));
            } catch (IllegalArgumentException e) {
                // No title: nothing to show for it.
            }
        }
        double total = JsonLd.number(answer.get("total"));
        return new Results(query, page, hits, listed > 0 && offset + listed < total);
    }

    @Override
    public Page collections(int page) throws IOException, InterruptedException {
        // Brief cannot be used here: the card also needs the recipe count and optional cover.
        int offset = Math.max(0, page) * PAGE;
        Map<String, Object> answer = object(get("search?kind=collection&limit=" + PAGE + "&offset=" + offset));
        Object results = answer.get("results");
        if (!(results instanceof List)) throw Failure.of(Failure.Kind.UNREADABLE);
        List<RecipeCollection> out = new ArrayList<>();
        for (Object item : Json.array(results)) {
            if (!(item instanceof Map)) continue;
            Map<String, Object> row = Json.object(item);
            String path = collectionPath(row.get("url"));
            String title = JsonLd.plain(JsonLd.text(row.get("title"))).trim();
            if (path == null || title.isEmpty()) continue;
            String image = Json.text(row, "image");
            out.add(new RecipeCollection(KEY + ":" + path, title, image == null || image.isEmpty() ? "" : picture(PHOTO_WIDTH, path),
                (int) Math.max(0, Math.min(Integer.MAX_VALUE, JsonLd.number(row.get("items"))))));
        }
        int listed = Json.array(results).size();
        return new Page(out, listed > 0 && offset + listed < JsonLd.number(answer.get("total")));
    }

    @Override
    public List<Hit> members(String id) throws IOException, InterruptedException {
        String path = id.startsWith(KEY + ":") ? collectionPath(SITE + id.substring(KEY.length() + 1)) : null;
        if (path == null) throw Failure.of(Failure.Kind.GONE);
        Map<String, Object> page = object(get("page?url=" + Web.encode(SITE + path)));
        String error = Json.text(page, "error");
        if (!"collection".equals(page.get("type")) || (error != null && !error.isEmpty())) throw Failure.of(Failure.Kind.GONE);
        List<Hit> hits = new ArrayList<>();
        Object items = page.get("items");
        if (items == null) return hits;
        if (!(items instanceof List)) throw Failure.of(Failure.Kind.UNREADABLE);
        Set<String> seen = new LinkedHashSet<>();
        for (Object item : Json.array(items)) {
            String recipePath = path(item);
            if (recipePath == null || !seen.add(recipePath)) continue;
            // The collection frame contains ordered URLs, not recipe metadata. Don't issue a page request per row.
            String slug = recipePath.substring("recipes/".length()).replaceFirst("^\\d+-", "");
            String title = slug.replace('-', ' ').trim();
            if (title.isEmpty()) continue;
            title = title.substring(0, 1).toUpperCase(Locale.US) + title.substring(1);
            hits.add(new Hit(KEY + ":" + recipePath, title, NAME, "", 0, 0, picture(THUMB_WIDTH, recipePath)));
        }
        return hits;
    }

    @Override
    public Recipe recipe(String id) throws IOException, InterruptedException {
        String path = id.startsWith(KEY + ":") ? path(SITE + id.substring(KEY.length() + 1)) : null;
        if (path == null) throw Failure.of(Failure.Kind.GONE);
        Map<String, Object> page = object(get("page?url=" + Web.encode(SITE + path)));
        String error = Json.text(page, "error");
        if (error != null && error.length() > 0) throw Failure.of(Failure.Kind.GONE);
        if (page.get("type") != null && !"recipe".equals(page.get("type"))) throw Failure.of(Failure.Kind.GONE);
        Recipe.Builder b = JsonLd.parsed(page.get("ld"), id, NAME, SITE + path);
        if (b == null) throw Failure.of(Failure.Kind.UNREADABLE);
        // The photo comes from the server too, never from the address the page names.
        b.image = JsonLd.number(page.get("image_len")) > 0 ? picture(PHOTO_WIDTH, path) : "";
        Recipe recipe = JsonLd.build(b);
        if (recipe == null) throw Failure.of(Failure.Kind.UNREADABLE);
        return recipe;
    }

    @Override
    public byte[] image(String ref) throws IOException, InterruptedException {
        String rest = ref.startsWith(KEY + ":") ? ref.substring(KEY.length() + 1) : "";
        int colon = rest.indexOf(':');
        String url = colon > 0 ? SITE + rest.substring(colon + 1) : "";
        String path = path(url);
        if (path == null) path = collectionPath(url);
        if (path == null || !rest.substring(0, colon).matches("[0-9]{2,4}")) throw Failure.of(Failure.Kind.GONE);
        byte[] body = web.bytes(uri("image?url=" + Web.encode(SITE + path) + "&w=" + rest.substring(0, colon)),
            "image/jpeg,image/*;q=0.8");
        if (body.length > Web.MAX_IMAGE || !Web.isImage(body)) throw Failure.of(Failure.Kind.UNREADABLE);
        return body;
    }

    // ---- Requests -----------------------------------------------------------

    private String get(String call) throws Failure, InterruptedException {
        try {
            return web.json(uri(call));
        } catch (Failure e) {
            if (e.status == 401) {
                throw new Failure(Failure.Kind.BLOCKED, "The recipe server didn't accept the token. Check the setup.", 401);
            }
            throw e;
        }
    }

    private URI uri(String call) throws Failure {
        try {
            return new URI(base + "/api/" + call);
        } catch (URISyntaxException e) {
            throw Failure.of(Failure.Kind.GONE);
        }
    }

    private static Map<String, Object> object(String body) throws Failure {
        Object parsed;
        try {
            parsed = Json.parse(body);
        } catch (RuntimeException e) {
            throw Failure.of(Failure.Kind.UNREADABLE);
        }
        if (!(parsed instanceof Map)) throw Failure.of(Failure.Kind.UNREADABLE);
        return Json.object(parsed);
    }

    /** A recipe's path on the site ("recipes/1025510-..."), from its address; null for anything else. */
    static String path(Object url) {
        return path(url, "recipes");
    }

    /** Editorial collections are stored under publisher profiles, as well as /collections. */
    static String collectionPath(Object url) {
        return path(url, "(?:collections|[0-9]+-[A-Za-z0-9]+(?:-[A-Za-z0-9]+)*)");
    }

    private static String path(Object url, String section) {
        if (!(url instanceof String)) return null;
        String u = ((String) url).trim();
        int cut = u.indexOf('?');
        if (cut >= 0) u = u.substring(0, cut);
        cut = u.indexOf('#');
        if (cut >= 0) u = u.substring(0, cut);
        if (!u.startsWith(SITE)) return null;
        String path = u.substring(SITE.length());
        while (path.endsWith("/")) path = path.substring(0, path.length() - 1);
        return path.matches(section + "/[A-Za-z0-9][A-Za-z0-9._~%-]*") ? path : null;
    }

    static String picture(int width, String path) {
        return KEY + ":" + width + ":" + path;
    }
}
