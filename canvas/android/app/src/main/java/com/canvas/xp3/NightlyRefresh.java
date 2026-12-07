package com.canvas.xp3;

import android.app.job.JobInfo;
import android.app.job.JobParameters;
import android.app.job.JobScheduler;
import android.app.job.JobService;
import android.content.ComponentName;
import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.os.PersistableBundle;

import com.canvas.xp3.data.Reminders.Slot;
import com.xp3.common.ui.Setup;

import java.io.IOException;
import java.time.ZoneId;

/** A scheduled sync can outlast a broadcast's short execution budget. */
public final class NightlyRefresh extends JobService {

    private static final int JOB = 8;
    private final Handler main = new Handler(Looper.getMainLooper());
    private Thread worker;

    static void schedule(Context context, long at, String setup) {
        JobScheduler scheduler = context.getSystemService(JobScheduler.class);
        if (scheduler == null) return;
        PersistableBundle extras = new PersistableBundle();
        extras.putLong(Alarms.AT, at);
        extras.putString(Alarms.SETUP, setup);
        scheduler.schedule(new JobInfo.Builder(JOB, new ComponentName(context, NightlyRefresh.class))
            .setRequiredNetworkType(JobInfo.NETWORK_TYPE_ANY)
            .setExtras(extras)
            .build());
    }

    static void cancel(Context context) {
        JobScheduler scheduler = context.getSystemService(JobScheduler.class);
        if (scheduler != null) scheduler.cancel(JOB);
    }

    @Override
    public boolean onStartJob(JobParameters params) {
        worker = new Thread(() -> {
            Thread run = Thread.currentThread();
            try {
                refresh(params.getExtras());
            } finally {
                main.post(() -> {
                    if (worker != run) return;
                    worker = null;
                    jobFinished(params, false);
                });
            }
        }, "canvas-nightly-refresh");
        worker.start();
        return true;
    }

    @Override
    public boolean onStopJob(JobParameters params) {
        if (worker != null) worker.interrupt();
        worker = null;
        return false;
    }

    private boolean current(PersistableBundle extras) {
        return !Thread.currentThread().isInterrupted()
            && Slot.REFRESH.due(extras.getLong(Alarms.AT), System.currentTimeMillis(), ZoneId.systemDefault())
            && Setup.stamp(this).equals(extras.getString(Alarms.SETUP));
    }

    private void refresh(PersistableBundle extras) {
        if (!current(extras)) return;
        Backend backend = Backend.open(this);
        if (!Alarms.enabled(backend)) return;
        try {
            backend.refreshNightly(() -> current(extras) && Alarms.enabled(backend));
        } catch (IOException e) {
            // The reminder uses the last available cache if Canvas can't be reached.
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
        }
    }
}
