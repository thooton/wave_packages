package com.canvas.xp3.data;

import java.time.Instant;
import java.time.LocalDate;
import java.time.LocalTime;
import java.time.ZoneId;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;

/** The nightly schedule uses the phone's wall clock, independent of the Canvas display zone. */
public final class Reminders {

    private Reminders() {}

    public enum Slot {
        REFRESH(17, 55), REMINDER(18, 0);

        private final LocalTime time;

        Slot(int hour, int minute) {
            time = LocalTime.of(hour, minute);
        }

        public long next(long now, ZoneId zone) {
            LocalDate day = localDay(now, zone);
            long at = at(day, time, zone);
            return at > now ? at : at(day.plusDays(1), time, zone);
        }

        /** A delayed alarm still belongs to its original evening, never to a new day. */
        public boolean due(long scheduled, long now, ZoneId zone) {
            return now >= scheduled && scheduled == at(localDay(now, zone), time, zone);
        }
    }

    public static LocalDate localDay(long when, ZoneId zone) {
        return Instant.ofEpochMilli(when).atZone(zone).toLocalDate();
    }

    private static long at(LocalDate day, LocalTime time, ZoneId zone) {
        return day.atTime(time).atZone(zone).toInstant().toEpochMilli();
    }

    /** Open, unchecked work from 6 PM inclusive to 11:30 PM tomorrow exclusive. */
    public static List<Assignment> due(long reminderAt, ZoneId zone, Sync.Result known, Prefs prefs) {
        List<Assignment> due = new ArrayList<>();
        if (known == null || Prefs.OFF.equals(prefs.reminders)) return due;
        long end = at(localDay(reminderAt, zone).plusDays(1), LocalTime.of(23, 30), zone);
        for (Assignment item : known.work) {
            if (item.due != null && item.due >= reminderAt && item.due < end && !item.done
                && !known.checked.contains(item.assignmentId) && !prefs.quiet.contains(item.courseId)) {
                due.add(item);
            }
        }
        due.sort(Comparator.comparingLong(item -> item.due));
        return due;
    }

    public static String title(int count) {
        return count + (count == 1 ? " assignment due" : " assignments due");
    }

    public static String text(List<Assignment> due) {
        List<String> titles = new ArrayList<>();
        for (Assignment item : due) titles.add(item.title);
        return String.join("\n", titles);
    }
}
