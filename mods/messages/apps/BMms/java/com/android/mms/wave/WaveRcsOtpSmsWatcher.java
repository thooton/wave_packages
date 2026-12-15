package com.android.mms.wave;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.database.Cursor;
import android.net.Uri;
import android.os.Handler;
import android.os.HandlerThread;
import android.provider.Telephony;
import android.telephony.SmsMessage;
import android.text.TextUtils;
import android.util.Log;

import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.TimeUnit;

/**
 * Catches the one-time password a carrier's RCS server texts during first-time provisioning
 * (GSMA RCC.14). Listens for SMS_RECEIVED while armed and also scans the inbox, so the code is
 * found whichever app is the default SMS app at the time. Only messages that arrive after the
 * watcher is armed are considered.
 */
final class WaveRcsOtpSmsWatcher implements WaveRcsAcsClient.OtpSource {
    private static final String TAG = "WaveRcsOtp";

    private final Context ctx;
    private final WaveRcsOtpParser parser;
    private final LinkedBlockingQueue<String> codes = new LinkedBlockingQueue<String>();
    private final List<String> matchedBodies = new ArrayList<String>();
    private final long createdAtMs = System.currentTimeMillis();
    private volatile long armedAtMs = System.currentTimeMillis();
    private HandlerThread thread;
    private BroadcastReceiver receiver;

    WaveRcsOtpSmsWatcher(Context ctx, String carrierOtpPattern, int otpLength) {
        this.ctx = ctx.getApplicationContext();
        this.parser = new WaveRcsOtpParser(carrierOtpPattern, otpLength);
    }

    void start() {
        thread = new HandlerThread("WaveRcsOtp");
        thread.start();
        receiver = new BroadcastReceiver() {
            @Override
            public void onReceive(Context context, Intent intent) {
                try {
                    SmsMessage[] msgs = Telephony.Sms.Intents.getMessagesFromIntent(intent);
                    if (msgs == null) return;
                    StringBuilder body = new StringBuilder();
                    for (SmsMessage m : msgs) {
                        if (m != null && m.getMessageBody() != null) body.append(m.getMessageBody());
                    }
                    offer(body.toString());
                } catch (Throwable t) {
                    Log.w(TAG, "SMS parse failed: " + t);
                }
            }
        };
        IntentFilter f = new IntentFilter(Telephony.Sms.Intents.SMS_RECEIVED_ACTION);
        f.setPriority(IntentFilter.SYSTEM_HIGH_PRIORITY - 1);
        ctx.registerReceiver(receiver, f, null, new Handler(thread.getLooper()));
    }

    void stop() {
        try { if (receiver != null) ctx.unregisterReceiver(receiver); } catch (Throwable ignored) {}
        receiver = null;
        if (thread != null) thread.quitSafely();
        thread = null;
    }

    @Override
    public void reset() {
        codes.clear();
        armedAtMs = System.currentTimeMillis() - 1000L;
    }

    @Override
    public String awaitOtp(long timeoutMs) throws InterruptedException {
        long deadline = System.currentTimeMillis() + timeoutMs;
        while (System.currentTimeMillis() < deadline) {
            String c = codes.poll(2, TimeUnit.SECONDS);
            if (c != null) return c;
            String fromInbox = scanInbox();
            if (fromInbox != null) return fromInbox;
        }
        return null;
    }

    /**
     * Removes the verification texts this setup caused, so they don't linger in the user's
     * conversations. Only exact bodies matched during this run, received after it started.
     */
    void deleteMatchedMessages() {
        List<String> bodies;
        synchronized (matchedBodies) {
            bodies = new ArrayList<String>(matchedBodies);
        }
        for (String body : bodies) {
            try {
                int n = ctx.getContentResolver().delete(Uri.parse("content://sms"),
                        "body = ? AND date >= ?", new String[]{body, String.valueOf(createdAtMs - 5000L)});
                Log.i(TAG, "removed " + n + " verification SMS");
            } catch (Throwable t) {
                Log.w(TAG, "could not remove verification SMS: " + t);
            }
        }
    }

    private String scanInbox() {
        Cursor c = null;
        try {
            c = ctx.getContentResolver().query(Uri.parse("content://sms/inbox"),
                    new String[]{"body"}, "date >= ?", new String[]{String.valueOf(armedAtMs)},
                    "date DESC");
            while (c != null && c.moveToNext()) {
                String code = extract(c.getString(0));
                if (code != null) {
                    remember(c.getString(0));
                    return code;
                }
            }
        } catch (Throwable t) {
            Log.w(TAG, "inbox scan failed: " + t);
        } finally {
            if (c != null) c.close();
        }
        return null;
    }

    private void offer(String body) {
        String code = extract(body);
        if (code != null) {
            remember(body);
            codes.offer(code);
        }
    }

    private void remember(String body) {
        synchronized (matchedBodies) {
            if (!matchedBodies.contains(body)) matchedBodies.add(body);
        }
    }

    /** Returns the code (digits) in a carrier verification text, or null if it isn't one. */
    String extract(String body) {
        return parser.extract(body);
    }
}
