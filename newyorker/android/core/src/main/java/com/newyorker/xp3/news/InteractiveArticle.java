package com.newyorker.xp3.news;

import com.newyorker.xp3.html.Node;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

/** Reads the prose of the site's interactive slideshow features from their rendered HTML. */
final class InteractiveArticle {
    private static final String LOCKUP = "header.interactives.slideshow.lockup.";
    private static final String ACCREDITATION = "header.text.accreditation.";
    private static final String SLIDESHOW_TEXT = "callout.slideshow.desktop.continuous.text";
    private static final String COLLAGE = "callout.collage._root";
    private static final String COLLAGE_TEXT = "callout.collage.srOnly";
    private static final String BODY = "body.body._root";

    private InteractiveArticle() {}

    static Article parse(String url, Node root, int imageWidth) {
        Node app = root.first(n -> n.is("main") && n.attr("id").equals("int-app"));
        if (app == null) return null;
        Node theme = component(app, "body.theme");
        if (theme == null) return null;
        Node header = component(theme, LOCKUP + "_root");
        if (header == null) return null;
        Node hed = header.first(n -> n.is("h1"));
        if (hed == null) return null;
        // The title is laid out in separate spans; the accessibility label has it in reading order.
        String headline = hed.attr("aria-label").trim();
        if (headline.isEmpty()) headline = hed.text();
        if (headline.isEmpty()) return null;

        List<Block> blocks = new ArrayList<Block>();
        for (Node part : theme.all(n -> {
            String name = n.attr("data-component");
            return name.equals(SLIDESHOW_TEXT) || name.equals(COLLAGE) || name.equals(BODY);
        })) {
            if (part.attr("data-component").equals(COLLAGE)) {
                // Collages repeat the text in animated layers; take the screen-reader copy once.
                Set<String> seen = new HashSet<String>();
                for (Node text : part.all(n -> n.attr("data-component").equals(COLLAGE_TEXT))) {
                    if (seen.add(text.text())) Blocks.read(text, blocks, imageWidth);
                }
            } else if (component(part, "customCallouts.tw-credit-block") == null) {
                Blocks.read(part, blocks, imageWidth);
            }
        }
        return new Article(url, text(header, LOCKUP + "rubric"), headline, text(header, ACCREDITATION + "dek"),
            text(header, ACCREDITATION + "byline._root"), text(header, ACCREDITATION + "timestamp"), "", "", blocks);
    }

    private static Node component(Node from, String name) {
        return from.first(n -> n.attr("data-component").equals(name));
    }

    private static String text(Node from, String name) {
        Node node = component(from, name);
        return node == null ? "" : node.text();
    }
}
