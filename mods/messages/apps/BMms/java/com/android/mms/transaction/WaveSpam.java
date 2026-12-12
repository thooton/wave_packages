package com.android.mms.transaction;

import android.content.ContentValues;
import android.content.Context;
import android.content.SharedPreferences;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteOpenHelper;
import android.telephony.SmsMessage;
import android.util.Log;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.TreeSet;

/** SMS quarantine: nothing in this database is visible to the stock provider or notifications. */
public final class WaveSpam extends SQLiteOpenHelper {
    private static final String TAG = "WaveSpam";
    private static final int PAGE_SIZE = 25;
    private static final int MAX_NUMBERS = 250;
    public static final int MAX_LIST_CHARS = 8000;
    private static volatile WaveSpam instance;
    private final SharedPreferences preferences;
    private volatile Rules rules;

    private WaveSpam(Context app) {
        super(app, "wave_spam.db", null, 1);
        setWriteAheadLoggingEnabled(true);
        preferences = app.getSharedPreferences("wave_spam", Context.MODE_PRIVATE);
        rules = new Rules(preferences.getBoolean("enabled", true),
                parseNumbers(preferences.getString("numbers", "")));
    }

    public static WaveSpam get(Context context) {
        WaveSpam current = instance;
        if (current != null) return current;
        synchronized (WaveSpam.class) {
            if (instance == null) instance = new WaveSpam(context.getApplicationContext());
            return instance;
        }
    }

    /** Called on SmsReceiverService's receive worker, after the iMessage registration hook. */
    public static boolean quarantineSms(Context context, SmsMessage[] parts) {
        try {
            WaveSpam spam = get(context);
            Rules snapshot = spam.rules;
            if (!snapshot.enabled || snapshot.numbers.length == 0
                    || parts == null || parts.length == 0 || parts[0] == null) return false;
            SmsMessage first = parts[0];
            String from = first.getOriginatingAddress();
            String key = numberKey(from);
            if (key == null || Arrays.binarySearch(snapshot.numbers, key) < 0) return false;

            StringBuilder body = new StringBuilder();
            for (SmsMessage part : parts) {
                // Don't swallow a malformed or mixed-sender delivery; let the stock path handle it.
                if (part == null || !from.equals(part.getOriginatingAddress())) return false;
                String text = part.getDisplayMessageBody();
                if (text != null) body.append(text);
            }
            ContentValues row = new ContentValues(4);
            row.put("sender", from);
            row.put("received", System.currentTimeMillis());
            row.put("sent", first.getTimestampMillis());
            row.put("body", body.toString());
            spam.getWritableDatabase().insertOrThrow("messages", null, row);
            return true; // Consume only after the insert succeeds. No stock popup, sound or thread.
        } catch (RuntimeException e) {
            // Storage full, locked or unavailable must not lose the message.
            Log.w(TAG, "Could not check or save SMS spam; using the regular inbox", e);
            return false;
        }
    }

    /** Exact whole numbers, ignoring presentation punctuation, never matching a suffix. */
    static String numberKey(String raw) {
        if (raw == null || raw.length() > 48) return null;
        StringBuilder clean = null; // Most incoming addresses are already canonical.
        int digits = 0;
        boolean international = false;
        for (int i = 0; i < raw.length(); i++) {
            char c = raw.charAt(i);
            if (c >= '0' && c <= '9') {
                if (++digits > 15) return null;
            } else if (c == '+' && !international && digits == 0) {
                international = true;
            } else if (c == ' ' || c == '-' || c == '(' || c == ')' || c == '.') {
                if (clean == null) clean = new StringBuilder(16).append(raw, 0, i);
                continue;
            } else {
                return null;
            }
            if (clean != null) clean.append(c);
        }
        if (digits < 3) return null;
        return clean == null ? raw : clean.toString();
    }

    private static String[] parseNumbers(String text) {
        if (text.isEmpty()) return new String[0];
        if (text.length() > MAX_LIST_CHARS) throw new IllegalArgumentException("List is too long");
        TreeSet<String> numbers = new TreeSet<>();
        for (String line : text.split("\n")) {
            String trimmed = line.trim();
            if (trimmed.isEmpty()) continue;
            String key = numberKey(trimmed);
            if (key == null) throw new IllegalArgumentException("Enter one numeric sender per line");
            numbers.add(key);
        }
        if (numbers.size() > MAX_NUMBERS) {
            throw new IllegalArgumentException("Use at most " + MAX_NUMBERS + " numbers");
        }
        return numbers.toArray(new String[0]);
    }

    public static final class Rules {
        public final boolean enabled;
        private final String[] numbers;

        private Rules(boolean enabled, String[] numbers) {
            this.enabled = enabled;
            this.numbers = numbers;
        }

        public String numbersText() {
            return String.join("\n", numbers);
        }
    }

    public Rules rules() {
        return rules;
    }

    public void saveRules(boolean enabled, String text) {
        Rules updated = new Rules(enabled, parseNumbers(text));
        if (!preferences.edit().putBoolean("enabled", enabled)
                .putString("numbers", updated.numbersText()).commit()) {
            throw new IllegalStateException("Could not save spam settings");
        }
        rules = updated;
    }

    @Override public void onCreate(SQLiteDatabase db) {
        db.execSQL("CREATE TABLE messages (_id INTEGER PRIMARY KEY AUTOINCREMENT, "
                + "sender TEXT NOT NULL, received INTEGER NOT NULL, sent INTEGER NOT NULL, "
                + "body TEXT NOT NULL)");
    }

    @Override public void onUpgrade(SQLiteDatabase db, int oldVersion, int newVersion) {
        throw new IllegalStateException("Unsupported spam database schema");
    }

    public static final class Message {
        public final long id;
        public final String sender;
        public final long received;
        public final String body;

        private Message(Cursor row) {
            id = row.getLong(0);
            sender = row.getString(1);
            received = row.getLong(2);
            body = row.getString(3);
        }
    }

    public static final class Page {
        public final List<Message> messages;
        public final boolean hasOlder;

        private Page(List<Message> messages, boolean hasOlder) {
            this.messages = messages;
            this.hasOlder = hasOlder;
        }
    }

    public Page page(long before) {
        List<Message> messages = new ArrayList<>(PAGE_SIZE);
        try (Cursor rows = getReadableDatabase().query("messages",
                new String[] {"_id", "sender", "received", "substr(body,1,96)"},
                before == 0 ? null : "_id < ?", before == 0 ? null : new String[] {Long.toString(before)},
                null, null, "_id DESC", Integer.toString(PAGE_SIZE + 1))) {
            while (messages.size() < PAGE_SIZE && rows.moveToNext()) messages.add(new Message(rows));
            return new Page(messages, rows.moveToNext());
        }
    }

    public Message message(long id) {
        try (Cursor row = getReadableDatabase().query("messages",
                new String[] {"_id", "sender", "received", "body"},
                "_id = ?", new String[] {Long.toString(id)}, null, null, null)) {
            return row.moveToFirst() ? new Message(row) : null;
        }
    }

    public void delete(long id) {
        getWritableDatabase().delete("messages", "_id = ?", new String[] {Long.toString(id)});
    }
}
