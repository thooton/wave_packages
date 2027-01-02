package com.books.xp3.book;

import com.xp3.common.Check;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.nio.charset.Charset;
import java.util.List;
import java.util.zip.ZipEntry;
import java.util.zip.ZipOutputStream;

public final class StoriesTests {

    /** Made up for these tests. */
    private static final String STORY = "{\"id\":\"%s\",\"title\":\"El faro\",\"title_en\":\"The lighthouse\","
        + "\"level\":\"A2\",\"description\":\"\",\"author\":\"Nadie\",\"content\":["
        + "[\"Capítulo\",[\"chapter\"]],[\"1\",[\"1\"]],[\"\\n\",[]],"
        + "[\"—\",[]],[\"Hola\",[\"hello\"]],[\"—\",[]],[\"dijo\",[\"said\"]],[\"Ana\",[]],[\"—\",[]],[\".\",[]],"
        + "[\"¿\",[]],[\"Vienes\",[\"are you coming\",\"do you come\"]],[\"?\",[]],[\"\\n\",[]],"
        + "[\"Se dio cuenta\",[\"realized\"]],[\"de\",[\"of\"]],[\"todo\",[\"everything\"]],[\".\",[]],[\"\\n\",[]],"
        + "[\"Capítulo\",[\"chapter\"]],[\"2\",[\"2\"]],[\"\\n\",[]],[\"Fin\",[\"end\"]],[\".\",[]]]}";

    public static void run(final Check check) {
        check.run("stories", () -> stories(check));
        check.run("story spacing", () -> spacing(check));
        check.run("words", () -> words(check));
        check.run("word grid", () -> grid(check));
        check.run("gloss bubble", () -> callout(check));
    }

    private static void stories(Check check) throws IOException {
        File root = new File(System.getProperty("java.io.tmpdir"), "books-stories-" + System.nanoTime());
        File out = new File(root, "stories");
        out.mkdirs();
        try {
            File one = new File(root, "one.json");
            write(one, String.format(STORY, "faro"));
            check.ok("known by its start", Stories.isImport(one));
            List<File> saved = Stories.importFile(one, out);
            check.same("one story", 1, saved.size());
            check.same("named by id", "faro.story", saved.get(0).getName());
            check.same("title", "El faro", Stories.info(saved.get(0)).title);
            check.same("author and level", "A2 \u00B7 Nadie", Stories.info(saved.get(0)).author);

            Book book = Stories.read(saved.get(0));
            check.same("language", "es", book.language);
            check.same("chapters", 2, book.sections.size());
            Section first = book.sections.get(0);
            check.same("text", "El faro\nCapítulo 1\n—Hola —dijo Ana—. ¿Vienes?\nSe dio cuenta de todo.", first.text);
            StringBuilder said = new StringBuilder();
            for (Word word : first.words()) {
                said.append(first.text, word.start, word.end).append('=').append(word.gloss).append(';');
            }
            check.same("words and glosses", "El faro=The lighthouse;Capítulo=chapter;1=1;Hola=hello;dijo=said;Ana=null;"
                + "Vienes=are you coming, do you come;Se dio cuenta=realized;de=of;todo=everything;", said.toString());
            Section second = book.sections.get(1);
            Word last = second.words().get(2);
            check.same("glosses follow their section", "Fin=end",
                second.text.substring(last.start, last.end) + "=" + last.gloss);

            File zip = new File(root, "all.stories");
            ZipOutputStream packed = new ZipOutputStream(new FileOutputStream(zip));
            for (String id : new String[] {"faro", "a/b", "a b"}) {
                packed.putNextEntry(new ZipEntry(id.hashCode() + ".json"));
                packed.write(String.format(STORY, id).getBytes(Charset.forName("UTF-8")));
                packed.closeEntry();
            }
            packed.close();
            check.same("zip", 3, Stories.importFile(zip, out).size());
            check.same("same id replaces, ids alike don't", 3, out.listFiles().length);

            File tablet = new File(root, "tablet.json");
            write(tablet, "{\"title\":\"El mar\",\"level\":\"A1\",\"content\":[[\"—¿\",\"\"],[\"Ha visto Vd\",\"Have you seen\"],"
                + "[\".\",\"\"],[\"el mar\",\"the sea / the ocean\"],[\"?...\",\"\"],[\"—\",\"\"],[\"dijo\",\"said\"],[\"—.\",\"\"],"
                + "[\"\\n\",\"\"],[\"*\",\"\"],[\"*\",\"\"],[\"*\",\"\"],[\"\\n\",\"\"],[\"«¡\",\"\"],[\"No\",\"No\"],[\"!».\",\"\"]]}");
            File mar = Stories.importFile(tablet, out).get(0);
            Section sea = Stories.read(mar).sections.get(0);
            mar.delete();
            check.same("marks run together", "El mar\n—¿Ha visto Vd. el mar?... —dijo—.\n* * *\n«¡No!».", sea.text);
            check.same("scene break", Paragraph.BREAK, sea.paragraphs.get(2).kind);
            check.same("meanings in one string", "the sea, the ocean", sea.words().get(3).gloss);

            File bad = new File(root, "bad.stories");
            write(bad, "[" + String.format(STORY, "new") + ",{\"title\":\"x\",\"content\":[[1]]}]");
            String error = null;
            try {
                Stories.importFile(bad, out);
            } catch (IOException e) {
                error = e.getMessage();
            }
            check.same("refused", "Not a stories file", error);
            check.same("and nothing of it kept", 3, out.listFiles().length);
            write(one, "{\"title\":\"settings\"}");
            check.ok("another JSON isn't offered", !Stories.isImport(one));
        } finally {
            remove(root);
        }
    }

    private static void spacing(Check check) {
        check.same("speech", "—Hola —dijo Ana—, ven.", set("— Hola — dijo Ana — , ven ."));
        check.same("aside", "La casa —grande— era roja.", set("La casa — grande — era roja ."));
        check.same("speech after a full stop", "—Sí —dijo—. Vamos.", set("— Sí — dijo — . Vamos ."));
        check.same("cut off", "—Pero yo—", set("— Pero yo —"));
        check.same("quotes", "Dijo \"sí\" y «no», ¡ya!", set("Dijo \" sí \" y « no » , ¡ ya !"));
        check.same("trailing off", "Bueno... ya", set("Bueno ... ya"));
        check.same("picked up", "...y se fue", set("... y se fue"));
        check.same("quotation carried on", "»Y luego», dijo", set("» Y luego » , dijo"));
        check.same("opened with dots", "¿...y tú?", set("¿ ... y tú ?"));
    }

    private static String set(String tokens) {
        String[] all = tokens.split(" ");
        Stories.Spacing spacing = new Stories.Spacing();
        StringBuilder out = new StringBuilder();
        for (int i = 0; i < all.length; i++) {
            if (spacing.before(all[i], i + 1 < all.length ? all[i + 1] : null)) out.append(' ');
            out.append(all[i]);
        }
        return out.toString();
    }

    private static void words(Check check) {
        Chapter chapter = new Chapter();
        chapter.append("“Don’t well-known co\u00ADop -- 42nd!", 0, Paragraph.BODY, 0, false);
        chapter.end();
        Section section = Book.assemble("t", null, java.util.Collections.singletonList(chapter), null).sections.get(0);
        StringBuilder out = new StringBuilder();
        for (Word word : section.words()) out.append(section.text, word.start, word.end).append('|');
        check.same("plain words", "Don’t|well-known|co\u00ADop|42nd|", out.toString());
    }

    private static void grid(Check check) {
        WordGrid grid = new WordGrid();
        check.ok("empty page", grid.word() == null && !grid.across(1, true) && !grid.along(1, true));
        // a: 0-50, b: 60-100 / c: 0-20, d: 30-55, e: 70-100 / f: 0-10
        Word[] w = new Word[6];
        for (int i = 0; i < 6; i++) w[i] = new Word(i * 10, i * 10 + 5, null);
        grid.add(w[0], 0, 50, 20);
        grid.add(w[1], 60, 100, 20);
        grid.add(w[2], 0, 20, 40);
        grid.add(w[3], 30, 55, 40);
        grid.add(w[4], 70, 100, 40);
        grid.add(w[5], 0, 10, 60);
        grid.toStart();
        check.same("starts at the top left", w[0], grid.word());
        check.ok("held, the top is the end", !grid.along(-1, false) && grid.word() == w[0]);
        check.ok("and the first word", !grid.across(-1, false) && grid.word() == w[0]);
        check.ok("right", grid.across(1, true) && grid.word() == w[1]);
        check.ok("down to the nearest", grid.along(1, true) && grid.word() == w[4]);
        check.ok("down to a short row", grid.along(1, true) && grid.word() == w[5]);
        check.ok("held, the bottom is the end", !grid.along(1, false) && grid.word() == w[5]);
        check.ok("and back to the same column", grid.along(-1, true) && grid.word() == w[4]);
        grid.toStart();
        StringBuilder seen = new StringBuilder();
        for (int i = 0; i < 7; i++) {
            seen.append(grid.word().start / 10);
            grid.across(1, true);
        }
        check.same("right reads on through the lines and round", "0123450", seen.toString());
        grid.toStart();
        seen.setLength(0);
        for (int i = 0; i < 7; i++) {
            seen.append(grid.word().start / 10);
            grid.across(-1, true);
        }
        check.same("left reads back through them and round", "0543210", seen.toString());
        check.ok("held, it goes over line ends", grid.toWord(10) && grid.across(1, false) && grid.word() == w[2]);
        check.ok("and back", grid.across(-1, false) && grid.word() == w[1]);
        grid.toWord(50);
        check.ok("held, the last word is the end", !grid.across(1, false) && grid.word() == w[5]);
        grid.toWord(10);
        check.ok("up from the top comes round", grid.along(-1, true) && grid.word() == w[5]);
        check.ok("down from the bottom too, to its column", grid.along(1, true) && grid.word() == w[1]);
        check.ok("found again", grid.toWord(30) && grid.word() == w[3]);
        check.ok("or not", !grid.toWord(31) && grid.word() == w[3]);
    }

    private static void callout(Check check) {
        float[] high = {100, 10, 140, 30};
        Callout c = Callout.place(high, high, 60, 40, 240, 320, 9, 7, 7, 17);
        check.ok("under the word, centred", c.below && c.top == 39 && c.bottom == 79 && c.left == 90 && c.tip == 120);
        float[] low = {5, 280, 25, 300};
        c = Callout.place(low, low, 100, 40, 240, 320, 9, 7, 7, 17);
        check.ok("over a low word", !c.below && c.bottom == 271 && c.top == 231);
        check.ok("kept on the screen, tip off its corner", c.left == 7 && c.right == 107 && c.tip == 24);
        float[] end = {200, 100, 230, 120};
        float[] start = {10, 124, 30, 144};
        c = Callout.place(end, start, 60, 40, 240, 320, 9, 7, 7, 17);
        check.ok("under a broken word's last piece", c.below && c.top == 153 && c.left == 7);
        c = Callout.place(end, start, 60, 170, 240, 320, 9, 7, 7, 17);
        check.ok("the roomier side if neither will do", c.below);
        Callout longer = Callout.place(high, high, 60, 40, 240, 320, 9, 7, 7, 17).to(85);
        check.ok("its far edge moved", longer.top == 39 && longer.bottom == 85 && longer.tip == 120);
        longer = Callout.place(low, low, 226, 40, 240, 320, 9, 7, 7, 17).to(226);
        check.ok("the top one over a word", longer.top == 226 && longer.bottom == 271 && longer.left == 7);
        check.same("its room", 160f, Callout.room(100, 144, 320, 9, 7));
    }

    private static void write(File file, String text) throws IOException {
        FileOutputStream out = new FileOutputStream(file);
        out.write(text.getBytes(Charset.forName("UTF-8")));
        out.close();
    }

    private static void remove(File file) {
        File[] children = file.listFiles();
        if (children != null) for (File child : children) remove(child);
        file.delete();
    }
}
