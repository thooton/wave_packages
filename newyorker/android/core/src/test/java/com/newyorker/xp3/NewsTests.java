package com.newyorker.xp3;

import com.newyorker.xp3.html.Html;
import com.newyorker.xp3.html.Node;
import com.newyorker.xp3.news.Article;
import com.newyorker.xp3.news.Block;
import com.newyorker.xp3.news.Feed;
import com.newyorker.xp3.news.Saved;
import com.newyorker.xp3.news.Site;
import com.newyorker.xp3.news.Story;
import com.xp3.common.Check;

import java.io.File;
import java.nio.file.Files;

final class NewsTests {

    private NewsTests() {}

    static void run(Check check) throws Exception {
        check.run("html", () -> html(check));
        check.run("site", () -> site(check));
        check.run("feed", () -> feed(check));
        check.run("fiction spotlight", () -> spotlight(check));
        check.run("article", () -> article(check));
        check.run("illustrated article", () -> illustratedArticle(check));
        check.run("responsive article panels", () -> responsivePanels(check));
        check.run("interactive article", () -> interactiveArticle(check));
        check.run("saved", () -> saved(check));
    }

    private static void html(Check check) {
        Node root = Html.parse("<!doctype html><html><head><title>x</title><script>if (a<b) {}</script></head>"
            + "<body><div class=\"a b\"><p>One &amp; <em>two</em>&#8212;three&nbsp;four<p>Five</div>"
            + "<svg><svg></svg><text>gone</text></svg><img src=x><br/>tail</span>&unknown; &#x2019;</body>");
        Node div = root.first(n -> n.hasClass("b"));
        check.ok("class", div != null && div.hasClass("a") && !div.hasClass("c"));
        check.same("paragraphs close each other", 2, div.all(n -> n.is("p")).size());
        check.same("entities", "One & two—three four", div.first(n -> n.is("p")).text());
        check.same("script, svg and head dropped", "One & two—three four Five tail&unknown; ’", root.text());
        check.ok("void element has no children", root.first(n -> n.is("img")).children().isEmpty());
        Node unclosed = Html.parse("<ul><li>a<li>b</ul><p>after");
        check.same("list items close each other", 2, unclosed.first(n -> n.is("ul")).children().size());
        check.same("attribute forms", "y", Html.parse("<a data-x=y href='z' hidden>").first(n -> n.is("a")).attr("data-x"));
        check.same("truncated page", "cut", Html.parse("<p>cut<a href=\"").text());
    }

    private static void site(Check check) {
        check.same("relative article", "https://www.newyorker.com/news/the-lede/a-story",
            Site.article("/news/the-lede/a-story/?utm=1#top"));
        check.same("absolute article", "https://www.newyorker.com/magazine/2026/10/26/a-piece",
            Site.article("https://www.newyorker.com/magazine/2026/10/26/a-piece"));
        check.same("section front", null, Site.article("/culture"));
        check.same("issue page", null, Site.article("/magazine/2026/10/26"));
        check.same("podcast", null, Site.article("/podcast/political-scene/an-episode"));
        check.same("puzzle", null, Site.article("/puzzles-and-games-dept/crossword/2026/10/20"));
        check.same("cartoon gallery", null, Site.article("/gallery/cartoons-from-the-november-2-2026-issue"));
        check.same("elsewhere", null, Site.article("https://example.com/news/a/b"));
        check.same("picture resized", "https://media.newyorker.com/photos/abc/4:3/w_320%2Cc_limit/x.jpg",
            Site.picture("https://media.newyorker.com/photos/abc/4:3/w_1600%2Cc_limit/x.jpg", 320));
        check.same("svg is no picture", null, Site.picture("/verso/static/logo.svg", 320));
        check.same("issue date", "October 5, 2026", Site.issueDate("https://www.newyorker.com/magazine/2026/10/05/x"));
    }

    private static final String FRONT =
        "<main><div class=\"smart-item\"><a class=\"Hed smart-item__hed-link\" href=\"/news/the-lede/lead-story\">"
        + "<h3 class=\"smart-item__hed\">Lead <em>Story</em></h3></a><p class=\"smart-item__dek\">A dek.</p>"
        + "<img src=\"https://media.newyorker.com/photos/1/master/w_1600%2Cc_limit/a.jpg\"></div>"
        + "<h2 class=\"X smart-container__header__hed\">Today’s Mix</h2>"
        + "<div class=\"smart-item story-unit\"><div class=\"RubricWrapper smart-item__rubric\"><span class=\"rubric__name\"><span>The Lede</span></span></div>"
        + "<a class=\"smart-item__hed-link\" href=\"/news/the-lede/second\"><h3 class=\"smart-item__hed\">Second</h3></a>"
        + "<div class=\"bylines smart-item__contributor\"><span class=\"byline__name\"><span class=\"byline__preamble\">By </span>Ann Writer</span>"
        + "<span class=\"byline__name\">Bo Writer</span></div></div>"
        + "<div class=\"smart-item\"><a class=\"smart-item__hed-link\" href=\"/news/the-lede/third\"><h3 class=\"smart-item__hed\">Third</h3></a>"
        + "<div class=\"bylines\"><span class=\"byline__name\">By A One,</span><span class=\"byline__name\">B Two,</span>"
        + "<span class=\"byline__name\">and C Three</span></div></div>"
        + "<div class=\"smart-item\"><a class=\"smart-item__hed-link\" href=\"/news/the-lede/lead-story\"><h3 class=\"smart-item__hed\">Lead again</h3></a></div>"
        + "<div class=\"smart-item\"><a class=\"smart-item__hed-link\" href=\"/podcast/x/y\"><h3 class=\"smart-item__hed\">A podcast</h3></a></div>"
        + "<h2 class=\"smart-container__header__hed\">Puzzles &amp; Games</h2>"
        + "<div class=\"smart-item\"><a class=\"smart-item__hed-link\" href=\"/puzzles-and-games-dept/crossword\"><h3 class=\"smart-item__hed\">Crossword</h3></a></div>"
        + "<h2 class=\"SectionTitleHed-abc\">Fiction</h2>"
        + "<div class=\"summary-item summary-item--article\"><a class=\"summary-item__hed-link\" href=\"/magazine/2026/10/26/a-story\">"
        + "<h3 data-testid=\"SummaryItemHed\" class=\"summary-item__hed\">A Story</h3></a></div></main>";

    private static void feed(Check check) {
        Feed feed = Feed.parse(FRONT, 320);
        check.same("sections, the empty one dropped", 3, feed.sections.size());
        check.same("the lead has no title", "", feed.sections.get(0).title);
        Story lead = feed.sections.get(0).stories.get(0);
        check.same("hed", "Lead Story", lead.hed);
        check.same("dek", "A dek.", lead.dek);
        check.same("image", "https://media.newyorker.com/photos/1/master/w_320%2Cc_limit/a.jpg", lead.image);
        check.same("section title", "Today’s Mix", feed.sections.get(1).title);
        check.same("duplicates and podcasts left out", 2, feed.sections.get(1).stories.size());
        check.same("the site's own commas", "By A One, B Two, and C Three", feed.sections.get(1).stories.get(1).byline);
        Story second = feed.sections.get(1).stories.get(0);
        check.same("rubric", "The Lede", second.rubric);
        check.same("byline", "By Ann Writer and Bo Writer", second.byline);
        check.same("issue section", "Fiction", feed.sections.get(2).title);
        check.same("issue date", "October 26, 2026", feed.title);
        Feed back = Feed.fromJson(feed.toJson());
        check.same("round trip", second.byline, back.sections.get(1).stories.get(0).byline);
        check.same("round trip title", feed.title, back.title);
    }

    private static final String FEATURE_DUPLICATE =
        "<div class=\"summary-item\"><a class=\"summary-item__hed-link\" href=\"/magazine/2026/10/26/fiction-story#top\">Same Story</a></div>";

    private static final String SPOTLIGHT =
        "<section class=\"SpotlightSummaryGrid-test\"><div class=\"SpotlightMainFeatureCover-test\">"
        + "<h2 class=\"SectionTitleHed-test\">Fiction</h2>"
        + "<h2 data-testid=\"SpotlightMainFeatureHeader\"><a href=\"/magazine/2026/10/26/fiction-story?utm=cover\">"
        + "The <em>Lantern</em></a></h2>"
        + "<a href=\"/magazine/2026/10/26/fiction-story\"><img src=\"https://media.newyorker.com/photos/4/master/w_1024%2Cc_limit/d.jpg\"></a>"
        + "<button>Listen</button><span class=\"byline__name\">By Pat Author</span></div>"
        + "<p data-testid=\"SpotlightMainFeatureContent\">An excerpt from the story.</p>"
        + "<a href=\"/magazine/2026/10/26/fiction-story\">Continue reading</a>"
        + "<div data-testid=\"SpotlightRelatedItems\">"
        + "<div class=\"summary-item\"><h3 data-testid=\"SummaryItemHed\"><a href=\"/books/this-week-in-fiction/interview\">The Interview</a></h3></div>"
        + "<div class=\"summary-item\"><a class=\"summary-item__hed-link\" href=\"/podcast/the-writers-voice/the-lantern\">The Author Reads</a></div>"
        + FEATURE_DUPLICATE + "</div></section>";

    private static void spotlight(Check check) {
        String next = "<h2 class=\"smart-container__header__hed\">The Lede</h2>"
            + "<div class=\"smart-item\"><a class=\"smart-item__hed-link\" href=\"/news/the-lede/next\">Next story</a></div>";
        String first = "<h2 class=\"smart-container__header__hed\">Today’s Mix</h2>"
            + "<div class=\"smart-item\"><a class=\"smart-item__hed-link\" href=\"/news/the-lede/first\">First story</a></div>";
        Feed feed = Feed.parse(first + SPOTLIGHT + next + FEATURE_DUPLICATE, 320);
        check.same("spotlight between ordinary sections", 3, feed.sections.size());
        check.same("previous section stays separate", "Today’s Mix", feed.sections.get(0).title);
        Feed.Section fiction = feed.sections.get(1);
        check.same("spotlight section name", "Fiction", fiction.title);
        check.same("feature and related article only", 2, fiction.stories.size());
        Story feature = fiction.stories.get(0);
        check.same("headline", "The Lantern", feature.hed);
        check.same("article link", "https://www.newyorker.com/magazine/2026/10/26/fiction-story", feature.url);
        check.same("byline", "By Pat Author", feature.byline);
        check.same("excerpt", "An excerpt from the story.", feature.dek);
        check.same("cover", "https://media.newyorker.com/photos/4/master/w_320%2Cc_limit/d.jpg", feature.image);
        check.same("related story", "The Interview", fiction.stories.get(1).hed);
        check.same("next section stays separate", "The Lede", feed.sections.get(2).title);
        check.same("duplicate not repeated in later sections", 1, feed.sections.get(2).stories.size());

        String onlyPodcast = SPOTLIGHT.replace(FEATURE_DUPLICATE, "")
            .replace("/books/this-week-in-fiction/interview", "/podcast/fiction/interview");
        Feed leadOnly = Feed.parse(onlyPodcast, 320);
        check.same("Fiction survives without any ordinary article cards", "Fiction", leadOnly.sections.get(0).title);
        check.same("sole story is the feature", "The Lantern", leadOnly.sections.get(0).stories.get(0).hed);
        check.same("all audio excluded", 1, leadOnly.sections.get(0).stories.size());
        String invalidFeature = onlyPodcast.replace("/magazine/2026/10/26/fiction-story", "/podcast/fiction/the-lantern");
        check.ok("no section left if everything is audio", Feed.parse(invalidFeature, 320).isEmpty());
    }

    private static final String PAGE =
        "<header><div data-testid=\"ContentHeaderRubric\"><a class=\"rubric__link\"><span class=\"rubric__name\">Annals of Tests</span></a></div>"
        + "<h1 data-testid=\"ContentHeaderHed\" class=\"ContentHeaderHed-x\">The Title</h1>"
        + "<div class=\"BaseText SplitScreenContentHeaderDek-juw\">The dek.</div>"
        + "<div data-testid=\"BylinesWrapper\"><span class=\"byline__name\"><span>By </span><a>Pat Author</a></span></div>"
        + "<time data-testid=\"ContentHeaderPublishDate\">October 16, 2026</time>"
        + "<div data-testid=\"ContentHeaderLeadAsset\"><picture><img src=\"https://media.newyorker.com/photos/2/master/w_1600,c_limit/b.jpg\"></picture></div>"
        + "<div class=\"caption\"><span class=\"caption__credit\">Illustration by Someone</span></div></header>"
        + "<div class=\"body__inner-container\"><div class=\"ExternalLinkEmbedWrapper\"><a>You’re reading a column</a></div>"
        + "<p class=\"has-dropcap has-dropcap__lead-standard-heading\">First <em>words</em> here,\n  and <a href=\"/x\">a link</a>.</p>"
        + "<div class=\"consumer-marketing-unit\"><p>Subscribe now</p></div>"
        + "<h2>A Heading</h2></div>"
        + "<div class=\"body__inner-container\"><figure class=\"asset-embed\"><img src=\"https://media.newyorker.com/photos/3/master/w_1600%2Cc_limit/c.jpg\">"
        + "<span class=\"caption__text\">A caption.</span> <span class=\"caption__credit\">Photo by X</span></figure>"
        + "<blockquote><p>Quoted.</p></blockquote><ul><li>One</li><li>Two<br>lines</li></ul><hr>"
        + "<p>Last <strong>bold</strong> line.</p></div>";

    private static void article(Check check) {
        Article article = Article.parse("https://www.newyorker.com/a/b", PAGE, 320);
        check.same("rubric", "Annals of Tests", article.rubric);
        check.same("hed", "The Title", article.hed);
        check.same("dek", "The dek.", article.dek);
        check.same("byline", "By Pat Author", article.byline);
        check.same("date", "October 16, 2026", article.date);
        check.same("lead image", "https://media.newyorker.com/photos/2/master/w_320,c_limit/b.jpg", article.image);
        check.same("lead credit", "Illustration by Someone", article.caption);
        String[] kinds = new String[article.blocks.size()];
        for (int i = 0; i < kinds.length; i++) kinds[i] = String.valueOf(article.blocks.get(i).kind);
        check.same("blocks, promotions dropped", "0,1,4,2,3,3,5,0", String.join(",", kinds));
        Block first = article.blocks.get(0);
        check.ok("drop cap", first.dropCap);
        check.same("white space collapsed across runs", "First words here, and a link.", first.text());
        check.same("italic run, the space after it its own", "words ", first.runs.get(1).text);
        check.same("italic style", Block.Run.ITALIC, first.runs.get(1).style);
        check.same("picture", "https://media.newyorker.com/photos/3/master/w_320%2Cc_limit/c.jpg", article.blocks.get(2).extra);
        check.same("picture caption", "A caption. Photo by X", article.blocks.get(2).caption);
        check.same("list marker", "•", article.blocks.get(4).extra);
        check.same("line break kept", "Two\nlines", article.blocks.get(5).text());
        check.ok("has a body", article.hasBody());
        Article back = Article.fromJson(article.toJson());
        check.same("round trip", article.blocks.get(7).text(), back.blocks.get(7).text());
        check.same("round trip style", Block.Run.BOLD, back.blocks.get(7).runs.get(1).style);
        check.ok("round trip drop cap", back.blocks.get(0).dropCap);
        check.ok("a page of something else has no body", !Article.parse("u", "<p>hi</p>", 320).hasBody());
    }

    private static void illustratedArticle(Check check) {
        String header = "<header><h1 data-testid='ContentHeaderHed'>How to Build a Shelf</h1>"
            + "<div data-testid='ContentHeaderLeadAsset'><img src='https://media.newyorker.com/cover.jpg'></div></header>";
        String panels = "<div class='body__inner-container'><figure class='asset-embed'>"
            + "<picture><img src='https://media.newyorker.com/panel-one.jpg'></picture></figure></div>"
            + "<div class='body__inner-container'><figure class='asset-embed'>"
            + "<picture><img src='https://media.newyorker.com/panel-two.jpg'></picture></figure></div>";
        Article article = Article.parse("u", header + panels, 320);
        check.ok("image panels count as an article body", article.hasBody());
        check.same("only the two panels are in the body", 2, article.blocks.size());
        check.same("panels kept in order", "https://media.newyorker.com/panel-two.jpg", article.blocks.get(1).extra);
        check.ok("a lead image alone is not a body", !Article.parse("u", header, 320).hasBody());
        check.ok("an image without an article headline is not enough", !Article.parse("u", panels, 320).hasBody());
        check.ok("a block quote can be the whole body", Article.parse("u", header
            + "<div class='body__inner-container'><blockquote>A verse.</blockquote></div>", 320).hasBody());
        check.ok("a list can be the whole body", Article.parse("u", header
            + "<div class='body__inner-container'><ul><li>First step.</li></ul></div>", 320).hasBody());
        check.ok("a heading and a promotion are not a body", !Article.parse("u", header
            + "<div class='body__inner-container'><h2>Advertisement</h2>"
            + "<div class='NewsletterBox'><p>Sign up now.</p></div></div>", 320).hasBody());
    }

    private static void responsivePanels(Check check) {
        String master = "https://media.newyorker.com/photos/0123456789abcdef01234567/master";
        String body = "<header><h1 data-testid='ContentHeaderHed'>Illustrated Guide</h1>"
            + "<div data-testid='ContentHeaderLeadAsset'><img src='" + master + "'></div></header>"
            + "<div class='body__inner-container'><figure class='asset-embed'><picture>"
            + "<source media='(min-width: 768px)' srcset='" + master + "/w_120,c_limit/desktop.jpg 120w'>"
            + "<source type='image/avif' srcset='" + master + "/w_120,c_limit/mobile.avif 120w'>"
            + "<source media='(max-width: 767px)' srcset='" + master + "/w_120,c_limit/mobile.jpg 120w, "
            + master + "/w_640,c_limit/mobile.jpg 640w'>"
            + "<img src='data:image/gif;base64,R0lGODlhAQABAAAAACw='></picture>"
            + "<figcaption class='caption__text'>The first panel.</figcaption></figure>"
            + "<a><span><picture><source srcset='" + master + "/w_1600%2Cc_limit/linked.jpg 1600w'></picture></span></a>"
            + "<img src='data:,' data-src='//media.newyorker.com/panel-three.jpg'>"
            + "<img data-srcset='https://example.org/tracker.jpg 120w, " + master + "/w_120,c_limit/fourth.jpg 120w'>"
            + "<img src='https://media.newyorker.com.example.org/decoy.jpg'></div>";
        Article article = Article.parse("u", body, 240);
        check.ok("source and lazy panels form a body", article.hasBody());
        check.same("sized extensionless lead", master + "/w_240,c_limit/photo.jpg", article.image);
        check.same("four distinct panels, no off-site image", 4, article.blocks.size());
        check.same("handset-compatible mobile source", master + "/w_240,c_limit/mobile.jpg", article.blocks.get(0).extra);
        check.same("caption travels with its panel", "The first panel.", article.blocks.get(0).caption);
        check.same("wrapped, source-only picture", master + "/w_240%2Cc_limit/linked.jpg", article.blocks.get(1).extra);
        check.same("lazy image src", "https://media.newyorker.com/panel-three.jpg", article.blocks.get(2).extra);
        check.same("valid lazy srcset candidate", master + "/w_240,c_limit/fourth.jpg", article.blocks.get(3).extra);
        Article copy = Article.fromJson(article.toJson());
        check.same("saved copy keeps panel rendition", article.blocks.get(0).extra, copy.blocks.get(0).extra);
        check.same("PDF can request a print-sized version", master + "/w_1200,c_limit/mobile.jpg",
            Site.picture(copy.blocks.get(0).extra, 1200));
    }

    private static void interactiveArticle(Check check) {
        String header = "<div data-component='header.interactives.slideshow.lockup._root'>"
            + "<p data-component='header.interactives.slideshow.lockup.rubric'>Art</p>"
            + "<h1 aria-label='The Story of a Photograph'><span>The Story</span><span>of a Photograph</span></h1>"
            + "<div data-component='header.text.accreditation.dek'>An exhibition revisited.</div>"
            + "<div data-component='header.text.accreditation.byline._root'>By <a>A Writer</a></div>"
            + "<time data-component='header.text.accreditation.timestamp'>December 9, 2026</time></div>";
        String id = "1234567890abcdef12345678";
        String cover = "https://media.newyorker.com/photos/" + id + "/master";
        String lead = "<div data-component='callout.slideshow.desktop.slide._root' data-slideshow-slide='header:1'>"
            + "<picture><source media='(min-width: 768px)' srcset='" + cover + "/w_120,c_limit/desktop.jpg 120w'>"
            + "<source media='(max-width: 767px)' srcset='" + cover + "/w_120,c_limit/mobile.jpg 120w, "
            + cover + "/w_640,c_limit/mobile.jpg 640w'><img data-component='callout.image.slideshow' src='" + cover + "'></picture></div>";
        String auto = "<div data-component='callout.slideshow.desktop.slide._root' data-slideshow-slide='autoplay:2'>"
            + "<img data-component='callout.image.slideshow' src='https://media.newyorker.com/animation-frame.jpg'></div>";
        String continuous = "<div data-component='callout.slideshow.desktop.continuous.text'><div>Opening <em>paragraph</em>.</div></div>";
        String slide = "<img data-component='callout.image.slideshow' src='https://media.newyorker.com/slides/w_640,c_limit/still.jpg'>"
            + "<div data-component='callout.slideshow.caption._root'>A caption. Photo by B.</div>";
        String body = "<div data-component='callout.slideshow._root'>" + lead + auto + continuous + header + "</div>"
            + "<div data-component='callout.collage._root'><div aria-hidden='true'>Overlay copy</div>"
            + "<div data-component='callout.collage.srOnly'><div>Collage text.</div></div>"
            + "<div data-component='callout.collage.srOnly'><div>Collage text.</div></div>"
            + "<img data-component='callout.collage.image' data-collage-image='000000000000000000000001'>"
            + "<img data-component='callout.collage.image' data-collage-image='000000000000000000000001-2'>"
            + "<img data-component='callout.collage.image' src='https://third-party.example/collage.png'>"
            + "</div><div data-component='callout.slideshow._root'>"
            + "<div data-component='callout.slideshow.desktop.slide._root' data-slideshow-slide='body:3'>" + slide
            + "<div data-component='callout.slideshow.text._root'><div>First look.</div></div></div>"
            + "<div data-component='callout.slideshow.desktop.slide._root' data-slideshow-slide='body:4'>" + slide
            + "<div data-component='callout.slideshow.text._root'><div>A closer look.</div></div></div></div>"
            + "<div data-component='body.body._root'><div>Conclusion.</div></div>"
            + "<div data-component='body.body._root'><div data-component='customCallouts.tw-credit-block'>Credits</div></div>"
            + "<div data-component='collections._root'><div data-component='body.body._root'><p>Read this next.</p></div></div>";
        String page = "<main id='int-app'><div data-component='body.theme'>" + body + "</div></main>";
        Article article = Article.parse("u", page, 320);
        check.ok("interactive HTML has a readable body", article.hasBody());
        check.same("split headline uses its accessibility label", "The Story of a Photograph", article.hed);
        check.same("interactive rubric", "Art", article.rubric);
        check.same("interactive dek", "An exhibition revisited.", article.dek);
        check.same("interactive byline", "By A Writer", article.byline);
        check.same("interactive date", "December 9, 2026", article.date);
        check.same("mobile responsive cover is sized", cover + "/w_320,c_limit/mobile.jpg", article.image);
        check.same("only story blocks, with no overlays or related cards", 7, article.blocks.size());
        check.same("opening text", "Opening paragraph.", article.blocks.get(0).text());
        check.same("opening emphasis", Block.Run.ITALIC, article.blocks.get(0).runs.get(1).style);
        check.same("collage text in page order", "Collage text.", article.blocks.get(1).text());
        check.same("lazy collage still", "https://media.newyorker.com/photos/000000000000000000000001/master/w_320,c_limit/photo.jpg",
            article.blocks.get(2).extra);
        check.same("slide is a picture", Block.PICTURE, article.blocks.get(3).kind);
        check.same("slide still is sized", "https://media.newyorker.com/slides/w_320,c_limit/still.jpg", article.blocks.get(3).extra);
        check.same("slide caption", "A caption. Photo by B.", article.blocks.get(3).caption);
        check.same("first slide commentary", "First look.", article.blocks.get(4).text());
        check.same("repeated still retains new commentary", "A closer look.", article.blocks.get(5).text());
        check.same("conclusion", "Conclusion.", article.blocks.get(6).text());
        Article saved = Article.fromJson(article.toJson());
        check.ok("saved interactive copy keeps browser option", saved.interactive);
        check.same("saved interactive copy keeps pictures", article.blocks.get(2).extra, saved.blocks.get(2).extra);
        check.ok("known body classes alone do not make an interactive article",
            !Article.parse("u", "<main id='int-app'><div data-component='body.theme'>" + continuous + "</div></main>", 320).hasBody());
        Article standard = Article.parse("u", PAGE + page, 320);
        check.same("standard article wins when present", "The Title", standard.hed);
        check.same("interactive prose not appended to a standard article", 8, standard.blocks.size());
    }

    private static void saved(Check check) throws Exception {
        File folder = Files.createTempDirectory("saved").toFile();
        Saved saved = new Saved(folder);
        Article one = Article.parse("https://www.newyorker.com/a/one", PAGE, 320);
        Article two = Article.parse("https://www.newyorker.com/a/two", PAGE, 320);
        saved.add(one);
        saved.add(two);
        check.same("newest first", "https://www.newyorker.com/a/two", saved.stories().get(0).url);
        Saved again = new Saved(folder);
        check.same("kept on disk", 2, again.stories().size());
        check.same("article kept whole", one.blocks.size(), again.article(one.url).blocks.size());
        again.remove(one.url);
        check.ok("removed", !new Saved(folder).contains(one.url));
        check.ok("its file removed", again.article(one.url) == null);
    }
}
