package com.newyorker.xp3.news;

import com.newyorker.xp3.html.Html;
import com.newyorker.xp3.html.Node;
import com.xp3.common.Json;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * A page of stories in sections: the front page ("Today's Mix", "The Lede",
 * "The Critics"...) or an issue ("Reporting & Essays", "Fiction"...).
 *
 * Both are read the same way. Walking the page in order, a section's title
 * starts a section and every story card after it belongs to it, until the
 * next title. A card is an element whose class is "smart-item" (the front
 * page) or "summary-item" (the issue and the section fronts); inside it the
 * headline, dek, rubric and byline each carry a class of their own. The
 * homepage spotlight is a self-contained section with a custom lead above
 * its regular cards. Non-articles, duplicates and empty sections are left out.
 */
public final class Feed {

    public static final class Section {
        /** "" for the stories above the first title, the front page's lead. */
        public final String title;
        public final List<Story> stories;

        public Section(String title, List<Story> stories) {
            this.title = title;
            this.stories = stories;
        }
    }

    /** What the page says it is, for an issue its date; may be "". */
    public final String title;
    public final List<Section> sections;

    public Feed(String title, List<Section> sections) {
        this.title = Story.orEmpty(title);
        this.sections = sections;
    }

    public boolean isEmpty() {
        return sections.isEmpty();
    }

    /** Pictures are asked for at `imageWidth` pixels. */
    public static Feed parse(String html, int imageWidth) {
        Node root = Html.parse(html);
        List<Section> sections = new ArrayList<Section>();
        Set<String> seen = new HashSet<String>();
        String current = "";
        List<Story> stories = new ArrayList<Story>();
        for (Node node : root.all(n -> isSectionTitle(n) || isCard(n) || isSpotlight(n))) {
            if (isSpotlight(node)) {
                end(sections, current, stories);
                readSpotlight(node, imageWidth, sections, seen);
                current = "";
                stories = new ArrayList<Story>();
            } else if (isSectionTitle(node)) {
                end(sections, current, stories);
                current = node.text();
                stories = new ArrayList<Story>();
            } else {
                add(stories, seen, story(node, imageWidth));
            }
        }
        end(sections, current, stories);
        for (Section section : sections) {
            for (Story story : section.stories) {
                String issue = Site.issueDate(story.url);
                if (issue != null) return new Feed(issue, sections);
            }
        }
        return new Feed("", sections);
    }

    private static boolean isCard(Node node) {
        return node.hasClass("smart-item") || node.hasClass("summary-item");
    }

    private static boolean isSpotlight(Node node) {
        return node.is("section") && node.classStartsWith("SpotlightSummaryGrid-");
    }

    private static void readSpotlight(Node spotlight, int imageWidth, List<Section> sections, Set<String> seen) {
        Node title = spotlight.first(Feed::isSectionTitle);
        List<Story> stories = new ArrayList<Story>();
        add(stories, seen, spotlightFeature(spotlight, imageWidth));
        for (Node card : spotlight.all(Feed::isCard)) add(stories, seen, story(card, imageWidth));
        end(sections, title == null ? "" : title.text(), stories);
    }

    private static Story spotlightFeature(Node spotlight, int imageWidth) {
        Node cover = spotlight.first(n -> n.classStartsWith("SpotlightMainFeatureCover-"));
        if (cover == null) return null;
        Node hed = cover.first(n -> n.attr("data-testid").equals("SpotlightMainFeatureHeader"));
        Node link = hed == null ? null : hed.first(n -> n.is("a"));
        if (link == null) return null;
        String url = Site.article(link.attr("href"));
        String headline = hed.text();
        if (url == null || headline.isEmpty()) return null;
        Node excerpt = spotlight.first(n -> n.attr("data-testid").equals("SpotlightMainFeatureContent"));
        return new Story(url, "", headline, excerpt == null ? "" : excerpt.text(), byline(cover), image(cover, imageWidth));
    }

    private static void add(List<Story> stories, Set<String> seen, Story story) {
        if (story != null && seen.add(story.url)) stories.add(story);
    }

    private static void end(List<Section> sections, String title, List<Story> stories) {
        if (!stories.isEmpty()) sections.add(new Section(title, stories));
    }

    private static boolean isSectionTitle(Node node) {
        return node.is("h2")
            && (node.hasClass("smart-container__header__hed") || node.classStartsWith("SectionTitleHed"));
    }

    static Story story(Node card, int imageWidth) {
        Node link = card.first(node -> node.is("a") && node.classEndsWith("__hed-link"));
        if (link == null) link = card.first(node -> node.is("a") && Site.article(node.attr("href")) != null);
        if (link == null) return null;
        String url = Site.article(link.attr("href"));
        if (url == null) return null;
        Node hed = card.first(node -> node.classEndsWith("__hed") || node.attr("data-testid").equals("SummaryItemHed"));
        String headline = hed != null ? hed.text() : link.text();
        if (headline.isEmpty()) return null;
        Node dek = card.first(node -> node.classEndsWith("__dek"));
        Node rubric = card.first(node -> node.hasClass("rubric__name"));
        return new Story(url, rubric == null ? "" : rubric.text(), headline, dek == null ? "" : dek.text(),
            byline(card), image(card, imageWidth));
    }

    private static String image(Node card, int imageWidth) {
        Node image = card.first(node -> node.is("img") && Site.picture(node.attr("src"), imageWidth) != null);
        return image == null ? "" : Site.picture(image.attr("src"), imageWidth);
    }

    /**
     * "By A", "By A and B", "By A, B, and C", from the names under a byline
     * (each of which may carry its own "By ").
     */
    static String byline(Node within) {
        List<Node> names = within.all(node -> node.hasClass("byline__name"));
        List<String> people = new ArrayList<String>();
        for (Node name : names) {
            // Names may carry the site's own joining: "By A,", "B,", "and C".
            String text = name.text();
            if (text.startsWith("By ")) text = text.substring(3).trim();
            if (text.startsWith("and ")) text = text.substring(4).trim();
            while (text.endsWith(",")) text = text.substring(0, text.length() - 1).trim();
            if (!text.isEmpty() && !people.contains(text)) people.add(text);
        }
        if (people.isEmpty()) return "";
        StringBuilder out = new StringBuilder("By ");
        for (int i = 0; i < people.size(); i++) {
            if (i > 0) out.append(people.size() == 2 ? " and " : i == people.size() - 1 ? ", and " : ", ");
            out.append(people.get(i));
        }
        return out.toString();
    }

    public String toJson() {
        List<Object> list = new ArrayList<Object>();
        for (Section section : sections) {
            List<Object> stories = new ArrayList<Object>();
            for (Story story : section.stories) stories.add(story.toJson());
            list.add(Json.map("title", section.title, "stories", stories));
        }
        return Json.write(Json.map("title", title, "sections", list));
    }

    public static Feed fromJson(String text) {
        Map<String, Object> json = Json.object(Json.parse(text));
        List<Section> sections = new ArrayList<Section>();
        for (Object each : Json.children(json, "sections")) {
            Map<String, Object> section = Json.object(each);
            List<Story> stories = new ArrayList<Story>();
            for (Object story : Json.children(section, "stories")) stories.add(Story.fromJson(Json.object(story)));
            sections.add(new Section(Story.orEmpty(Json.text(section, "title")), stories));
        }
        return new Feed(Json.text(json, "title"), sections);
    }
}
