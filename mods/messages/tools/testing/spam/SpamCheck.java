package com.android.mms.transaction;

import android.app.Activity;
import android.app.Instrumentation;
import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.content.Context;
import android.database.sqlite.SQLiteDatabase;
import android.os.Bundle;
import android.os.SystemClock;
import android.telephony.SmsMessage;

import java.lang.reflect.Method;
import java.util.Arrays;
import java.util.Locale;

/** Runs production quarantine on API 27. Normal inbox/notification is a fixture, not BMms. */
public final class SpamCheck extends Instrumentation {
    private static final String LISTED = "+12025550101";
    private static final String OTHER = "+12025550109";
    private static final int MESSAGES = 300;
    private static final int ROUNDS = 6;
    private static final String PART_TWO = "Long multipart message, part two, still kept in full.";
    private Bundle options;
    private Context context;
    private NotificationManager notifications;
    private SQLiteDatabase inbox;
    private WaveSpam spam;
    private int sequence;

    @Override public void onCreate(Bundle args) {
        super.onCreate(args);
        options = args;
        start();
    }

    @Override public void onStart() {
        Bundle result = new Bundle();
        try {
            context = getTargetContext();
            notifications = context.getSystemService(NotificationManager.class);
            notifications.createNotificationChannel(new NotificationChannel(
                    "test", "Test", NotificationManager.IMPORTANCE_LOW));
            inbox = context.openOrCreateDatabase("normal_fixture.db", Context.MODE_PRIVATE, null);
            inbox.enableWriteAheadLogging();
            inbox.execSQL("CREATE TABLE IF NOT EXISTS inbox (thread INTEGER, body TEXT)");
            inbox.execSQL("CREATE INDEX IF NOT EXISTS thread_index ON inbox (thread)");
            spam = WaveSpam.get(context);
            if ("benchmark".equals(options.getString("mode"))) {
                result.putString("stream", "\n" + benchmark());
            } else {
                regression();
                result.putString("stream", "\nSpam regression passed (API "
                        + android.os.Build.VERSION.SDK_INT + ")\n");
            }
            finish(Activity.RESULT_OK, result);
        } catch (Exception | AssertionError e) {
            result.putString("stream", "\n" + android.util.Log.getStackTraceString(e));
            finish(Activity.RESULT_CANCELED, result);
        }
    }

    private static SmsMessage[] sms(String sender, String... body) throws Exception {
        Method encode = Class.forName("SmsInject").getMethod("buildDeliverPdu", String.class, String.class);
        SmsMessage[] out = new SmsMessage[body.length];
        for (int i = 0; i < body.length; i++) {
            out[i] = SmsMessage.createFromPdu((byte[]) encode.invoke(null, sender, body[i]), "3gpp");
            check(out[i] != null, "fixture PDU decoded");
        }
        return out;
    }

    private boolean receive(SmsMessage[] parts, boolean hook, boolean notify) {
        if (hook && WaveSpam.quarantineSms(context, parts)) return true;
        inbox.execSQL("INSERT INTO inbox VALUES (?,?)", new Object[] {sequence++ % 1200,
                parts[0].getDisplayMessageBody()});
        if (notify) notifications.notify(sequence, new Notification.Builder(context, "test")
                .setSmallIcon(android.R.drawable.ic_dialog_email).setContentTitle("Normal SMS")
                .setContentText(parts[0].getDisplayMessageBody()).build());
        return false;
    }

    private long normalCount() {
        return android.database.DatabaseUtils.longForQuery(inbox, "SELECT count(*) FROM inbox", null);
    }

    private void awaitNotifications(int count, String name) {
        long deadline = SystemClock.uptimeMillis() + 4000;
        int active;
        do {
            active = notifications.getActiveNotifications().length;
            if (active == count) return;
            SystemClock.sleep(20);
        } while (SystemClock.uptimeMillis() < deadline);
        throw new AssertionError(name + ": expected " + count + ", saw " + active);
    }

    private void regression() throws Exception {
        final SmsMessage[] listed = sms(LISTED, "Test part one. ", PART_TWO, PART_TWO);
        final SmsMessage[] other = sms(OTHER, "Regular text");
        final String full = "Test part one. " + PART_TWO + PART_TWO;
        check(spam.rules().enabled, "filter defaults on");
        check(spam.rules().numbersText().isEmpty(), "no unverified bundled data");
        check(spam.page(0).messages.isEmpty(), "empty store");
        check(normalCount() == 0, "empty normal fixture");
        check(!receive(listed, true, true), "empty list must not filter");
        awaitNotifications(1, "normal delivery notifies");
        spam.saveRules(true, "+1 (202) 555-0101\r\n" + LISTED);
        check(spam.rules().numbersText().equals(LISTED), "normalization and deduplication");
        check(receive(listed, true, true), "listed multipart SMS quarantined");
        check(notifications.getActiveNotifications().length == 1, "no additional notification");
        check(normalCount() == 1, "quarantine bypasses normal inbox");
        WaveSpam.Message row = spam.page(0).messages.get(0);
        check(row.body.length() == 96, "only a bounded preview on the list");
        check(spam.message(row.id).body.equals(full), "whole multipart body on open");
        check(!receive(other, true, true), "unlisted still normal");
        awaitNotifications(2, "unlisted still notifies");
        check(!WaveSpam.quarantineSms(context, sms("2025550101", "Not a suffix match")), "no suffix match");
        check(!WaveSpam.quarantineSms(context, new SmsMessage[] {listed[0], other[0]}), "fail open on mixed sender");
        try {
            spam.saveRules(false, "123abc");
            throw new AssertionError("accepted invalid number");
        } catch (IllegalArgumentException expected) {
            check(spam.rules().enabled, "invalid edit not applied");
        }
        spam.saveRules(false, LISTED);
        check(!receive(listed, true, true), "disabled restores regular receive");
        awaitNotifications(3, "disabled restores notification");
        check(normalCount() == 3, "normal received only expected messages");
        check(spam.page(0).messages.size() == 1, "disable preserves spam without growing it");
        spam.saveRules(true, LISTED);
        for (int i = 0; i < 30; i++) check(receive(listed, true, true), "re-enabled routes burst to spam");
        WaveSpam.Page first = spam.page(0);
        check(first.messages.size() == 25 && first.hasOlder, "bounded first page and Older");
        WaveSpam.Page second = spam.page(first.messages.get(24).id);
        check(second.messages.size() == 6 && !second.hasOlder, "stable page boundary");
        spam.delete(row.id);
        check(spam.message(row.id) == null, "delete only selected spam row");
        check(normalCount() == 3 && notifications.getActiveNotifications().length == 3, "burst stays silent and separate");
        spam.getWritableDatabase().execSQL("CREATE TRIGGER fixture_fail BEFORE INSERT ON messages "
                + "BEGIN SELECT RAISE(ABORT, 'fixture storage failure'); END;");
        try {
            check(!receive(listed, true, true), "failed quarantine falls back to regular delivery");
            awaitNotifications(4, "failed quarantine still notifies");
            check(normalCount() == 4 && spam.page(0).messages.size() == 25,
                    "failure fallback only writes normal inbox");
        } finally {
            spam.getWritableDatabase().execSQL("DROP TRIGGER fixture_fail");
        }
        notifications.cancelAll();
    }

    private String benchmark() throws Exception {
        check(normalCount() == 0, "benchmark needs fresh app data");
        StringBuilder rules = new StringBuilder();
        // 25 reserved 555-01xx numbers in each of ten area codes. Fixture only; never bundled.
        for (int area : new int[] {202, 212, 213, 214, 215, 216, 217, 218, 219, 220}) {
            for (int i = 0; i < 25; i++) {
                if (rules.length() != 0) rules.append('\n');
                rules.append(String.format(Locale.US, "+1%d55501%02d", area, i));
            }
        }
        SmsMessage[][] misses = new SmsMessage[MESSAGES][];
        for (int i = 0; i < misses.length; i++) {
            String sender = String.format(Locale.US, "+120255501%02d", 30 + i % 70);
            misses[i] = sms(sender, "Short test text from a normal sender, about one line.");
        }
        SmsMessage[] hit = sms(LISTED, "Short test text from a listed sender.");
        inbox.beginTransaction();
        try {
            for (int i = 0; i < 20000; i++) receive(misses[i % MESSAGES], false, false);
            inbox.setTransactionSuccessful();
        } finally {
            inbox.endTransaction();
        }
        spam.saveRules(true, rules.toString());
        // Warm both code paths and seed the Spam DB, outside all timing windows.
        for (int i = 0; i < 600; i++) receive(misses[i % MESSAGES], (i & 1) != 0, false);
        for (int i = 0; i < 2000; i++) receive(hit, true, false);
        long[][] ns = new long[3][ROUNDS * MESSAGES];
        for (int round = 0; round < ROUNDS; round++) {
            for (int i = 0; i < 3; i++) {
                int arm = (round + i) % 3; // Rotate arm order to reduce load/order bias.
                spam.saveRules(arm != 2, rules.toString());
                for (int n = 0; n < MESSAGES; n++) {
                    long start = SystemClock.elapsedRealtimeNanos();
                    boolean diverted = receive(misses[n], arm != 0, false);
                    ns[arm][round * MESSAGES + n] = SystemClock.elapsedRealtimeNanos() - start;
                    check(!diverted, "benchmark misses stay normal");
                }
            }
        }
        long[] hitNs = new long[MESSAGES];
        spam.saveRules(true, rules.toString());
        for (int i = 0; i < hitNs.length; i++) {
            long start = SystemClock.elapsedRealtimeNanos();
            check(receive(hit, true, false), "benchmark hit diverted");
            hitNs[i] = SystemClock.elapsedRealtimeNanos() - start;
        }
        return summary("control (no hook)", ns[0]) + summary("enabled, miss", ns[1])
                + summary("disabled", ns[2]) + summary("enabled, saved to Spam", hitNs);
    }

    private static String summary(String name, long[] ns) {
        Arrays.sort(ns);
        return String.format(Locale.US, "%s: n=%d median=%.3fms p95=%.3fms\n", name, ns.length,
                ns[ns.length / 2] / 1e6, ns[(int) Math.ceil(ns.length * .95) - 1] / 1e6);
    }

    private static void check(boolean condition, String name) {
        if (!condition) throw new AssertionError(name);
    }
}
