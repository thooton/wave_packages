package com.canvas.xp3;

import android.app.AlarmManager;
import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;

import com.canvas.xp3.data.Assignment;
import com.canvas.xp3.data.Prefs;
import com.canvas.xp3.data.Reminders;
import com.canvas.xp3.data.Reminders.Slot;
import com.canvas.xp3.data.Sync;
import com.canvas.xp3.data.Terms;
import com.xp3.common.ui.Setup;

import java.time.ZoneId;
import java.util.List;

/** Two independent one-shot alarms, recalculated as local wall-clock times each day. */
public final class Alarms extends BroadcastReceiver {

    static final String CHANNEL = "reminders";
    static final String AT = "at";
    static final String SETUP = "setup";

    static void schedule(Context context, Backend backend, boolean reset) {
        AlarmManager alarms = context.getSystemService(AlarmManager.class);
        if (alarms == null) return;
        boolean enabled = enabled(backend);
        if (reset || !enabled) {
            for (Slot slot : Slot.values()) {
                PendingIntent old = pending(context, slot, PendingIntent.FLAG_NO_CREATE, 0, null);
                if (old != null) {
                    alarms.cancel(old);
                    old.cancel();
                }
            }
            NightlyRefresh.cancel(context);
        }
        if (!enabled) return;
        long now = System.currentTimeMillis();
        ZoneId zone = ZoneId.systemDefault();
        for (Slot slot : Slot.values()) {
            arm(context, alarms, slot, now, zone);
        }
    }

    static boolean enabled(Backend backend) {
        return backend.canvasReady() && !Prefs.OFF.equals(backend.prefs().reminders);
    }

    private static PendingIntent pending(Context context, Slot slot, int flags, long at, String setup) {
        Intent intent = new Intent(context, Alarms.class).setAction(slot.name());
        intent.putExtra(AT, at).putExtra(SETUP, setup);
        return PendingIntent.getBroadcast(context, 0, intent,
            flags | PendingIntent.FLAG_ONE_SHOT | PendingIntent.FLAG_IMMUTABLE);
    }

    private static void arm(Context context, AlarmManager alarms, Slot slot, long now, ZoneId zone) {
        // An ordinary app launch must not replace an alarm Android is about to deliver.
        if (pending(context, slot, PendingIntent.FLAG_NO_CREATE, 0, null) != null) return;
        long at = slot.next(now, zone);
        PendingIntent alarm = pending(context, slot, 0, at, Setup.stamp(context));
        try {
            if (slot == Slot.REMINDER) {
                alarms.setExactAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, at, alarm);
            } else {
                // Two idle-exempt alarms 5 minutes apart compete for the same Doze quota.
                // Give that slot to the reminder; background network work may wait anyway.
                alarms.setExact(AlarmManager.RTC_WAKEUP, at, alarm);
            }
        } catch (SecurityException e) {
            // Some newer Android configurations disallow exact alarms.
            if (slot == Slot.REMINDER) alarms.setAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, at, alarm);
            else alarms.set(AlarmManager.RTC_WAKEUP, at, alarm);
        }
    }

    @Override
    public void onReceive(Context context, Intent intent) {
        Slot slot;
        if (Slot.REFRESH.name().equals(intent.getAction())) slot = Slot.REFRESH;
        else if (Slot.REMINDER.name().equals(intent.getAction())) slot = Slot.REMINDER;
        else return; // Alarms already armed by an older version have no action.

        Backend backend = Backend.open(context);
        if (!enabled(backend)) return;
        long now = System.currentTimeMillis();
        ZoneId zone = ZoneId.systemDefault();
        long at = intent.getLongExtra(AT, 0);
        AlarmManager alarms = context.getSystemService(AlarmManager.class);
        if (alarms != null) arm(context, alarms, slot, now, zone);
        String setup = Setup.stamp(context);
        if (!slot.due(at, now, zone) || !setup.equals(intent.getStringExtra(SETUP))) return;
        if (slot == Slot.REFRESH) NightlyRefresh.schedule(context, at, setup);
        else remind(context, backend, at, zone);
    }

    private static void remind(Context context, Backend backend, long at, ZoneId zone) {
        SharedPreferences history = context.getSharedPreferences("reminder_history", Context.MODE_PRIVATE);
        long day = Reminders.localDay(at, zone).toEpochDay();
        if (history.getLong("last_day", Long.MIN_VALUE) == day) return;
        Sync.Result known = backend.cached();
        if (known == null) return;
        List<Assignment> due = Reminders.due(at, zone, Terms.current(known, at), backend.prefs());
        if (due.isEmpty()) return;
        NotificationManager manager = context.getSystemService(NotificationManager.class);
        if (manager == null) return;
        manager.createNotificationChannel(new NotificationChannel(CHANNEL, "Reminders",
            NotificationManager.IMPORTANCE_DEFAULT));
        PendingIntent open = PendingIntent.getActivity(context, 1, new Intent(context, MainActivity.class),
            PendingIntent.FLAG_IMMUTABLE);
        String body = Reminders.text(due);
        manager.notify(1, new Notification.Builder(context, CHANNEL)
            .setSmallIcon(R.drawable.ic_bell)
            .setContentTitle(Reminders.title(due.size()))
            .setContentText(body)
            .setStyle(new Notification.BigTextStyle().bigText(body))
            .setContentIntent(open)
            .setAutoCancel(true)
            .build());
        history.edit().putLong("last_day", day).apply();
    }

    /** Android drops alarms at boot; clock and time-zone changes also invalidate their times. */
    public static final class Schedule extends BroadcastReceiver {
        @Override
        public void onReceive(Context context, Intent intent) {
            schedule(context, Backend.open(context), true);
            if (Intent.ACTION_BOOT_COMPLETED.equals(intent.getAction())) TurnInJob.schedule(context);
        }
    }
}
