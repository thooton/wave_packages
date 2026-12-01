package com.recipes.xp3;

import com.xp3.common.Check;
import com.xp3.common.TestServer;

import java.net.URI;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.concurrent.atomic.AtomicInteger;

/** Everything in :core, checked on a desktop JVM. */
public final class SelfTest {

    public static void main(String[] args) {
        Check check = new Check();
        check.run("recipe", () -> recipe(check));
        check.run("hit", () -> hit(check));
        check.run("quantity", () -> quantity(check));
        check.run("json-ld", () -> jsonLd(check));
        check.run("json-ld fields", () -> jsonLdFields(check));
        check.run("web", () -> web(check));
        check.run("server", () -> server(check));
        check.run("collections", () -> collections(check));
        check.run("credentials", () -> credentials(check));
        check.run("combined", () -> combined(check));
        check.run("sample", () -> sample(check));
        check.run("images", () -> images(check));
        if (!check.report()) System.exit(1);
    }

    // ---- The model ------------------------------------------------------------

    private static void recipe(Check check) {
        Recipe.Builder b = new Recipe.Builder(" x:1 ", "  Lemon \n  tart ", "");
        b.serves = 120;
        b.rating = 7;
        b.ratings = 40;
        b.description = "  First line. \n\n\n  Second   line. ";
        b.ingredients.addAll(Arrays.asList("  1 lemon ", "", "   ", "200\u00a0g sugar"));
        Recipe r = b.build();
        check.same("id trimmed", "x:1", r.id);
        check.same("title one line", "Lemon tart", r.title);
        check.same("no source", "Unknown", r.source);
        check.same("serves out of range", 0, r.serves);
        check.same("rating out of range", 0.0, r.rating);
        check.same("no count without rating", 0, r.ratings);
        check.same("paragraphs", "First line.\nSecond line.", r.description);
        check.same("lines cleaned", Arrays.asList("1 lemon", "200 g sugar"), r.ingredients);
        check.fails("no title", "needs a title", () -> new Recipe.Builder("x:1", "  ", "S").build());
        check.fails("no id", "needs an id", () -> new Recipe.Builder(null, "T", "S").build());

        char[] longTitle = new char[Recipe.MAX_TITLE + 50];
        Arrays.fill(longTitle, 'x');
        Recipe clipped = new Recipe.Builder("x:2", new String(longTitle), "S").build();
        check.same("title clipped", Recipe.MAX_TITLE, clipped.title.length());
        check.ok("clip marked", clipped.title.endsWith("\u2026"));
        Recipe.Builder many = new Recipe.Builder("x:3", "Many", "S");
        for (int i = 0; i < Recipe.MAX_LINES + 20; i++) many.steps.add("step " + i);
        check.same("lines capped", Recipe.MAX_LINES, many.build().steps.size());

        check.ok("matches title", r.matches("LEMON"));
        check.ok("matches ingredient", r.matches("sugar lemon"));
        check.ok("every word", !r.matches("lemon cream"));
        check.ok("accents", new Recipe.Builder("x:4", "Cr\u00e8me br\u00fbl\u00e9e", "S").build().matches("creme brulee"));
        check.ok("blank matches nothing", !r.matches("  "));
    }

    private static void hit(Check check) {
        check.same("full", "\u2605 4.7 (1,250) \u00b7 40 min \u00b7 Food.com",
            new Hit("a:1", "T", "Food.com", "40 min", 4.66, 1250).meta());
        check.same("no rating", "40 min \u00b7 Sample", new Hit("a:1", "T", "Sample", "40 min", 0, 99).meta());
        check.same("no count", "\u2605 4.0 \u00b7 Sample", new Hit("a:1", "T", "Sample", "", 4, 0).meta());
        check.same("source only", "Sample", new Hit("a:1", "T", "Sample", "", 0, 0).meta());
        check.fails("blank title", "needs a title", () -> new Hit("a:1", " ", "S", "", 0, 0));
        Recipe.Builder b = new Recipe.Builder("a:2", "Soup", "Sample");
        b.time = "20 min";
        b.rating = 4.5;
        b.ratings = 3;
        Hit h = b.build().hit();
        check.same("from recipe", "a:2 Soup \u2605 4.5 (3) \u00b7 20 min \u00b7 Sample", h.id + " " + h.title + " " + h.meta());
    }

    // ---- Scaling (unchanged from the recipe box) ------------------------------

    private static String scaled(String line, double factor) {
        return Quantity.scale(line, factor).text;
    }

    private static void quantity(Check check) {
        check.same("grams", "300 g flour", scaled("200 g flour", 1.5));
        check.same("grams glued", "300g flour", scaled("200g flour", 1.5));
        check.same("grams small", "9.4 g butter", scaled("75 g butter", 1 / 8.0));
        check.same("grams round", "38 g sugar", scaled("150 g sugar", 0.25));
        check.same("half doubled", "1 tsp salt", scaled("1/2 tsp salt", 2));
        check.same("mixed doubled", "3 cups", scaled("1 1/2 cups", 2));
        check.same("glyph tripled", "1\u00bd cup", scaled("\u00bd cup", 3));
        check.same("glyph mixed", "3 cups", scaled("1\u00bd cups", 2));
        check.same("glyph spaced", "2\u00bd cups", scaled("1 \u00bc cups", 2));
        check.same("eggs halved", "1 eggs", scaled("2 eggs", 0.5));
        check.same("quarter egg", "\u00bc egg", scaled("1 egg", 0.25));
        check.same("thirds", "\u2154 cup", scaled("1 cup", 2 / 3.0));
        check.same("range", "4-6 cloves", scaled("2-3 cloves", 2));
        check.same("range dash", "3\u20134\u00bd apples", scaled("2\u20133 apples", 1.5));
        check.same("range to", "4 to 6 apples", scaled("2 to 3 apples", 2));
        check.same("decimal", "3 l stock", scaled("1.5 l stock", 2));
        check.same("decimal comma", "0,38 kg", scaled("0,75 kg", 0.5));
        check.same("decimal big", "12.5 cl", scaled("2.5 cl", 5));
        check.same("tin count", "2 x 400 g tin", scaled("1 x 400 g tin", 2));
        check.same("no amount", "Salt and pepper", scaled("Salt and pepper", 2));
        check.same("words first", "A pinch of salt", scaled("A pinch of salt", 3));
        check.same("tomato is not a range", "2 tomatoes", scaled("1 tomatoes", 2));
        check.same("zero denominator", "1/0 cup", scaled("1/0 cup", 2));
        check.same("unchanged at 1", "1 1/2 cups", scaled("1 1/2 cups", 1));
        check.ok("unchanged not marked", !Quantity.scale("2 eggs", 1).changed());
        Quantity.Scaled marked = Quantity.scale("2-3 cloves garlic", 2);
        check.same("marked start", 0, marked.start);
        check.same("marked end", 3, marked.end);
        check.same("big fraction rounds", "23 cups", scaled("1 1/2 cups", 15));
        check.same("near an eighth", "1\u215c cup", scaled("1 cup", 1.4));
        check.same("no fraction close", "0.55 cup", scaled("1 cup", 0.55));
        check.same("tiny", "0.06 tsp", scaled("1/4 tsp", 0.25));
        check.same("label", "Serves 6", Quantity.servingsLabel(4, 6));
        check.same("label no serves", "Amounts \u00d72", Quantity.servingsLabel(0, 2));
        check.same("label as written", "Amounts as written", Quantity.servingsLabel(0, 1));
        check.close("factor", 1.5, Quantity.factor(4, 6), 1e-9);
        check.close("factor no serves", 3, Quantity.factor(0, 3), 1e-9);
    }

    // ---- JSON-LD --------------------------------------------------------------

    private static String page(String... blocks) {
        StringBuilder out = new StringBuilder("<!doctype html><html><head><title>x</title>");
        for (String block : blocks) out.append("<script type=\"application/ld+json\">").append(block).append("</script>");
        return out.append("</head><body><h1>Not this</h1></body></html>").toString();
    }

    private static final String TYPICAL = "{\"@context\":\"https://schema.org\",\"@type\":[\"Recipe\",\"NewsArticle\"],"
        + "\"name\":\"Easy Chicken &amp; Rice\",\"author\":[{\"@type\":\"Person\",\"name\":\"Ann Lee\"},{\"@type\":\"Person\",\"name\":\"Bo Park\"}],"
        + "\"description\":\"<p>A <b>quick</b> one.</p>\",\"recipeYield\":[\"6\",\"6 servings\"],"
        + "\"prepTime\":\"PT10M\",\"cookTime\":\"PT1H\",\"totalTime\":\"PT1H10M\","
        + "\"aggregateRating\":{\"@type\":\"AggregateRating\",\"ratingValue\":\"4.66\",\"ratingCount\":\"1,250\"},"
        + "\"recipeIngredient\":[\"2 cups rice\",\"1 &frac12; lb chicken\",\"  \",\"salt &amp;amp; pepper\"],"
        + "\"recipeInstructions\":[{\"@type\":\"HowToSection\",\"name\":\"Prep\",\"itemListElement\":["
        + "{\"@type\":\"HowToStep\",\"name\":\"Rinse\",\"text\":\"Rinse the rice.\"}]},"
        + "{\"@type\":\"HowToStep\",\"text\":\"Cook it all\nfor 1 hour.\"},\"Serve.\"],"
        + "\"url\":\"https://example.com/r/1\"}";

    private static void jsonLd(Check check) {
        Recipe r = JsonLd.recipe(page("{\"@type\":\"WebSite\",\"name\":\"Site\"}", TYPICAL), "t:1", "Test", "https://fallback/");
        check.ok("found", r != null);
        check.same("title decoded", "Easy Chicken & Rice", r.title);
        check.same("authors joined", "Ann Lee, Bo Park", r.author);
        check.same("description plain", "A quick one.", r.description);
        check.same("serves", 6, r.serves);
        check.same("no yield text", "", r.yield);
        check.same("total time", "1 hr 10 min", r.time);
        check.close("rating", 4.66, r.rating, 1e-9);
        check.same("count with comma", 1250, r.ratings);
        check.same("ingredients", Arrays.asList("2 cups rice", "1 \u00bd lb chicken", "salt & pepper"), r.ingredients);
        check.same("steps flattened", Arrays.asList("Rinse the rice.", "Cook it all for 1 hour.", "Serve."), r.steps);
        check.same("its own url", "https://example.com/r/1", r.url);
        check.same("source", "Test", r.source);

        String graph = "{\"@context\":\"https://schema.org\",\"@graph\":[{\"@type\":\"Organization\",\"name\":\"Org\"},"
            + "{\"@type\":\"Recipe\",\"name\":\"Graph Pie\",\"recipeInstructions\":\"Mix.<br>Bake.<br/>Eat.\","
            + "\"recipeIngredient\":\"1 pie\"}]}";
        Recipe g = JsonLd.recipe(page(graph), "t:2", "Test", "https://fallback/");
        check.same("graph", "Graph Pie", g.title);
        check.same("string steps split", Arrays.asList("Mix.", "Bake.", "Eat."), g.steps);
        check.same("one ingredient string", Arrays.asList("1 pie"), g.ingredients);
        check.same("fallback url", "https://fallback/", g.url);

        Recipe nested = JsonLd.recipe(page("[{\"@type\":\"WebPage\",\"mainEntity\":{\"@type\":\"http://schema.org/Recipe\",\"name\":\"Deep\"}}]"),
            "t:3", "Test", "");
        check.same("nested and full type", "Deep", nested.title);

        String raw = "<!--{\"@type\":\"Recipe\",\"name\":\"Line\nbreak\",\"recipeIngredient\":[\"a\tb\"]}-->";
        Recipe broken = JsonLd.recipe(page(raw), "t:4", "Test", "");
        check.same("control characters", "Line break", broken.title);
        check.same("tab in string", "a b", broken.ingredients.get(0));

        check.ok("no json-ld", JsonLd.recipe("<html><body>Hi</body></html>", "t:5", "Test", "") == null);
        check.ok("not a recipe", JsonLd.recipe(page("{\"@type\":\"Article\",\"name\":\"News\"}"), "t:6", "Test", "") == null);
        check.ok("unparseable skipped", JsonLd.recipe(page("{oops", "{\"@type\":\"Recipe\",\"name\":\"Second\"}"), "t:7", "T", "") != null);
        check.ok("recipe without name", JsonLd.recipe(page("{\"@type\":\"Recipe\"}"), "t:8", "T", "") == null);
        String single = "<script type='application/ld+json' class=\"yoast\">{\"@type\":\"Recipe\",\"name\":\"Quoted\"}</script>";
        check.same("single quotes, more attributes", "Quoted", JsonLd.recipe(single, "t:9", "T", "").title);
    }

    private static Recipe.Builder yielded(Object value) {
        Recipe.Builder b = new Recipe.Builder("y:1", "Y", "S");
        JsonLd.yieldOf(value, b);
        return b;
    }

    private static void jsonLdFields(Check check) {
        check.same("yield number", 4, yielded(new java.math.BigDecimal(4)).serves);
        check.same("yield bare string", 8, yielded("8").serves);
        check.same("yield serves range", 4, yielded("Serves 4-6").serves);
        check.same("yield servings word", 12, yielded("12 servings").serves);
        Recipe.Builder cookies = yielded(Arrays.asList((Object) "24", "24 cookies"));
        check.same("cookies not servings", 0, cookies.serves);
        check.same("cookies made", "Makes 24 cookies", cookies.yield);
        check.same("makes kept", "Makes 1 loaf", yielded("Makes 1 loaf").yield);
        check.same("yield both", 6, yielded(Arrays.asList((Object) "1 cake", "6 servings")).serves);
        check.same("yield nothing", 0, yielded(null).serves);

        check.same("PT40M", 40, JsonLd.minutes("PT40M"));
        check.same("P0DT1H5M", 65, JsonLd.minutes("P0DT1H5M"));
        check.same("PT90M", 90, JsonLd.minutes("PT90M"));
        check.same("P1D", 1440, JsonLd.minutes("P1D"));
        check.same("seconds", 1, JsonLd.minutes("PT45S"));
        check.same("bad", 0, JsonLd.minutes("40 minutes"));
        check.same("absurd", 0, JsonLd.minutes("PT99999H"));
        check.same("40 min", "40 min", JsonLd.duration(40));
        check.same("1 hr", "1 hr", JsonLd.duration(60));
        check.same("2 hr 5 min", "2 hr 5 min", JsonLd.duration(125));
        check.same("days", "3 days 2 hr", JsonLd.duration(3 * 1440 + 120));
        check.same("zero", "", JsonLd.duration(0));
        Recipe.Builder sum = new Recipe.Builder("y:2", "Sum", "S");
        Recipe summed = JsonLd.recipe(page("{\"@type\":\"Recipe\",\"name\":\"Sum\",\"prepTime\":\"PT15M\",\"cookTime\":\"PT30M\"}"), "y:2", "S", "");
        check.same("prep plus cook", "45 min", summed.time);
        check.ok("builder unused", sum.build() != null);

        check.same("entities", "\u00bd & \u2019 \u00e9 \u2026 &bogus;", JsonLd.entities("&frac12; &amp; &#8217; &#xE9; &hellip; &bogus;"));
        check.same("tidy third", "\u2153 cup curry powder", JsonLd.tidy("0.33333334326744 cup curry powder"));
        check.same("tidy quarter", "\u00bc cup olive oil", JsonLd.tidy("0.25 cup olive oil"));
        check.same("tidy one and a half", "1\u00bd teaspoons salt", JsonLd.tidy("1.5 teaspoons salt"));
        check.same("tidy keeps 1.2", "1.2 l stock", JsonLd.tidy("1.2 l stock"));
        check.same("tidy keeps 0.1", "0.1 l cream", JsonLd.tidy("0.1 l cream"));
        check.same("tidy long decimal", "0.42 kg", JsonLd.tidy("0.4166666 kg"));
        check.same("tidy whole numbers alone", "2 eggs", JsonLd.tidy("2 eggs"));
        check.same("tidy not a version", "1.5.2 thing", JsonLd.tidy("1.5.2 thing"));
        check.same("tidy in a recipe", "\u00be pound beef", JsonLd.recipe(page("{\"@type\":\"Recipe\",\"name\":\"R\","
            + "\"recipeIngredient\":[\"0.75 pound beef\"]}"), "y:4", "S", "").ingredients.get(0));
        check.same("double encoded", "Mac & cheese", JsonLd.plain("Mac &amp;amp; cheese"));
        check.same("tags", "Bold and italic", JsonLd.plain("<b>Bold</b> and <i>italic</i>"));
        check.same("bad code point", "x", JsonLd.entities("x&#0;"));
        check.close("rating string", 4.5, JsonLd.number("4.5 stars"), 1e-9);
        check.close("rating out of 10", 4.0, JsonLd.recipe(page("{\"@type\":\"Recipe\",\"name\":\"R\","
            + "\"aggregateRating\":{\"ratingValue\":8,\"bestRating\":10,\"reviewCount\":3}}"), "y:3", "S", "").rating, 1e-9);
    }

    // ---- The web --------------------------------------------------------------

    private static void web(Check check) throws Exception {
        final AtomicInteger hits = new AtomicInteger();
        try (TestServer server = new TestServer(request -> {
            hits.incrementAndGet();
            switch (request.path) {
                case "/ok": return TestServer.Reply.of(200, "text/html", "<p>ok</p>");
                case "/moved": return TestServer.Reply.of(301, "text/html", "").header("Location: /ok");
                case "/loop": return TestServer.Reply.of(302, "text/html", "").header("Location: /loop");
                case "/away": return TestServer.Reply.of(302, "text/html", "").header("Location: http://example.com/x");
                case "/blocked": return TestServer.Reply.of(403, "text/html", "<h1>Just a moment...</h1>");
                case "/busy": return TestServer.Reply.of(429, "text/html", "");
                case "/gone": return TestServer.Reply.of(404, "text/html", "");
                case "/broken": return TestServer.Reply.of(500, "text/html", "");
                case "/teapot": return TestServer.Reply.of(418, "text/html", "");
                case "/pic.gif": return TestServer.Reply.of(200, "image/gif", "GIF89a\u0001\u0000\u0001\u0000\u0000\u0000\u0000;");
                case "/notpic": return TestServer.Reply.of(200, "text/html", "<html><body>not a picture</body></html>");
                default: return TestServer.Reply.of(200, "application/json", "{\"agent\":\"" + request.header("User-Agent") + "\"}");
            }
        })) {
            Web web = new Web(Web.NETWORK);
            check.same("ok", "<p>ok</p>", web.html(server.uri("/ok")));
            check.same("redirect followed", "<p>ok</p>", web.html(server.uri("/moved")));
            check.ok("browser agent", web.json(server.uri("/agent")).contains("Mozilla/5.0"));
            check.same("blocked", Failure.Kind.BLOCKED, kind(web, server.uri("/blocked")));
            check.same("busy", Failure.Kind.BLOCKED, kind(web, server.uri("/busy")));
            check.same("gone", Failure.Kind.GONE, kind(web, server.uri("/gone")));
            check.same("broken", Failure.Kind.UNAVAILABLE, kind(web, server.uri("/broken")));
            check.same("other status", Failure.Kind.UNAVAILABLE, kind(web, server.uri("/teapot")));
            int before = hits.get();
            check.same("redirect loop", Failure.Kind.UNAVAILABLE, kind(web, server.uri("/loop")));
            check.same("loop bounded", Web.MAX_REDIRECTS, hits.get() - before);
            check.same("plain http elsewhere refused", Failure.Kind.UNAVAILABLE, kind(web, server.uri("/away")));
            check.same("picture", 'G', (char) web.image("x:" + server.uri("/pic.gif"))[0]);
            check.fails("not a picture", "couldn't be read", () -> web.image("x:" + server.uri("/notpic")));
            check.fails("picture gone", "isn't there", () -> web.image("x:" + server.uri("/gone")));
        }
        Web web = new Web(Web.NETWORK);
        check.same("plain http refused", Failure.Kind.UNAVAILABLE, kind(web, new URI("http://example.com/")));
        check.same("unreachable", Failure.Kind.NETWORK, kind(web, new URI("http://127.0.0.1:1/")));
        check.same("encode", "chicken+%26+rice+%C3%A9", Web.encode("chicken & rice \u00e9"));
    }

    private static Failure.Kind kind(Web web, URI uri) throws InterruptedException {
        try {
            web.html(uri);
            return null;
        } catch (Failure e) {
            return e.kind;
        }
    }

    // ---- The recipe server ----------------------------------------------------

    static final String TOKEN = "test-token-0123456789";

    /** nytserve's answers, as far as the app reads them. */
    private static TestServer.Reply nytserve(TestServer.Request request) {
        if (!("Bearer " + TOKEN).equals(request.header("Authorization"))) return TestServer.Reply.of(401, "text/plain", "unauthorized");
        String path = request.path;
        String salmon = "https%3A%2F%2Fcooking.nytimes.com%2Frecipes%2F1025510-sticky-miso-salmon-bowl";
        if (path.startsWith("/r/api/search?")) {
            if (path.contains("q=down")) return TestServer.Reply.of(503, "text/plain", "");
            if (path.contains("q=garbled")) return TestServer.Reply.json("<html>");
            if (path.contains("q=nothing")) return TestServer.Reply.json("{\"total\":0,\"results\":[]}");
            if (path.contains("offset=10")) {
                return TestServer.Reply.json("{\"total\":11,\"results\":[{\"url\":\"https://cooking.nytimes.com/recipes/2-last\",\"kind\":\"recipe\",\"title\":\"Last\"}]}");
            }
            StringBuilder out = new StringBuilder("{\"total\":11,\"results\":[");
            out.append("{\"url\":\"https://cooking.nytimes.com/recipes/1025510-sticky-miso-salmon-bowl\",\"kind\":\"recipe\",")
                .append("\"title\":\"Sticky Miso Salmon Bowl\",\"author\":\"Andy Baraghani\",\"total_time\":\"35 min\",")
                .append("\"yield\":\"4 servings\",\"rating\":5,\"ratings\":16261,\"image\":\"image?url=").append(salmon).append("\"}");
            out.append(",{\"url\":\"https://cooking.nytimes.com/recipes/3-no-title\",\"kind\":\"recipe\",\"title\":\"\"}");
            out.append(",{\"url\":\"https://elsewhere.example/recipes/4-x\",\"kind\":\"recipe\",\"title\":\"Elsewhere\"}");
            for (int i = 0; i < 7; i++) {
                out.append(",{\"url\":\"https://cooking.nytimes.com/recipes/").append(10 + i).append("-r\",\"kind\":\"recipe\",\"title\":\"R &amp; ").append(i).append("\"}");
            }
            return TestServer.Reply.json(out.append("]}").toString());
        }
        if (path.equals("/r/api/page?url=" + salmon)) {
            return TestServer.Reply.json("{\"type\":\"recipe\",\"url\":\"https://cooking.nytimes.com/recipes/1025510-sticky-miso-salmon-bowl\","
                + "\"status\":200,\"ld\":[{\"@context\":\"https://schema.org\",\"@type\":\"Recipe\",\"name\":\"Sticky Miso Salmon Bowl\","
                + "\"url\":\"//cooking.nytimes.com/recipes/1025510-sticky-miso-salmon-bowl\","
                + "\"author\":{\"@type\":\"Person\",\"name\":\"Andy Baraghani\"},\"recipeYield\":\"4 servings\",\"totalTime\":\"PT35M\","
                + "\"aggregateRating\":{\"ratingCount\":16261,\"ratingValue\":5},"
                + "\"image\":[{\"@type\":\"ImageObject\",\"contentUrl\":\"https://static01.nyt.com/images/salmon.jpg\"}],"
                + "\"recipeIngredient\":[\"2 cups sushi rice\",\"3 tablespoons white miso\"],"
                + "\"recipeInstructions\":[{\"@type\":\"HowToStep\",\"text\":\"Rinse the rice.\"},{\"@type\":\"HowToStep\",\"text\":\"Broil.\"}]},"
                + "{\"@type\":\"WebPage\",\"name\":\"Sticky Miso Salmon Bowl\"}],\"image_len\":1234}");
        }
        if (path.startsWith("/r/api/page?url=https%3A%2F%2Fcooking.nytimes.com%2Frecipes%2F5-failed")) {
            return TestServer.Reply.json("{\"type\":\"recipe\",\"url\":\"x\",\"error\":\"HTTP 403\",\"image_len\":0}");
        }
        if (path.startsWith("/r/api/page?url=https%3A%2F%2Fcooking.nytimes.com%2Frecipes%2F6-no-ld")) {
            return TestServer.Reply.json("{\"type\":\"recipe\",\"url\":\"x\",\"ld\":[],\"image_len\":0}");
        }
        if (path.equals("/r/api/image?url=" + salmon + "&w=120") || path.equals("/r/api/image?url=" + salmon + "&w=240")) {
            return TestServer.Reply.of(200, "image/jpeg", "GIF89a\u0001\u0000\u0001\u0000\u0000\u0000\u0000;");
        }
        return TestServer.Reply.of(404, "text/plain", "not in the store");
    }

    private static void server(Check check) throws Exception {
        try (TestServer server = new TestServer(SelfTest::nytserve)) {
            String base = server.uri("/r/").toString();
            Server nyt = new Server(base, TOKEN, Web.NETWORK);
            check.same("key", "nyt", nyt.key());
            Results first = nyt.search("miso salmon", 0);
            check.same("untitled and foreign dropped", 8, first.hits.size());
            check.ok("more pages", first.more);
            Hit salmon = first.hits.get(0);
            check.same("id", "nyt:recipes/1025510-sticky-miso-salmon-bowl", salmon.id);
            check.same("meta", "\u2605 5.0 (16,261) \u00b7 35 min \u00b7 NYT Cooking", salmon.meta());
            check.same("thumbnail from the server", "nyt:120:recipes/1025510-sticky-miso-salmon-bowl", salmon.image);
            check.same("no image, no picture", "", first.hits.get(1).image);
            check.same("entities in titles", "R & 0", first.hits.get(1).title);
            Results last = nyt.search("miso salmon", 1);
            check.same("second page", "nyt:recipes/2-last", last.hits.get(0).id);
            check.ok("ends at the total", !last.more);
            Results none = nyt.search("nothing", 0);
            check.ok("nothing found", none.hits.isEmpty() && !none.more);
            boolean asked = false;
            for (TestServer.Request seen : server.seen) {
                if (seen.path.contains("q=miso+salmon") && seen.path.contains("kind=recipe") && seen.path.contains("limit=10")) asked = true;
            }
            check.ok("query sent", asked);

            Recipe r = nyt.recipe(salmon.id);
            check.same("title", "Sticky Miso Salmon Bowl", r.title);
            check.same("author", "Andy Baraghani", r.author);
            check.same("serves", 4, r.serves);
            check.same("time", "35 min", r.time);
            check.same("ingredients", Arrays.asList("2 cups sushi rice", "3 tablespoons white miso"), r.ingredients);
            check.same("steps", Arrays.asList("Rinse the rice.", "Broil."), r.steps);
            check.same("page", "https://cooking.nytimes.com/recipes/1025510-sticky-miso-salmon-bowl", r.url);
            check.same("photo from the server, not NYT", "nyt:240:recipes/1025510-sticky-miso-salmon-bowl", r.image);
            check.same("photo", 'G', (char) nyt.image(r.image)[0]);
            check.same("thumbnail", 'G', (char) nyt.image(salmon.image)[0]);
            check.fails("odd picture", "isn't there", () -> nyt.image("nyt:abc:recipes/1-x"));
            check.fails("climbing out", "isn't there", () -> nyt.image("nyt:120:recipes/../../etc"));
            check.fails("not in the store", "isn't there", () -> nyt.recipe("nyt:recipes/9-missing"));
            check.fails("failed fetch", "isn't there", () -> nyt.recipe("nyt:recipes/5-failed"));
            check.fails("no recipe on the page", "couldn't be read", () -> nyt.recipe("nyt:recipes/6-no-ld"));
            check.fails("not a recipe id", "isn't there", () -> nyt.recipe("nyt:collections/1-x"));
            check.same("down", Failure.Kind.UNAVAILABLE, searchKind(nyt, "down"));
            check.same("garbled", Failure.Kind.UNREADABLE, searchKind(nyt, "garbled"));
            for (TestServer.Request seen : server.seen) {
                check.ok("never to NYT " + seen.path, !seen.path.contains("static01"));
            }

            Server wrong = new Server(base, "wrong-token-0123456789", Web.NETWORK);
            check.fails("wrong token", "didn't accept the token", () -> wrong.search("miso", 0));
            check.same("api suffix", "nyt:recipes/2-last", new Server(base + "api/", TOKEN, Web.NETWORK).search("x", 1).hits.get(0).id);
        }
        check.fails("plain http", "isn't an https address", () -> new Server("http://r.example", TOKEN, Web.NETWORK));
        check.fails("no token", "needs a token", () -> new Server("https://r.example", " ", Web.NETWORK));
        check.same("path", "recipes/1-x", Server.path("https://cooking.nytimes.com/recipes/1-x/?utm=1#top"));
        check.same("not a recipe", null, Server.path("https://cooking.nytimes.com/collections/1-x"));
        check.same("not NYT", null, Server.path("https://example.com/recipes/1-x"));
    }

    private static void collections(Check check) throws Exception {
        String root = "https://cooking.nytimes.com/";
        String url = root + "68861692-nyt-cooking/1-test";
        try (TestServer host = new TestServer(request -> {
            if (!("Bearer " + TOKEN).equals(request.header("Authorization"))) return TestServer.Reply.of(401, "text/plain", "unauthorized");
            String path = request.path;
            if (path.equals("/api/search?kind=collection&limit=10&offset=0")) {
                return TestServer.Reply.json("{\"total\":11,\"results\":[{\"url\":\"" + url + "\",\"title\":\"Dinners &amp; Sides\",\"items\":3,\"image\":\"cover\"},"
                    + "{\"url\":\"" + root + "recipes/4-soup\",\"title\":\"Wrong kind\"},"
                    + "{\"url\":\"https://foreign.example/collections/2-no\",\"title\":\"Wrong host\"}]}");
            }
            if (path.equals("/api/search?kind=collection&limit=10&offset=10")) {
                return TestServer.Reply.json("{\"total\":11,\"results\":[{\"url\":\"" + root + "collections/2-empty\",\"title\":\"Empty\"}]}");
            }
            if (path.equals("/api/page?url=" + Web.encode(url))) {
                return TestServer.Reply.json("{\"type\":\"collection\",\"items\":[\"" + root + "recipes/4-soup\",\"" + root
                    + "recipes/3-roast-chicken\",\"" + root + "recipes/4-soup?utm=test\",\"https://foreign.example/recipes/9-no\",null]}");
            }
            if (path.equals("/api/page?url=" + Web.encode(root + "collections/2-empty"))) return TestServer.Reply.json("{\"type\":\"collection\"}");
            if (path.equals("/api/page?url=" + Web.encode(root + "collections/3-failed"))) return TestServer.Reply.json("{\"type\":\"collection\",\"error\":\"failed\"}");
            if (path.equals("/api/image?url=" + Web.encode(url) + "&w=240")) return TestServer.Reply.of(200, "image/gif", "GIF89a\u0001\u0000\u0001\u0000\u0000\u0000\u0000;");
            return TestServer.Reply.of(404, "text/plain", "not in the store");
        })) {
            Server nyt = new Server(host.uri("/").toString(), TOKEN, Web.NETWORK);
            CollectionSource.Page first = nyt.collections(0);
            check.ok("more collections using server total", first.more);
            check.same("only valid collection URLs", 1, first.collections.size());
            RecipeCollection group = first.collections.get(0);
            check.same("collection title", "Dinners & Sides", group.title);
            check.same("member count", 3, group.count);
            check.same("cover reference", "nyt:240:68861692-nyt-cooking/1-test", group.image);
            check.same("cover through server", 'G', (char) nyt.image(group.image)[0]);
            List<Hit> hits = nyt.members(group.id);
            check.same("ordered canonical members only", 2, hits.size());
            check.same("first id", "nyt:recipes/4-soup", hits.get(0).id);
            check.same("second title from slug", "Roast chicken", hits.get(1).title);
            check.same("thumbnail uses recipe page", "nyt:120:recipes/3-roast-chicken", hits.get(1).image);
            check.same("only one request to open a collection", 3, host.seen.size());
            CollectionSource.Page last = nyt.collections(1);
            check.ok("last page", !last.more);
            check.same("no cover", "", last.collections.get(0).image);
            check.ok("empty collection", nyt.members(last.collections.get(0).id).isEmpty());
            check.fails("recipe id rejected", "isn't there", () -> nyt.members("nyt:recipes/4-soup"));
            check.fails("bad collection frame", "isn't there", () -> nyt.members("nyt:collections/3-failed"));
        }
        check.same("author's profile", "32139893-julia-moskin/test-list", Server.collectionPath(root + "32139893-julia-moskin/test-list/"));
        check.same("bare profile is not a collection", null, Server.collectionPath(root + "68861692-nyt-cooking/"));
        check.same("recipe path is not a collection", null, Server.collectionPath(root + "recipes/4-soup"));
        check.same("wrong host's profile", null, Server.collectionPath("https://foreign.example/68861692-nyt-cooking/test"));
        Sample sample = new Sample(0);
        for (RecipeCollection collection : sample.collections(0).collections) {
            List<Hit> hits = sample.members(collection.id);
            check.same("sample count for " + collection.title, collection.count, hits.size());
            for (Hit hit : hits) check.same("sample member opens", hit.title, sample.recipe(hit.id).title);
        }
    }

    private static void credentials(Check check) throws Exception {
        final List<String> auth = java.util.Collections.synchronizedList(new ArrayList<String>());
        try (TestServer other = new TestServer(request -> {
            auth.add("other:" + request.header("Authorization"));
            return TestServer.Reply.json("{}");
        }); TestServer home = new TestServer(request -> {
            auth.add("home:" + request.header("Authorization"));
            if (request.path.equals("/away")) return TestServer.Reply.of(302, "text/plain", "").header("Location: " + other.uri("/x"));
            return TestServer.Reply.json("{}");
        })) {
            Web web = new Web(Web.NETWORK, java.util.Collections.singletonMap("Authorization", "Bearer s3cret"));
            web.json(home.uri("/away"));
            check.same("token only at home", Arrays.asList("home:Bearer s3cret", "other:"), auth);
        }
    }

    // ---- Combining sources ----------------------------------------------------

    /** A source with set pages of hits named key:n, or a failure for the pages given. */
    private static final class Fake implements Source {
        final String key;
        final int pages;
        final int perPage;
        final List<Integer> failing;
        final List<Integer> asked = new ArrayList<Integer>();

        Fake(String key, int pages, int perPage, Integer... failing) {
            this.key = key;
            this.pages = pages;
            this.perPage = perPage;
            this.failing = Arrays.asList(failing);
        }

        @Override public String key() { return key; }
        @Override public String name() { return key.toUpperCase(); }

        @Override
        public Results search(String query, int page) throws Failure {
            asked.add(page);
            if (failing.contains(page)) throw Failure.of(Failure.Kind.BLOCKED);
            List<Hit> hits = new ArrayList<Hit>();
            if (page < pages) for (int i = 0; i < perPage; i++) hits.add(new Hit(key + ":" + (page * perPage + i), "T", name(), "", 0, 0));
            return new Results(query, page, hits, page + 1 < pages);
        }

        @Override
        public Recipe recipe(String id) {
            return new Recipe.Builder(id, "From " + key, name()).build();
        }

        @Override
        public byte[] image(String ref) {
            return key.getBytes();
        }
    }

    private static String ids(Results results) {
        StringBuilder out = new StringBuilder();
        for (Hit hit : results.hits) out.append(out.length() > 0 ? " " : "").append(hit.id);
        return out.toString();
    }

    private static void combined(Check check) throws Exception {
        Fake a = new Fake("a", 2, 3);
        Fake b = new Fake("b", 1, 2);
        Combined both = new Combined(a, b);
        Results first = both.search("q", 0);
        check.same("interleaved", "a:0 b:0 a:1 b:1 a:2", ids(first));
        check.ok("more", first.more);
        Results second = both.search("q", 1);
        check.same("page 2 from a only", "a:3 a:4 a:5", ids(second));
        check.ok("no more", !second.more);
        check.same("spent source not asked", Arrays.asList(0), b.asked);
        both.search("q", 0);
        check.same("a new search asks again", Arrays.asList(0, 0), b.asked);
        check.same("recipe dispatch", "From b", both.recipe("b:1").title);
        check.same("image dispatch", "b", new String(both.image("b:https://x/1.jpg")));
        check.fails("unknown image", "isn't there", () -> both.image("z:1"));
        check.fails("unknown recipe", "isn't there", () -> both.recipe("z:1"));

        Combined partly = new Combined(new Fake("a", 1, 2, 0), new Fake("b", 1, 2));
        check.same("one failing", "b:0 b:1", ids(partly.search("q", 0)));
        Combined failing = new Combined(new Fake("a", 1, 2, 0), new Fake("b", 1, 2, 0));
        check.fails("all failing", "turned the request away", () -> failing.search("q", 0));
        Combined empty = new Combined(new Fake("a", 0, 0), new Fake("b", 0, 0));
        Results none = empty.search("q", 0);
        check.ok("nothing found", none.hits.isEmpty() && !none.more);

        check.fails("bad key", "Bad source key", () -> new Combined(new Fake("A b", 1, 1)));
        check.fails("same key", "Two sources", () -> new Combined(new Fake("a", 1, 1), new Fake("a", 1, 1)));
        check.same("one source's name", "A", new Combined(new Fake("a", 1, 1)).name());
    }

    // ---- Pictures -------------------------------------------------------------

    private static void images(Check check) throws Exception {
        String one = "{\"@type\":\"Recipe\",\"name\":\"R\",\"image\":%s}";
        String[][] shapes = {
            {"\"https://img.example/a.jpg\"", "site:https://img.example/a.jpg"},
            {"[\"http://img.example/no.jpg\",\"https://img.example/b.jpg\"]", "site:https://img.example/b.jpg"},
            {"{\"@type\":\"ImageObject\",\"url\":\"https://img.example/c.jpg\",\"width\":1200}", "site:https://img.example/c.jpg"},
            {"[{\"@type\":\"ImageObject\",\"contentUrl\":\"https://img.example/d.jpg\"}]", "site:https://img.example/d.jpg"},
            {"\"/relative.jpg\"", ""},
            {"null", ""},
        };
        for (String[] shape : shapes) {
            Recipe r = JsonLd.recipe(page(String.format(one, shape[0])), "site:7", "Site", "");
            check.same("image " + shape[0], shape[1], r.image);
        }
        check.same("hit keeps image", "site:https://img.example/a.jpg",
            JsonLd.recipe(page(String.format(one, shapes[0][0])), "site:7", "Site", "").hit().image);

        check.ok("jpeg", Web.isImage(new byte[] {(byte) 0xff, (byte) 0xd8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}));
        check.ok("webp", Web.isImage("RIFF\u0000\u0000\u0000\u0000WEBPVP8 ".getBytes("ISO-8859-1")));
        check.ok("html is not", !Web.isImage("<!doctype html>".getBytes("UTF-8")));
        check.ok("short is not", !Web.isImage(new byte[] {(byte) 0xff, (byte) 0xd8}));

        Sample sample = new Sample(0);
        int pictured = 0;
        for (Recipe recipe : Sample.all()) {
            if (recipe.image.length() == 0 || recipe.image.equals("sample:missing")) continue;
            byte[] bytes = sample.image(recipe.image);
            check.ok(recipe.title + " picture", Web.isImage(bytes) && bytes.length < 40 * 1024);
            pictured++;
        }
        check.same("pictured samples", 13, pictured);
        check.same("hits carry pictures", "sample:curry", sample.search("coconut", 0).hits.get(0).image);
        check.fails("missing picture", "isn't there", () -> sample.image("sample:missing"));
        check.fails("no climbing out", "isn't there", () -> sample.image("sample:../Sample"));
        check.same("variation keeps picture", "sample:lasagne", sample.recipe("sample:v1").image);
        for (String idea : new String[] {"chicken", "pasta", "baking", "soup", "eggs", "vegetarian"}) {
            check.ok("idea " + idea + " finds recipes", sample.search(idea, 0).hits.size() >= 1);
        }
    }

    // ---- The samples ----------------------------------------------------------

    private static Failure.Kind searchKind(Source source, String query) throws InterruptedException {
        try {
            source.search(query, 0);
            return null;
        } catch (Failure e) {
            return e.kind;
        } catch (java.io.IOException e) {
            return null;
        }
    }

    private static void sample(Check check) throws Exception {
        Sample sample = new Sample(0);
        check.ok("fifteen recipes", Sample.all().size() == 15);
        for (Recipe recipe : Sample.all()) {
            check.ok(recipe.title + " complete", recipe.ingredients.size() > 0 && recipe.steps.size() > 0
                && recipe.id.startsWith("sample:") && recipe.time.length() > 0);
            check.same(recipe.title + " opens", recipe.title, sample.recipe(recipe.id).title);
        }
        Results chicken = sample.search("chicken", 0);
        check.ok("chicken found", chicken.hits.size() >= 2 && !chicken.more);
        check.same("best rated first", "Weeknight Chicken Curry", chicken.hits.get(0).title);
        check.ok("by ingredient", sample.search("coconut", 0).hits.size() == 1);
        check.ok("accents folded", sample.search("CR\u00c8ME", 0).hits.isEmpty());
        check.ok("nothing", sample.search("nothing", 0).hits.isEmpty());
        check.same("all, page 1", Sample.PAGE, sample.search("all", 0).hits.size());
        Results allLast = sample.search("all", 1);
        check.same("all, page 2", 15 - Sample.PAGE, allLast.hits.size());
        check.ok("all ends", !allLast.more);
        check.ok("small is not all", !sample.search("small", 0).more);
        int seen = 0;
        for (int page = 0; ; page++) {
            Results r = sample.search("many", page);
            seen += r.hits.size();
            if (!r.more) break;
        }
        check.same("many pages", Sample.MANY, seen);
        check.same("variation opens", "Classic Beef Lasagne (variation 2)", sample.recipe("sample:v1").title);
        check.same("offline", Failure.Kind.NETWORK, searchKind(sample, "offline curry"));
        check.same("blocked", Failure.Kind.BLOCKED, searchKind(sample, "blocked"));
        check.same("down", Failure.Kind.UNAVAILABLE, searchKind(sample, "down"));
        check.same("garbled", Failure.Kind.UNREADABLE, searchKind(sample, "garbled"));
        check.ok("flaky first page", sample.search("flaky", 0).more);
        check.fails("flaky second page", "No network", () -> sample.search("flaky", 1));
        check.same("souffle listed", "sample:gone", sample.search("souffle", 0).hits.get(0).id);
        check.fails("souffle gone", "isn't there", () -> sample.recipe("sample:gone"));
        check.fails("variation out of range", "isn't there", () -> sample.recipe("sample:v99"));
        Recipe cookies = sample.recipe("sample:cookies");
        check.same("cookies have no servings", 0, cookies.serves);
        check.same("cookies make", "Makes 24 cookies", cookies.yield);
        check.same("through Sources", "Sample", Sources.sample().name());
        check.same("standard is NYT Cooking", "NYT Cooking", Sources.standard("https://r.example/recipes", "0123456789abcdef").name());
    }
}
