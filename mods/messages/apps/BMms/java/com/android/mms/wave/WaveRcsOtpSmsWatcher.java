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
import android.os.SystemClock;
import android.util.Log;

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
    private final LinkedBlockingQueue<Match> codes = new LinkedBlockingQueue<Match>(4);
    private volatile long armedAtMs;
    private Match selected;
    private boolean accepted;

    private static final class Match {
        final String code, address, body;
        final long since;
        Match(String code, String address, String body, long since) {
            this.code = code;
            this.address = address;
            this.body = body;
            this.since = since;
        }
    }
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
                    if (msgs == null || msgs.length == 0 || msgs[0] == null) return;
                    StringBuilder body = new StringBuilder();
                    for (SmsMessage m : msgs) {
                        if (m != null && m.getMessageBody() != null) body.append(m.getMessageBody());
                    }
                    offer(msgs[0].getOriginatingAddress(), body.toString());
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
    public synchronized void reset() {
        codes.clear();
        selected = null;
        accepted = false;
        armedAtMs = System.currentTimeMillis();
    }

    @Override
    public String awaitOtp(long timeoutMs) throws InterruptedException {
        long deadline = SystemClock.elapsedRealtime() + timeoutMs;
        long remaining;
        while ((remaining = deadline - SystemClock.elapsedRealtime()) > 0) {
            Match m = codes.poll(Math.min(remaining, 2000L), TimeUnit.MILLISECONDS);
            if (m == null) m = scanInbox();
            if (m != null && m.since == armedAtMs) {
                selected = m;
                return m.code;
            }
        }
        return null;
    }

    @Override
    public void accepted() { accepted = true; }

    /** Only remove the text whose code the ACS accepted, never on a failed confirmation. */
    void deleteMatchedMessages() {
        Match m = selected;
        if (!accepted || m == null || m.address == null) return;
        Uri inbox = Uri.parse("content://sms/inbox");
        String where = "address = ? AND body = ? AND date >= ?";
        String[] args = new String[]{m.address, m.body, String.valueOf(m.since)};
        try (Cursor c = ctx.getContentResolver().query(inbox, new String[]{"_id"}, where, args, "_id ASC")) {
            if (c != null && c.moveToFirst()) {
                ctx.getContentResolver().delete(Uri.parse("content://sms/" + c.getLong(0)), null, null);
            }
        } catch (RuntimeException e) {
            Log.w(TAG, "Could not remove accepted RCS verification SMS");
        }
    }

    private Match scanInbox() {
        long since = armedAtMs;
        if (since == 0) return null;
        try (Cursor c = ctx.getContentResolver().query(Uri.parse("content://sms/inbox"),
                new String[]{"address", "body"}, "date >= ?", new String[]{String.valueOf(since)}, "_id ASC")) {
            while (c != null && c.moveToNext()) {
                String body = c.getString(1);
                String code = parser.extract(body);
                if (code != null) return new Match(code, c.getString(0), body, since);
            }
        } catch (RuntimeException e) {
            Log.w(TAG, "Could not read the inbox for RCS verification");
        }
        return null;
    }

    private synchronized void offer(String address, String body) {
        if (armedAtMs == 0) return;
        String code = parser.extract(body);
        if (code != null) codes.offer(new Match(code, address, body, armedAtMs));
    }
}
