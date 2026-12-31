package com.books.xp3.book;

import com.xp3.common.Disk;
import com.xp3.common.Json;

import java.io.BufferedReader;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.nio.charset.Charset;
import java.util.ArrayList;
import java.util.Enumeration;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.regex.Pattern;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;

/**
 * Stories in which each word has its gloss.
 *
 * A story comes as the Spanish stories reader keeps it, a JSON object:
 *
 *   {"id", "title", "title_en", "level", "description", "author",
 *    "content": [["El", ["the"]], ["niño", ["child", "boy"]], [",", []],
 *                ["se dio cuenta", ["realized"]], ["\n", []], ...]}
 *
 * where a token is a word, a phrase glossed as one, punctuation, or a "\n"
 * ending a paragraph. The tablet's Biblioteca writes the meanings as one
 * string instead ("child / boy"). The spaces between tokens aren't given, so they
 * are put back by Spanish typesetting's rules (Spacing). A file to import is
 * one such object, an array of them, {"stories": [...]}, or a zip of such
 * files named `.stories`.
 *
 * Importing writes each story down as a `.story` file, one token a line,
 * which opens several times quicker on the phone than the JSON and gives its
 * title without the rest being read.
 */
public final class Stories {

    public static final String EXTENSION = ".story";

    private static final String HEADER = "books-story 1";
    private static final Charset UTF8 = Charset.forName("UTF-8");
    /** The most one JSON file may hold, zipped or not; Json refuses more. */
    private static final int MAX_JSON = 16 * 1024 * 1024;
    private static final int MAX_STORIES = 2000;
    private static final Pattern CHAPTER = Pattern.compile("(?i)^(capítulo|parte|prólogo|epílogo)\\b.{0,60}$",
        Pattern.UNICODE_CASE);

    private Stories() {}

    // ------------------------------------------------------------------
    // Importing
    // ------------------------------------------------------------------

    /** Whether `file` is named, and starts, as a stories file does. */
    public static boolean isImport(File file) {
        String name = file.getName().toLowerCase(Locale.ROOT);
        if (name.startsWith(".")) return false;
        if (name.endsWith(".stories")) return true;
        if (!name.endsWith(".json")) return false;
        try {
            FileInputStream in = new FileInputStream(file);
            try {
                byte[] head = new byte[8192];
                int n = 0;
                for (int got; n < head.length && (got = in.read(head, n, head.length - n)) > 0; ) n += got;
                String start = new String(head, 0, n, UTF8);
                return start.contains("\"title\"") && start.contains("\"content\"");
            } finally {
                in.close();
            }
        } catch (IOException e) {
            return false;
        }
    }

    /**
     * Writes the stories in `source` into `directory`, over any of the same
     * id, and returns their files. All or nothing: a file with something
     * wrong in it leaves the directory as it was.
     */
    public static List<File> importFile(File source, File directory) throws IOException {
        File staging = new File(directory, ".new");
        clear(staging);
        if (!staging.isDirectory() && !staging.mkdirs()) throw new IOException("Couldn\u2019t save them");
        try {
            List<String> names = new ArrayList<String>();
            if (isZip(source)) {
                ZipFile zip = new ZipFile(source);
                try {
                    Enumeration<? extends ZipEntry> entries = zip.entries();
                    while (entries.hasMoreElements()) {
                        ZipEntry entry = entries.nextElement();
                        if (entry.isDirectory() || !entry.getName().toLowerCase(Locale.ROOT).endsWith(".json")) continue;
                        stage(json(zip.getInputStream(entry)), staging, names);
                    }
                } finally {
                    zip.close();
                }
            } else {
                stage(json(new FileInputStream(source)), staging, names);
            }
            if (names.isEmpty()) throw new IOException("Not a stories file");
            List<File> saved = new ArrayList<File>();
            for (String name : names) {
                File target = new File(directory, name);
                if (!new File(staging, name).renameTo(target)) throw new IOException("Couldn\u2019t save them");
                saved.add(target);
            }
            return saved;
        } catch (FileNotFoundException e) {
            throw e;
        } catch (IllegalArgumentException e) {
            throw new IOException("Not a stories file");
        } finally {
            clear(staging);
        }
    }

    private static boolean isZip(File file) throws IOException {
        FileInputStream in = new FileInputStream(file);
        try {
            return in.read() == 'P' && in.read() == 'K';
        } finally {
            in.close();
        }
    }

    private static Object json(InputStream in) throws IOException {
        try {
            ByteArrayOutputStream out = new ByteArrayOutputStream();
            byte[] buffer = new byte[64 * 1024];
            for (int n; (n = in.read(buffer)) > 0; ) {
                out.write(buffer, 0, n);
                if (out.size() > MAX_JSON) throw new IOException("Too large to import");
            }
            String text = out.toString("UTF-8");
            return Json.parse(text.startsWith("\uFEFF") ? text.substring(1) : text);
        } finally {
            in.close();
        }
    }

    private static void stage(Object value, File staging, List<String> names) throws IOException {
        List<Object> stories;
        if (value instanceof List) {
            stories = Json.array(value);
        } else if (Json.object(value).get("stories") instanceof List) {
            stories = Json.children(Json.object(value), "stories");
        } else {
            stories = Json.list(value);
        }
        for (Object story : stories) {
            Map<String, Object> source = Json.object(story);
            String name = fileName(source);
            Disk.write(new File(staging, name), write(source), false);
            if (!names.contains(name)) names.add(name);
            if (names.size() > MAX_STORIES) throw new IOException("Too large to import");
        }
    }

    private static String fileName(Map<String, Object> story) {
        String id = Json.text(story, "id");
        if (id == null || id.trim().length() == 0) id = Json.string(story, "title");
        String plain = id.trim().replaceAll("[^A-Za-z0-9_-]+", "-");
        // Two ids that come out alike must not take each other's place.
        if (!plain.equals(id) || plain.length() > 60) {
            plain = plain.substring(0, Math.min(40, plain.length())) + "-" + Integer.toHexString(id.hashCode());
        }
        return plain + EXTENSION;
    }

    private static String write(Map<String, Object> story) {
        List<Object> content = Json.array(story.get("content"));
        if (content.isEmpty()) throw new IllegalArgumentException("No content");
        StringBuilder out = new StringBuilder(HEADER).append('\n');
        out.append(line(Json.string(story, "title"))).append('\n');
        out.append(line(Json.text(story, "title_en"))).append('\n');
        out.append(line(Json.text(story, "author"))).append('\n');
        out.append(line(Json.text(story, "level"))).append('\n');
        for (Object item : content) {
            List<Object> token = Json.array(item);
            if (token.isEmpty() || !(token.get(0) instanceof String)) throw new IllegalArgumentException("Bad token");
            String word = (String) token.get(0);
            if (word.trim().length() == 0) {
                // White space of its own is only told apart when it ends a paragraph.
                if (word.indexOf('\n') >= 0) out.append('\n');
                continue;
            }
            String gloss = gloss(token.size() > 1 ? token.get(1) : null);
            if (gloss.length() == 0 && isMarks(word)) {
                marks(line(word), out);
                continue;
            }
            out.append(line(word));
            if (gloss.length() > 0) out.append('\t').append(gloss);
            out.append('\n');
        }
        return out.toString();
    }

    /** The meanings, a list or a string that parts them with " / ", as the card shows them. */
    private static String gloss(Object meanings) {
        if (meanings == null) return "";
        StringBuilder out = new StringBuilder();
        for (Object item : meanings instanceof String ? Json.list(meanings) : Json.array(meanings)) {
            if (!(item instanceof String)) continue;
            for (String meaning : ((String) item).split(" / ")) {
                String text = line(meaning);
                if (text.length() == 0) continue;
                if (out.length() > 0) out.append(", ");
                out.append(text);
            }
        }
        return out.toString();
    }

    private static boolean isMarks(String word) {
        for (int i = 0; i < word.length(); i++) if (Character.isLetterOrDigit(word.charAt(i))) return false;
        return true;
    }

    /** Punctuation run together ("\u2014\u00BF", "!...") a mark a line, which is how Spacing knows it; dots stay together. */
    private static void marks(String run, StringBuilder out) {
        for (int i = 0; i < run.length(); ) {
            int end = i + Character.charCount(run.codePointAt(i));
            if (run.charAt(i) == '.') while (end < run.length() && run.charAt(end) == '.') end++;
            if (run.charAt(i) != ' ') out.append(run, i, end).append('\n');
            i = end;
        }
    }

    /** `value` on one line, its white space tidied; "" for null. */
    private static String line(String value) {
        if (value == null) return "";
        // Nearly every token is tidy already, and there can be 100,000.
        for (int i = 0; i < value.length(); i++) {
            char c = value.charAt(i);
            boolean space = c == ' ' && i > 0 && i + 1 < value.length() && value.charAt(i - 1) != ' ';
            if (c <= ' ' && !space || c == '\u00A0') return value.replaceAll("[\\s\\u00A0]+", " ").trim();
        }
        return value;
    }

    private static void clear(File staging) {
        File[] left = staging.listFiles();
        if (left != null) for (File file : left) file.delete();
        staging.delete();
    }

    // ------------------------------------------------------------------
    // Reading
    // ------------------------------------------------------------------

    public static Epub.Info info(File file) throws IOException {
        BufferedReader in = reader(file);
        try {
            String title = in.readLine();
            in.readLine();
            return new Epub.Info(title, byline(in.readLine(), in.readLine()));
        } finally {
            in.close();
        }
    }

    public static Book read(File file) throws IOException {
        BufferedReader in = reader(file);
        try {
            String title = in.readLine();
            String english = in.readLine();
            String byline = byline(in.readLine(), in.readLine());
            if (title == null) throw new IOException("Not a story");
            List<Chapter> chapters = new ArrayList<Chapter>();
            Chapter chapter = new Chapter();
            heading(chapter, 1, title, english);

            List<String[]> paragraph = new ArrayList<String[]>();
            for (String line; (line = in.readLine()) != null; ) {
                if (line.length() > 0) {
                    paragraph.add(line.split("\t", 2));
                    continue;
                }
                chapter = add(paragraph, chapter, chapters);
            }
            chapter = add(paragraph, chapter, chapters);
            chapters.add(chapter);
            return Book.assemble(title, byline, "es", chapters, null);
        } finally {
            in.close();
        }
    }

    private static BufferedReader reader(File file) throws IOException {
        BufferedReader in = new BufferedReader(new InputStreamReader(new FileInputStream(file), UTF8), 32 * 1024);
        if (HEADER.equals(in.readLine())) return in;
        in.close();
        throw new IOException("Not a story");
    }

    private static String byline(String author, String level) {
        if (author == null || author.length() == 0) return level == null || level.length() == 0 ? null : level;
        // The level first: the library cuts a long author short.
        return level == null || level.length() == 0 ? author : level + " \u00B7 " + author;
    }

    private static void heading(Chapter chapter, int level, String text, String gloss) {
        chapter.append(text, 0, Paragraph.HEADING, level, true);
        if (gloss != null && gloss.length() > 0) {
            chapter.glosses.add(new Word(chapter.text.length() - text.length(), chapter.text.length(), gloss));
        }
        chapter.end();
    }

    /** Sets one paragraph's tokens; returns the chapter they went into, a new one if they head it. */
    private static Chapter add(List<String[]> tokens, Chapter chapter, List<Chapter> chapters) {
        if (tokens.isEmpty()) return chapter;
        if (isBreak(tokens)) {
            chapter.sceneBreak();
            tokens.clear();
            return chapter;
        }
        boolean heads = tokens.size() <= 16 && CHAPTER.matcher(joined(tokens)).matches();
        if (heads && chapter.hasBody()) {
            chapters.add(chapter);
            chapter = new Chapter();
        }
        Spacing spacing = new Spacing();
        for (int i = 0; i < tokens.size(); i++) {
            String word = tokens.get(i)[0];
            String next = i + 1 < tokens.size() ? tokens.get(i + 1)[0] : null;
            if (spacing.before(word, next)) chapter.append(" ", 0, 0, 0, false);
            chapter.append(word, 0, heads ? Paragraph.HEADING : Paragraph.BODY, heads ? 2 : 0, heads);
            if (tokens.get(i).length > 1) {
                int end = chapter.text.length();
                chapter.glosses.add(new Word(end - word.length(), end, tokens.get(i)[1]));
            }
        }
        chapter.end();
        tokens.clear();
        return chapter;
    }

    /** "* * *" */
    private static boolean isBreak(List<String[]> tokens) {
        for (String[] token : tokens) if (!token[0].equals("*")) return false;
        return true;
    }

    private static String joined(List<String[]> tokens) {
        StringBuilder out = new StringBuilder();
        for (String[] token : tokens) out.append(out.length() == 0 ? "" : " ").append(token[0]);
        return out.toString();
    }

    /**
     * Whether a space goes before each token of a paragraph. A dash is the
     * one that takes some working out: "—Hola —dijo Juan—. Adiós." It holds
     * to the words after it when it opens speech or an aside, and to those
     * before it when it closes one.
     */
    static final class Spacing {
        private boolean first = true;
        /** The last token holds to the next. */
        private boolean holds;
        private boolean aside;
        private boolean quoted;

        boolean before(String token, String next) {
            boolean space = !first && !holds;
            holds = false;
            if (token.equals("\u2014") || token.equals("\u2013")) {
                if (first) {
                    holds = true;
                } else if (aside || next == null || closes(next)) {
                    aside = false;
                    space = false;
                } else {
                    aside = true;
                    holds = true;
                }
            } else if (token.equals("\"") || token.equals("'")) {
                if (quoted) space = false;
                else holds = true;
                quoted = !quoted;
            } else if (token.equals("...") || token.equals("\u2026")) {
                // Trailing off, unless it is what the sentence picks up from.
                holds = first || !space;
                space = false;
            } else if (first && token.equals("\u00BB")) {
                // A quotation carried over from the paragraph before.
                holds = true;
            } else if (closes(token)) {
                space = false;
            } else if (token.length() == 1 && "\u00BF\u00A1(\u00AB\u201C\u2018[\u00A3$".indexOf(token.charAt(0)) >= 0) {
                holds = true;
            } else if (token.equals("-") || token.equals("/")) {
                space = false;
                holds = true;
            }
            first = false;
            return space;
        }

        private static boolean closes(String token) {
            return ".,;:!?)\u00BB\u201D\u2019]%\u2026".indexOf(token.charAt(0)) >= 0;
        }
    }
}
