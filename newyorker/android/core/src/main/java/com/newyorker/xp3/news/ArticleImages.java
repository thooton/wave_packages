package com.newyorker.xp3.news;

import com.newyorker.xp3.html.Node;

import java.net.URI;
import java.util.Locale;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** A rendition the XP3800 can load, chosen from the picture's mobile markup. */
final class ArticleImages {

    private static final Pattern MEDIA_WIDTH = Pattern.compile("\\((min|max)-width:\\s*(\\d+)px\\)");
    private static final int VIEWPORT = 240;

    private ArticleImages() {}

    /** An img, a picture (which may have only sources), or its enclosing figure. */
    static String url(Node node, int width) {
        if (node.is("picture")) return picture(node, width);
        if (node.is("img")) return image(node, width);
        for (Node each : node.all(n -> n.is("picture") || n.is("img"))) {
            String url = url(each, width);
            if (url != null) return url;
        }
        return null;
    }

    private static String picture(Node node, int width) {
        for (Node source : node.children()) {
            if (!source.is("source") || !mobile(source.attr("media"))) continue;
            String type = source.attr("type").trim().toLowerCase(Locale.US);
            // In particular, API 27 cannot decode AVIF.
            if (!type.isEmpty() && !type.equals("image/jpeg") && !type.equals("image/png")
                && !type.equals("image/webp") && !type.equals("image/gif")) continue;
            String url = sources(source, width);
            if (url != null) return url;
        }
        Node fallback = node.first(n -> n.is("img"));
        return fallback == null ? null : image(fallback, width);
    }

    private static boolean mobile(String media) {
        if (media.isEmpty()) return true;
        Matcher matcher = MEDIA_WIDTH.matcher(media);
        if (!matcher.matches()) return false;
        try {
            int limit = Integer.parseInt(matcher.group(2));
            return matcher.group(1).equals("min") ? VIEWPORT >= limit : VIEWPORT <= limit;
        } catch (NumberFormatException e) {
            return false;
        }
    }

    private static String image(Node node, int width) {
        String url = sources(node, width);
        if (url == null) url = rendition(node.attr("data-src"), width);
        if (url == null) url = rendition(node.attr("src"), width);
        return url;
    }

    private static String sources(Node node, int width) {
        String url = srcset(node.attr("data-srcset"), width);
        return url != null ? url : srcset(node.attr("srcset"), width);
    }

    /** A CDN URL can contain commas in its transforms; only trailing commas are separators. */
    private static String srcset(String set, int width) {
        int at = 0;
        while (at < set.length()) {
            char c = set.charAt(at);
            if (c == ',' || Character.isWhitespace(c)) {
                at++;
                continue;
            }
            int start = at++;
            while (at < set.length() && !Character.isWhitespace(set.charAt(at))) at++;
            int end = at;
            while (end > start && set.charAt(end - 1) == ',') end--;
            String url = rendition(set.substring(start, end), width);
            if (url != null) return url;
            if (end == at) {
                // Skip the descriptor (such as 240w), if there is one.
                while (at < set.length() && set.charAt(at) != ',') at++;
            }
        }
        return null;
    }

    private static String rendition(String src, int width) {
        String sized = Site.picture(src, width);
        if (sized == null) return null;
        try {
            URI uri = URI.create(sized);
            return "https".equals(uri.getScheme()) && "media.newyorker.com".equalsIgnoreCase(uri.getHost())
                && uri.getPort() == -1 && uri.getUserInfo() == null ? sized : null;
        } catch (IllegalArgumentException e) {
            return null;
        }
    }
}
