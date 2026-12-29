package com.dreamingspanish.xp3;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.Service;
import android.content.Context;
import android.content.Intent;
import android.graphics.drawable.Icon;
import android.os.IBinder;

import com.dreamingspanish.xp3.catalog.Video;

/**
 * Keeps the app running while a lesson plays with no screen showing it, and
 * says so in a notification: OK on it opens the lesson, with controls to
 * skip lessons, pause or stop. Everything else is {@link Lesson}'s.
 */
public final class PlaybackService extends Service {

    private static final String CHANNEL = "playing";
    private static final int ID = 1;
    private static final String PREVIOUS = "previous";
    private static final String NEXT = "next";
    private static final String TOGGLE = "toggle";
    private static final String STOP = "stop";

    private static PlaybackService running;

    /** What the notification last said. */
    private Video video;
    private boolean playing;

    /** Called as the screen goes, while Android still lets the app start it. */
    static boolean start(Context context) {
        try {
            return context.startService(new Intent(context, PlaybackService.class)) != null;
        } catch (IllegalStateException e) {
            return false;
        }
    }

    /** Follows the lesson: there only while it carries on out of sight. */
    static void update(Context context, Lesson lesson) {
        if (!lesson.carrying()) context.stopService(new Intent(context, PlaybackService.class));
        else if (running != null && (running.playing != lesson.wanted() || running.video != lesson.video())) running.show(lesson);
    }

    @Override
    public int onStartCommand(Intent intent, int flags, int id) {
        running = this;
        Lesson lesson = Lesson.current();
        if (lesson == null || !lesson.carrying()) {
            stopSelf();
            return START_NOT_STICKY;
        }
        String action = intent == null ? null : intent.getAction();
        if (TOGGLE.equals(action)) lesson.toggle();
        else if (PREVIOUS.equals(action)) lesson.skip(false);
        else if (NEXT.equals(action)) lesson.skip(true);
        else if (STOP.equals(action)) lesson.stop();
        if (lesson.carrying()) show(lesson);
        return START_NOT_STICKY;
    }

    private void show(Lesson lesson) {
        video = lesson.video();
        playing = lesson.wanted();
        getSystemService(NotificationManager.class).createNotificationChannel(
            new NotificationChannel(CHANNEL, "Playing in the background", NotificationManager.IMPORTANCE_LOW));
        // As the launcher does: back to the lesson, on top of the feed.
        Intent open = new Intent(this, MainActivity.class).setAction(Intent.ACTION_MAIN)
            .addCategory(Intent.CATEGORY_LAUNCHER).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
        startForeground(ID, new Notification.Builder(this, CHANNEL)
            .setSmallIcon(R.drawable.ic_playing)
            .setContentTitle(video.title)
            .setContentText(playing ? "Playing" : "Paused")
            .setContentIntent(PendingIntent.getActivity(this, 0, open, 0))
            .setCategory(Notification.CATEGORY_TRANSPORT)
            .setVisibility(Notification.VISIBILITY_PUBLIC)
            .setShowWhen(false)
            .addAction(action(R.drawable.ic_previous, "Previous lesson", PREVIOUS))
            .addAction(action(playing ? R.drawable.ic_pause : R.drawable.ic_playing, playing ? "Pause" : "Play", TOGGLE))
            .addAction(action(R.drawable.ic_next, "Next lesson", NEXT))
            .addAction(action(R.drawable.ic_stop, "Stop", STOP))
            .setStyle(new Notification.MediaStyle().setMediaSession(lesson.token()).setShowActionsInCompactView(0, 1, 2))
            .build());
    }

    private Notification.Action action(int icon, String label, String what) {
        Intent intent = new Intent(this, PlaybackService.class).setAction(what);
        return new Notification.Action.Builder(Icon.createWithResource(this, icon), label,
            PendingIntent.getService(this, 0, intent, 0)).build();
    }

    @Override
    public void onDestroy() {
        running = null;
        // Android stopped it, not the lesson.
        Lesson lesson = Lesson.current();
        if (lesson != null && lesson.carrying()) lesson.stop();
        super.onDestroy();
    }

    @Override
    public IBinder onBind(Intent intent) {
        return null;
    }
}
