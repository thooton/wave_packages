package com.canvas.xp3.data;

import java.net.URI;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

/**
 * What an assignment's PDF says around the instructions: the facts a student
 * would otherwise piece together from the page (class, teacher, due date,
 * points, how it is turned in), the file's name, and the full address of
 * each link, since a PDF read on the tablet can't be followed back here.
 *
 * The PDF is for reading long instructions somewhere bigger than the phone,
 * so every fact is spelled out in full: "Tuesday, October 20, 2026 at
 * 11:59 PM" rather than the page's "Tue, Oct 20".
 */
public final class Printout {

    private Printout() {}

    /** One labelled line in the PDF's fact table. */
    public static final class Fact {
        public final String label;
        public final String value;

        public Fact(String label, String value) {
            this.label = label;
            this.value = value;
        }
    }

    /**
     * The fact table, top to bottom. `status` is the page's own status word
     * ("Assigned", "Missing", "Marked done"…), which depends on the planner
     * and the clock the screen already consulted. `course` and `detail` may
     * be null.
     */
    public static List<Fact> facts(Assignment work, Course course, Detail detail, String status) {
        List<Fact> out = new ArrayList<>();
        out.add(new Fact("Class", className(work, course)));
        if (course != null && course.teachers != null && !course.teachers.isEmpty()) {
            out.add(new Fact(course.teachers.size() == 1 ? "Teacher" : "Teachers", join(course.teachers, ", ")));
        }
        out.add(new Fact("Due", work.due == null ? "No due date" : when(work.due.longValue())));
        if (work.points > 0) out.add(new Fact("Points", Assignment.number(work.points)));
        String grade = work.gradeChip();
        if (grade != null && (work.returned || work.excused)) out.add(new Fact("Grade", grade));
        if (status != null) out.add(new Fact("Status", status));
        if (work.turnedIn != null) out.add(new Fact("Turned in", when(work.turnedIn.longValue())));
        String how = turnIn(work);
        if (how != null) out.add(new Fact("Turn in", how));
        if (detail != null && !detail.extensions.isEmpty()) {
            List<String> kinds = new ArrayList<>();
            for (String kind : detail.extensions) kinds.add(kind.toUpperCase(Locale.US));
            out.add(new Fact("File types", join(kinds, ", ")));
        }
        if (work.attemptsAllowed > 0) {
            out.add(new Fact("Tries", work.attempts + " of " + work.attemptsAllowed + " used"));
        }
        return out;
    }

    /** "THF 101 · Thermofluids", or the course's name alone when its code is the same. */
    static String className(Assignment work, Course course) {
        if (course == null) return work.course == null || work.course.trim().length() == 0 ? "Canvas" : work.course;
        String code = course.code == null ? "" : course.code.trim();
        String title = course.title == null ? "" : course.title.trim();
        if (code.length() == 0) return title.length() == 0 ? "Canvas" : title;
        if (title.length() == 0 || title.equalsIgnoreCase(code)) return code;
        return code + " · " + title;
    }

    /** "Tuesday, October 20, 2026 at 11:59 PM". */
    static String when(long at) {
        return Dates.fullDay(at) + " at " + Dates.time(at);
    }

    /**
     * How the work is handed in, in words: "Typed answer, file upload or
     * link", "On paper", "Nothing to turn in". Null for a record an older
     * version cached without its submission types.
     */
    static String turnIn(Assignment work) {
        if (work.kinds.isEmpty()) return null;
        List<String> ways = new ArrayList<>();
        for (String kind : work.kinds) {
            String way = null;
            if (Assignment.TEXT.equals(kind)) way = "typed answer";
            else if (Assignment.UPLOAD.equals(kind)) way = "file upload";
            else if (Assignment.URL.equals(kind)) way = "link";
            else if (Assignment.QUIZ.equals(kind)) way = "quiz";
            else if (Assignment.DISCUSSION.equals(kind)) way = "discussion post";
            else if (Assignment.ON_PAPER.equals(kind)) way = "on paper";
            else if ("media_recording".equals(kind)) way = "recording";
            else if ("external_tool".equals(kind)) way = "on a computer";
            if (way != null && !ways.contains(way)) ways.add(way);
        }
        if (ways.isEmpty()) return Assignment.NONE.equals(work.kinds.get(0)) ? "Nothing to turn in" : null;
        StringBuilder out = new StringBuilder();
        for (int i = 0; i < ways.size(); i++) {
            if (i > 0) out.append(i == ways.size() - 1 ? " or " : ", ");
            out.append(ways.get(i));
        }
        return Character.toUpperCase(out.charAt(0)) + out.substring(1);
    }

    /**
     * The PDF's file name before the Downloads folder cleans it: the
     * assignment's title and its class code, so two classes' "Homework 3"
     * stay apart on the tablet.
     */
    public static String fileName(Assignment work, Course course) {
        String title = work.title == null ? "" : work.title.trim();
        if (title.length() == 0) title = "Assignment";
        String code = course == null || course.code == null ? "" : course.code.trim();
        return (code.length() == 0 ? title : title + " - " + code) + ".pdf";
    }

    /**
     * A link in the instructions as a full address someone could type in,
     * resolved against the page it came from; null for anything that isn't
     * a web or mail address (a fragment, a script, a broken target).
     */
    public static String address(String target, URI base) {
        if (target == null || target.trim().length() == 0) return null;
        try {
            URI uri = new URI(target.trim());
            if (!uri.isAbsolute() && base != null) uri = base.resolve(uri);
            String scheme = uri.getScheme() == null ? "" : uri.getScheme().toLowerCase(Locale.US);
            if (scheme.equals("mailto")) return uri.toString();
            if (!scheme.equals("https") && !scheme.equals("http")) return null;
            if (uri.getHost() == null) return null;
            return uri.toString();
        } catch (java.net.URISyntaxException | IllegalArgumentException e) {
            return null;
        }
    }

    private static String join(List<String> parts, String between) {
        StringBuilder out = new StringBuilder();
        for (String part : parts) {
            if (out.length() > 0) out.append(between);
            out.append(part);
        }
        return out.toString();
    }
}
