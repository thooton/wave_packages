package com.newyorker.xp3.news;

import com.newyorker.xp3.html.Node;

import java.net.URI;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** The interactive slideshow template, flattened into stills and prose for the keypad reader. */
final class InteractiveArticle {
    private static final String LOCKUP = "header.interactives.slideshow.lockup.";
    private static final String ACCREDITATION = "header.text.accreditation.";
    private static final String SLIDESHOW = "callout.slideshow._root";
    private static final String CONTINUOUS = "callout.slideshow.desktop.continuous.text";
    private static final String SLIDE = "callout.slideshow.desktop.slide._root";
    private static final String SLIDE_IMAGE = "callout.image.slideshow";
    private static final String SLIDE_TEXT = "callout.slideshow.text._root";
    private static final String SLIDE_CAPTION = "callout.slideshow.caption._root";
    private static final String COLLAGE = "callout.collage._root";
    private static final String COLLAGE_TEXT = "callout.collage.srOnly";
    private static final String COLLAGE_IMAGE = "callout.collage.image";
    private static final String BODY = "body.body._root";
    private static final String MEDIA = "https://media.newyorker.com";
    private static final Pattern MEDIA_ID = Pattern.compile("/photos/([a-f0-9]{24})/master(?:/.*)?");
    private static final Pattern ASSET_ID = Pattern.compile("[a-f0-9]{24}");
    private final int width;
    private final List<Block> blocks = new ArrayList<Block>();
    private String lead = "";
    private String leadCaption = "";

    private InteractiveArticle(int width) {
        this.width = width;
    }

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

        InteractiveArticle reading = new InteractiveArticle(imageWidth);
        reading.read(theme);
        return new Article(url, text(header, LOCKUP + "rubric"), headline, text(header, ACCREDITATION + "dek"),
            text(header, ACCREDITATION + "byline._root"), text(header, ACCREDITATION + "timestamp"),
            reading.lead, reading.leadCaption, reading.blocks, true);
    }

    private void read(Node theme) {
        for (Node part : theme.all(n -> {
            String name = name(n);
            return name.equals(SLIDESHOW) || name.equals(CONTINUOUS) || name.equals(COLLAGE) || name.equals(BODY)
                || name.startsWith("collections.") || name.equals("customCallouts.tw-credit-block");
        })) {
            String name = name(part);
            if (name.equals(SLIDESHOW)) slides(part);
            else if (name.equals(COLLAGE)) collage(part);
            else if (name.equals(CONTINUOUS) || name.equals(BODY) && component(part, "customCallouts.tw-credit-block") == null) {
                Blocks.read(part, blocks, width);
            }
        }
    }

    private void slides(Node slideshow) {
        // In the continuous layout a single text band accompanies the introductory photos.
        Node continuous = component(slideshow, CONTINUOUS);
        if (continuous != null) Blocks.read(continuous, blocks, width);
        Set<String> shown = new HashSet<String>();
        for (Node slide : slideshow.all(n -> name(n).equals(SLIDE))) {
            String key = slide.attr("data-slideshow-slide");
            if (key.startsWith("autoplay:")) continue; // Title decoration, not a second set of story slides.
            String url = slidePicture(slide);
            if (url != null && shown.add(imageKey(url))) {
                String caption = text(slide, SLIDE_CAPTION);
                if (key.startsWith("header:") && lead.isEmpty()) {
                    lead = url;
                    leadCaption = caption;
                } else {
                    picture(url, caption);
                }
            }
            // Some slides revisit an image but add a new paragraph; only the image is deduplicated.
            Node prose = component(slide, SLIDE_TEXT);
            if (prose != null) Blocks.read(prose, blocks, width);
        }
    }

    private void collage(Node collage) {
        // Collages repeat the words in animated layers; take the screen-reader copy once.
        Set<String> seen = new HashSet<String>();
        for (Node prose : collage.all(n -> name(n).equals(COLLAGE_TEXT))) {
            if (seen.add(prose.text())) Blocks.read(prose, blocks, width);
        }
        Set<String> shown = new HashSet<String>();
        for (Node img : collage.all(n -> n.is("img") && name(n).equals(COLLAGE_IMAGE))) {
            String url = ArticleImages.url(img, width);
            if (url == null) {
                // The CDN photos on the collage wall are loaded lazily by the site. The public
                // markup carries their media IDs, sometimes suffixed to distinguish reused layers.
                String id = img.attr("data-collage-image").split("-", 2)[0];
                if (ASSET_ID.matcher(id).matches()) url = Site.picture(MEDIA + "/photos/" + id + "/master", width);
            }
            if (url != null && shown.add(imageKey(url))) picture(url, "");
        }
    }

    private String slidePicture(Node slide) {
        Node img = slide.first(n -> n.is("img") && name(n).equals(SLIDE_IMAGE));
        if (img == null) return null;
        Node parent = img.parent();
        return ArticleImages.url(parent != null && parent.is("picture") ? parent : img, width);
    }

    /** Use the media ID so responsive crops and a repeated asset count as one still. */
    private static String imageKey(String url) {
        Matcher matcher = MEDIA_ID.matcher(URI.create(url).getPath());
        return matcher.matches() ? matcher.group(1) : url;
    }

    private void picture(String url, String caption) {
        blocks.add(new Block(Block.PICTURE, Collections.emptyList(), false, url, caption));
    }

    private static String name(Node node) {
        return node.attr("data-component");
    }

    private static Node component(Node from, String name) {
        return from.first(n -> name(n).equals(name));
    }

    private static String text(Node from, String name) {
        Node node = component(from, name);
        return node == null ? "" : node.text();
    }
}
