package com.recipes.xp3;

import com.xp3.common.Json;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * A recipe read from a page's schema.org JSON-LD: the
 * {@code <script type="application/ld+json">} block search engines read,
 * which nearly every recipe site has, in the same shape whatever the site
 * looks like. So a source needs its own code only for its search; the
 * recipe page is read here.
 *
 * Forgiving where sites differ: the Recipe may be the block itself, in a
 * list, in an {@code @graph}, or under another node; its type a string or a
 * list; numbers may come as strings; instructions as one string, a list of
 * strings, HowToSteps, or HowToSections of them; text may carry HTML tags
 * and entities, sometimes encoded twice.
 */
public final class JsonLd {

    private JsonLd() {}

    private static final Pattern SCRIPT = Pattern.compile(
        "<script[^>]*type\\s*=\\s*[\"']?application/ld\\+json[\"']?[^>]*>(.*?)</script\\s*>",
        Pattern.CASE_INSENSITIVE | Pattern.DOTALL);

    /** The page's first Recipe, as a Recipe with this id, source and page; null when the page has none. */
    public static Recipe recipe(String html, String id, String source, String url) {
        Recipe.Builder b = builder(find(html), id, source, url);
        return b == null ? null : build(b);
    }

    /**
     * The first Recipe in JSON-LD that is already parsed (a block, a list of
     * blocks, an {@code @graph}), as a Builder the caller may still change;
     * null when there is none.
     */
    public static Recipe.Builder parsed(Object blocks, String id, String source, String url) {
        return builder(search(blocks, 0), id, source, url);
    }

    /** The builder made into a Recipe, or null if it can't be one. */
    public static Recipe build(Recipe.Builder b) {
        try {
            return b.build();
        } catch (IllegalArgumentException e) {
            return null;
        }
    }

    private static Recipe.Builder builder(Map<String, Object> node, String id, String source, String url) {
        if (node == null) return null;
        String title = plain(text(node.get("name")));
        if (title.length() == 0) title = plain(text(node.get("headline")));
        if (title.length() == 0) return null;
        Recipe.Builder b = new Recipe.Builder(id, title, source);
        b.url = node.get("url") instanceof String && ((String) node.get("url")).startsWith("https://")
            ? (String) node.get("url") : url;
        b.author = plain(names(node.get("author")));
        String picture = imageUrl(node.get("image"), 0);
        if (picture.length() > 0) b.image = id.substring(0, Math.max(0, id.indexOf(':'))) + ":" + picture;
        b.description = plain(text(node.get("description")));
        yieldOf(node.get("recipeYield"), b);
        int minutes = minutes(node.get("totalTime"));
        if (minutes <= 0) minutes = Math.max(0, minutes(node.get("prepTime"))) + Math.max(0, minutes(node.get("cookTime")));
        b.time = duration(minutes);
        Object rating = node.get("aggregateRating");
        if (rating instanceof Map) {
            Map<String, Object> r = Json.object(rating);
            b.rating = number(r.get("ratingValue"));
            double best = number(r.get("bestRating"));
            if (best > 0 && best != 5) b.rating = b.rating * 5 / best;
            double count = number(r.get("ratingCount"));
            if (!(count > 0)) count = number(r.get("reviewCount"));
            b.ratings = count > 0 && count < Integer.MAX_VALUE ? (int) count : 0;
        }
        Object ingredients = node.containsKey("recipeIngredient") ? node.get("recipeIngredient") : node.get("ingredients");
        for (Object item : asList(ingredients)) {
            String line = tidy(plain(text(item)));
            if (line.length() > 0) b.ingredients.add(line);
        }
        steps(node.get("recipeInstructions"), b.steps, 0);
        return b;
    }

    // ---- Finding the Recipe -------------------------------------------------

    /** The first node typed Recipe in any of the page's JSON-LD blocks, or null. */
    static Map<String, Object> find(String html) {
        Matcher m = SCRIPT.matcher(html);
        while (m.find()) {
            Object parsed = parse(m.group(1));
            if (parsed == null) continue;
            Map<String, Object> found = search(parsed, 0);
            if (found != null) return found;
        }
        return null;
    }

    /**
     * A block as JSON, or null. Raw control characters (a line break inside
     * a string, which strict JSON refuses) become spaces, and an HTML comment
     * or CDATA wrapper goes.
     */
    static Object parse(String block) {
        String text = block.trim();
        text = text.replaceFirst("^<!--", "").replaceFirst("-->$", "");
        text = text.replaceFirst("^//\\s*<!\\[CDATA\\[", "").replaceFirst("//\\s*\\]\\]>$", "");
        text = text.replaceAll("[\\u0000-\\u001f]", " ").trim();
        try {
            return Json.parse(text);
        } catch (RuntimeException e) {
            return null;
        }
    }

    private static Map<String, Object> search(Object node, int depth) {
        if (depth > 8) return null;
        if (node instanceof List) {
            for (Object item : Json.array(node)) {
                Map<String, Object> found = search(item, depth + 1);
                if (found != null) return found;
            }
            return null;
        }
        if (!(node instanceof Map)) return null;
        Map<String, Object> map = Json.object(node);
        if (isRecipe(map.get("@type"))) return map;
        for (Object value : map.values()) {
            if (!(value instanceof Map) && !(value instanceof List)) continue;
            Map<String, Object> found = search(value, depth + 1);
            if (found != null) return found;
        }
        return null;
    }

    private static boolean isRecipe(Object type) {
        if (type instanceof String) {
            String t = ((String) type).trim();
            return t.equalsIgnoreCase("Recipe") || t.endsWith("/Recipe");
        }
        if (type instanceof List) {
            for (Object item : Json.array(type)) if (isRecipe(item)) return true;
        }
        return false;
    }

    // ---- Fields -------------------------------------------------------------

    private static final Pattern DECIMAL_LEAD = Pattern.compile("^(\\d*\\.\\d+)(?![\\d.,/])");

    /**
     * An ingredient's leading amount as a cook writes it. Some sites store
     * amounts as numbers and write them out raw ("0.33333334326744 cup
     * sugar", "1.5 teaspoons"), which is no way to read a recipe: an amount
     * within a hair of a common fraction becomes it ("⅓ cup", "1½
     * teaspoons"), and any other long decimal is cut to two places. Short
     * decimals that aren't fractions ("1.2 l") stay as they are.
     */
    static String tidy(String line) {
        Matcher m = DECIMAL_LEAD.matcher(line);
        if (!m.find()) return line;
        String written = m.group(1);
        double value;
        try {
            value = Double.parseDouble(written);
        } catch (NumberFormatException e) {
            return line;
        }
        if (!(value > 0) || value >= 20) return line;
        String nice = Quantity.fraction(value);
        String amount = written;
        if (Math.abs(Quantity.parse(nice) - value) < 0.01) amount = nice;
        else if (written.length() - written.indexOf('.') - 1 > 2) amount = Quantity.decimal(value, 2);
        return amount + line.substring(m.end());
    }

    private static List<Object> asList(Object value) {
        if (value instanceof List) return Json.array(value);
        List<Object> one = new ArrayList<Object>();
        if (value != null) one.add(value);
        return one;
    }

    /** A string, a number written out, or a node's name or text; "" otherwise. */
    static String text(Object value) {
        if (value instanceof String) return (String) value;
        if (value instanceof Number) {
            double d = ((Number) value).doubleValue();
            return d == Math.rint(d) ? Long.toString((long) d) : value.toString();
        }
        if (value instanceof Map) {
            Map<String, Object> map = Json.object(value);
            if (map.get("text") instanceof String) return (String) map.get("text");
            if (map.get("name") instanceof String) return (String) map.get("name");
            if (map.get("@value") instanceof String) return (String) map.get("@value");
        }
        return "";
    }

    /**
     * The first https picture: the image may be an address, an ImageObject
     * with a url (or contentUrl), or a list of either.
     */
    static String imageUrl(Object value, int depth) {
        if (value == null || depth > 3) return "";
        if (value instanceof String) {
            String url = ((String) value).trim();
            return url.startsWith("https://") && url.indexOf(' ') < 0 ? url : "";
        }
        if (value instanceof List) {
            for (Object item : Json.array(value)) {
                String url = imageUrl(item, depth + 1);
                if (url.length() > 0) return url;
            }
            return "";
        }
        if (value instanceof Map) {
            Map<String, Object> map = Json.object(value);
            String url = imageUrl(map.get("url"), depth + 1);
            return url.length() > 0 ? url : imageUrl(map.get("contentUrl"), depth + 1);
        }
        return "";
    }

    /** The author: a name, a Person or Organization, or a list of them joined by commas. */
    private static String names(Object value) {
        StringBuilder out = new StringBuilder();
        for (Object item : asList(value)) {
            String name = text(item).trim();
            if (name.length() == 0) continue;
            if (out.length() > 0) out.append(", ");
            out.append(name);
            if (out.length() > 120) break;
        }
        return out.toString();
    }

    static double number(Object value) {
        if (value instanceof Number) return ((Number) value).doubleValue();
        if (value instanceof String) {
            Matcher m = Pattern.compile("\\d+(?:[.,]\\d+)?").matcher(((String) value).replace(",", ""));
            if (m.find()) {
                try {
                    return Double.parseDouble(m.group());
                } catch (NumberFormatException ignored) {
                    return 0;
                }
            }
        }
        return 0;
    }

    private static final Pattern SERVINGS = Pattern.compile(
        "^(?:serves|servings?|makes|yield|yields)?\\s*:?\\s*(\\d{1,3})(?:\\s*(?:-|\u2013|to)\\s*\\d{1,3})?\\s*(?:servings?|serves|people|persons|portions?)?\\s*$",
        Pattern.CASE_INSENSITIVE);
    private static final Pattern SERVING_WORD = Pattern.compile("serv|people|person|portion", Pattern.CASE_INSENSITIVE);

    /**
     * recipeYield as servings or as what it makes. A bare number, or one
     * with a servings word ("6 servings", "Serves 4-6"), is servings; a
     * number of something else ("24 cookies", "1 loaf") is what it makes,
     * and wins over a bare number given beside it, since that number is
     * then the count of cookies.
     */
    static void yieldOf(Object value, Recipe.Builder b) {
        int serves = 0;
        String makes = "";
        boolean bareOnly = true;
        for (Object item : asList(value)) {
            String text = plain(text(item));
            if (text.length() == 0) continue;
            Matcher m = SERVINGS.matcher(text);
            boolean worded = SERVING_WORD.matcher(text).find();
            if (m.matches()) {
                int n = Integer.parseInt(m.group(1));
                if (serves == 0 || worded) serves = n;
                if (worded) bareOnly = false;
            } else if (worded) {
                Matcher n = Pattern.compile("(\\d{1,3})").matcher(text);
                if (n.find()) serves = Integer.parseInt(n.group(1));
                bareOnly = false;
            } else if (makes.length() == 0) {
                makes = text;
            }
        }
        if (makes.length() > 0 && bareOnly) {
            b.serves = 0;
            b.yield = makes.matches("(?i)^(makes|yields?)\\b.*") ? makes : "Makes " + makes;
        } else {
            b.serves = serves;
            b.yield = "";
        }
    }

    private static final Pattern DURATION = Pattern.compile(
        "^P(?:(\\d+)D)?(?:T(?:(\\d+(?:\\.\\d+)?)H)?(?:(\\d+(?:\\.\\d+)?)M)?(?:(\\d+(?:\\.\\d+)?)S)?)?$",
        Pattern.CASE_INSENSITIVE);

    /** An ISO 8601 duration ("PT1H10M", "P0DT0H40M", "PT90M") in whole minutes; 0 when absent or unreadable. */
    static int minutes(Object value) {
        if (!(value instanceof String)) return 0;
        Matcher m = DURATION.matcher(((String) value).trim());
        if (!m.matches()) return 0;
        double total = 0;
        if (m.group(1) != null) total += Double.parseDouble(m.group(1)) * 1440;
        if (m.group(2) != null) total += Double.parseDouble(m.group(2)) * 60;
        if (m.group(3) != null) total += Double.parseDouble(m.group(3));
        if (m.group(4) != null) total += Double.parseDouble(m.group(4)) / 60;
        if (total > 60 * 24 * 60) return 0;
        return (int) Math.round(total);
    }

    /** "40 min", "1 hr", "1 hr 10 min", "2 days 3 hr"; "" for 0. */
    static String duration(int minutes) {
        if (minutes <= 0) return "";
        if (minutes < 60) return minutes + " min";
        if (minutes >= 48 * 60) {
            int days = minutes / 1440;
            int hours = (minutes % 1440 + 30) / 60;
            return days + " days" + (hours > 0 ? " " + hours + " hr" : "");
        }
        int hours = minutes / 60;
        int rest = minutes % 60;
        return hours + " hr" + (rest > 0 ? " " + rest + " min" : "");
    }

    /** Instructions in any of their shapes, flattened to steps in order. */
    static void steps(Object node, List<String> out, int depth) {
        if (node == null || depth > 6) return;
        if (node instanceof List) {
            for (Object item : Json.array(node)) steps(item, out, depth + 1);
            return;
        }
        if (node instanceof Map) {
            Map<String, Object> map = Json.object(node);
            Object items = map.get("itemListElement");
            if (items != null) {
                steps(items, out, depth + 1);
                return;
            }
            String text = map.get("text") instanceof String ? (String) map.get("text") : text(map.get("name"));
            if (text.length() == 0 && map.get("description") instanceof String) text = (String) map.get("description");
            addLines(text, out);
            return;
        }
        addLines(text(node), out);
    }

    private static void addLines(String html, List<String> out) {
        for (String line : plainLines(html)) out.add(line);
    }

    // ---- HTML in the text ---------------------------------------------------

    private static final Pattern BREAK = Pattern.compile("<\\s*(?:br\\s*/?|/p|/li|/div|/h\\d)\\s*>", Pattern.CASE_INSENSITIVE);
    private static final Pattern TAG = Pattern.compile("<[^>]{0,500}>");
    private static final Pattern ENTITY = Pattern.compile("&(#\\d{1,7}|#[xX][0-9a-fA-F]{1,6}|[a-zA-Z][a-zA-Z0-9]{1,8});");

    /** Text without tags or entities, as one line. */
    static String plain(String html) {
        if (html == null) return "";
        String text = TAG.matcher(BREAK.matcher(html).replaceAll(" ")).replaceAll(" ");
        return Recipe.oneLine(entities(entities(text)));
    }

    /** Text without tags or entities, one string per line it breaks into, blank ones dropped. */
    static List<String> plainLines(String html) {
        List<String> out = new ArrayList<String>();
        if (html == null) return out;
        String text = TAG.matcher(BREAK.matcher(html).replaceAll("\n")).replaceAll(" ");
        text = entities(entities(text));
        for (String raw : text.split("\r\n|\r|\n")) {
            String line = Recipe.oneLine(raw);
            if (line.length() > 0) out.add(line);
        }
        return out;
    }

    private static final Map<String, String> NAMED = new HashMap<String, String>();
    static {
        String[] pairs = {
            "amp", "&", "lt", "<", "gt", ">", "quot", "\"", "apos", "'", "nbsp", " ",
            "ndash", "\u2013", "mdash", "\u2014", "hellip", "\u2026", "lsquo", "\u2018", "rsquo", "\u2019",
            "ldquo", "\u201c", "rdquo", "\u201d", "deg", "\u00b0", "frac12", "\u00bd", "frac14", "\u00bc",
            "frac34", "\u00be", "frac13", "\u2153", "frac23", "\u2154", "times", "\u00d7", "eacute", "\u00e9",
            "egrave", "\u00e8", "agrave", "\u00e0", "ntilde", "\u00f1", "ccedil", "\u00e7", "uuml", "\u00fc",
            "ouml", "\u00f6", "auml", "\u00e4", "iuml", "\u00ef", "ecirc", "\u00ea", "reg", "\u00ae",
            "copy", "\u00a9", "trade", "\u2122", "frasl", "\u2044", "middot", "\u00b7", "bull", "\u2022",
        };
        for (int i = 0; i < pairs.length; i += 2) NAMED.put(pairs[i], pairs[i + 1]);
    }

    static String entities(String text) {
        if (text.indexOf('&') < 0) return text;
        Matcher m = ENTITY.matcher(text);
        StringBuffer out = new StringBuffer();
        while (m.find()) {
            String name = m.group(1);
            String value = null;
            try {
                if (name.startsWith("#x") || name.startsWith("#X")) value = codePoint(Integer.parseInt(name.substring(2), 16));
                else if (name.startsWith("#")) value = codePoint(Integer.parseInt(name.substring(1)));
                else {
                    value = NAMED.get(name);
                    if (value == null) value = NAMED.get(name.toLowerCase(Locale.ROOT));
                }
            } catch (NumberFormatException ignored) {
                value = null;
            }
            m.appendReplacement(out, Matcher.quoteReplacement(value != null ? value : m.group()));
        }
        m.appendTail(out);
        return out.toString();
    }

    private static String codePoint(int value) {
        if (value <= 0 || value > 0x10FFFF || (value >= 0xD800 && value <= 0xDFFF)) return "";
        return new String(Character.toChars(value));
    }
}
