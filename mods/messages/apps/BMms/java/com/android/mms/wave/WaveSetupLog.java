package com.android.mms.wave;

import android.content.Context;
import android.content.pm.PackageInfo;
import android.os.Build;

import java.io.PrintWriter;
import java.io.StringWriter;
import java.text.SimpleDateFormat;
import java.util.ArrayDeque;
import java.util.Date;
import java.util.Locale;

/**
 * Bounded, in-memory diagnostic trail for the Modern messaging setup screens. It keeps the
 * setup attempt's steps and failure details available after the worker stops, without tokens,
 * phone numbers, SIM identifiers or unbounded growth.
 */
public final class WaveSetupLog {
    private static final int MAX_ENTRIES = 400;
    private static final int MAX_CHARS = 80000;
    private static final int MAX_ENTRY_CHARS = 12000;

    private final ArrayDeque<String> entries = new ArrayDeque<String>();
    private final SimpleDateFormat stamp = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss.SSS", Locale.US);
    private int chars;

    public static String deviceHeader(Context ctx, String flow) {
        String appVersion = "";
        try {
            PackageInfo info = ctx.getPackageManager().getPackageInfo(ctx.getPackageName(), 0);
            if (info != null && info.versionName != null) appVersion = info.versionName;
        } catch (Throwable ignored) {
        }
        return "Flow: " + flow
                + "\nDevice: " + Build.MANUFACTURER + " " + Build.MODEL
                + "\nAndroid: " + Build.VERSION.RELEASE + " (API " + Build.VERSION.SDK_INT + ")"
                + (appVersion.isEmpty() ? "" : "\nMessages: " + appVersion);
    }

    public synchronized void begin(String header) {
        entries.clear();
        chars = 0;
        add(header);
    }

    public synchronized void add(String message) {
        String body = message == null ? "" : message;
        if (body.length() > MAX_ENTRY_CHARS) {
            body = body.substring(0, MAX_ENTRY_CHARS) + "\n… truncated";
        }
        String line = stamp.format(new Date()) + " " + body;
        entries.addLast(line);
        chars += line.length() + 1;
        while (entries.size() > MAX_ENTRIES || (chars > MAX_CHARS && entries.size() > 1)) {
            String old = entries.removeFirst();
            chars -= old.length() + 1;
        }
    }

    public synchronized void add(String message, Throwable error) {
        add(message + (error == null ? "" : "\n" + trace(error)));
    }

    public synchronized String text() {
        if (entries.isEmpty()) return "";
        StringBuilder out = new StringBuilder(Math.max(64, chars));
        for (String entry : entries) {
            if (out.length() > 0) out.append('\n');
            out.append(entry);
        }
        return out.toString();
    }

    private static String trace(Throwable error) {
        StringWriter out = new StringWriter();
        PrintWriter writer = new PrintWriter(out);
        error.printStackTrace(writer);
        writer.flush();
        return out.toString().trim();
    }
}
