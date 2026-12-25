package com.dreamingspanish.xp3;

import android.content.ActivityNotFoundException;
import android.content.Context;
import android.content.Intent;
import android.content.res.ColorStateList;
import android.media.AudioManager;
import android.media.MediaPlayer;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.TextView;
import android.widget.VideoView;

import com.dreamingspanish.xp3.catalog.Catalog;
import com.dreamingspanish.xp3.catalog.Playback;
import com.dreamingspanish.xp3.catalog.Video;
import com.xp3.common.ui.BaseActivity;
import com.xp3.common.ui.Family;
import com.xp3.common.ui.Ui;

import java.util.concurrent.ExecutorService;

/**
 * One video, full screen on black. OK plays and pauses; Left and Right go
 * back and forward 10 seconds (30 while held); Up and Down change the volume;
 * 1 to 9 go to that tenth of the video and 0 to its start; Back leaves,
 * remembering where. When Dreaming Spanish has no stream the phone can play
 * for it (or wants a sign-in first), its own page is opened instead.
 */
public final class PlayerActivity extends BaseActivity {

    private static final int SHOWN_FOR = 3000;
    private static final int STEP = 10000;
    private static final int LONG_STEP = 30000;

    static Intent intent(Context context, Video video) {
        Source.open(video);
        Intent intent = new Intent(context, PlayerActivity.class);
        String fixture = Source.fixtureMode();
        if (fixture != null) intent.putExtra(Source.EXTRA_FIXTURE, fixture);
        return intent;
    }

    /** Hands the video's own page to whatever on the phone opens web pages; false if nothing does. */
    static boolean openPage(Context context, String url) {
        if (url == null) return false;
        try {
            context.startActivity(new Intent(Intent.ACTION_VIEW, Uri.parse(url)));
            return true;
        } catch (ActivityNotFoundException | SecurityException e) {
            return false;
        }
    }

    private final ExecutorService worker = Ui.worker("dreaming-play");
    private final Handler main = new Handler(Looper.getMainLooper());
    private Video video;
    private History history;
    private Catalog catalog;

    private FrameLayout root;
    private VideoView player;
    private View top;
    private View bottom;
    private ProgressBar bar;
    private TextView clock;
    private TextView paused;
    private ProgressBar spinner;
    private View state;

    private boolean prepared;
    /** Where to start or carry on, in ms; -1 when the player has it. */
    private int resumeAt = -1;
    /** Whether it should be playing (as opposed to paused by the user). */
    private boolean wanted = true;
    private boolean leaving;
    /**
     * Whether the screen is in front. Playback is foreground-only: a stream that gets ready,
     * or a hand-over that comes back, while it isn't waits for onResume.
     */
    private boolean resumed;
    private boolean handOverDue;

    private final Runnable tick = new Runnable() {
        @Override
        public void run() {
            showTime();
            main.postDelayed(this, 500);
        }
    };
    private final Runnable hide = () -> {
        if (player != null && player.isPlaying()) setChrome(false);
    };

    @Override
    protected void onCreate(Bundle state) {
        super.onCreate(state);
        Intent in = getIntent();
        video = Source.opened();
        // Started again after the process went: back to the feed, which reloads.
        if (video == null) {
            finish();
            return;
        }
        history = new History(this);
        catalog = Source.get(this, in);
        getWindow().addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);
        setVolumeControlStream(AudioManager.STREAM_MUSIC);
        int saved = history.position(video.id);
        resumeAt = saved > 0 ? saved * 1000 : 0;
        build();
        resolve();
    }

    @Override
    protected void onPause() {
        resumed = false;
        super.onPause();
        if (player != null && prepared) {
            resumeAt = player.getCurrentPosition();
            remember(resumeAt);
            player.pause();
        }
        main.removeCallbacks(tick);
    }

    @Override
    protected void onResume() {
        super.onResume();
        resumed = true;
        if (handOverDue) {
            handOverDue = false;
            handOver();
            return;
        }
        if (prepared && wanted) {
            if (resumeAt >= 0) player.seekTo(resumeAt);
            player.start();
            flash();
        }
        main.post(tick);
    }

    @Override
    protected void onDestroy() {
        leaving = true;
        main.removeCallbacksAndMessages(null);
        worker.shutdownNow();
        if (player != null) player.stopPlayback();
        super.onDestroy();
    }

    // ---- The screen ---------------------------------------------------------

    private void build() {
        root = new FrameLayout(this);
        root.setBackgroundColor(color(R.color.player_back));

        player = new VideoView(this);
        player.setFocusable(false);
        root.addView(player, new FrameLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT, Gravity.CENTER));

        // Over the top: the score and the title.
        LinearLayout head = new LinearLayout(this);
        head.setOrientation(LinearLayout.HORIZONTAL);
        head.setGravity(Gravity.CENTER_VERTICAL);
        head.setBackgroundColor(color(R.color.player_shade));
        head.setPadding(dp(10), dp(8), dp(10), dp(8));
        TextView chip = Look.chip(this, color(R.color.focus_rule), color(R.color.player_text));
        chip.setText(String.valueOf(video.difficulty));
        head.addView(chip, new LinearLayout.LayoutParams(dp(34), dp(30)));
        TextView title = new TextView(this);
        title.setText(video.title);
        title.setTextColor(color(R.color.player_text));
        title.setTextSize(Look.LEAD);
        title.setTypeface(Family.MEDIUM);
        title.setMaxLines(3);
        title.setEllipsize(TextUtils.TruncateAt.END);
        title.setIncludeFontPadding(false);
        LinearLayout.LayoutParams titleAt = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1);
        titleAt.leftMargin = dp(9);
        head.addView(title, titleAt);
        top = head;
        root.addView(head, new FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT, Gravity.TOP));

        // Under it all: how far in, and how long.
        LinearLayout foot = new LinearLayout(this);
        foot.setOrientation(LinearLayout.VERTICAL);
        foot.setBackgroundColor(color(R.color.player_shade));
        foot.setPadding(dp(10), dp(6), dp(10), dp(8));
        bar = new ProgressBar(this, null, android.R.attr.progressBarStyleHorizontal);
        bar.setMax(1000);
        bar.setProgressTintList(ColorStateList.valueOf(color(R.color.on_primary_dim)));
        bar.setProgressBackgroundTintList(ColorStateList.valueOf(color(R.color.player_dim)));
        foot.addView(bar, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(6)));
        LinearLayout line = new LinearLayout(this);
        line.setOrientation(LinearLayout.HORIZONTAL);
        clock = new TextView(this);
        clock.setTextColor(color(R.color.player_dim));
        clock.setTextSize(Look.META);
        clock.setIncludeFontPadding(false);
        line.addView(clock, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1));
        paused = new TextView(this);
        paused.setText("Paused");
        paused.setTextColor(color(R.color.player_text));
        paused.setTextSize(Look.META);
        paused.setTypeface(Family.MEDIUM);
        paused.setIncludeFontPadding(false);
        paused.setVisibility(View.GONE);
        line.addView(paused);
        LinearLayout.LayoutParams lineAt = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lineAt.topMargin = dp(5);
        foot.addView(line, lineAt);
        bottom = foot;
        root.addView(foot, new FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT, Gravity.BOTTOM));

        spinner = new ProgressBar(this);
        spinner.setIndeterminateTintList(ColorStateList.valueOf(color(R.color.on_primary_dim)));
        root.addView(spinner, new FrameLayout.LayoutParams(dp(36), dp(36), Gravity.CENTER));

        player.setOnPreparedListener(this::prepared);
        player.setOnCompletionListener(mp -> {
            history.finished(video.id);
            wanted = false;
            resumeAt = 0;
            setChrome(true);
            showTime();
        });
        player.setOnErrorListener((mp, what, extra) -> {
            failed("Couldn't play it", "The phone can't play this stream (" + what + ", " + extra + ")");
            return true;
        });
        player.setOnInfoListener((mp, what, extra) -> {
            if (what == MediaPlayer.MEDIA_INFO_BUFFERING_START) spinner.setVisibility(View.VISIBLE);
            else if (what == MediaPlayer.MEDIA_INFO_BUFFERING_END || what == MediaPlayer.MEDIA_INFO_VIDEO_RENDERING_START) spinner.setVisibility(View.GONE);
            return false;
        });

        root.setFocusable(true);
        root.setDefaultFocusHighlightEnabled(false);
        setContentView(root);
        root.requestFocus();
        showTime();
    }

    /** Asks the catalog for a stream, off the main thread. */
    private void resolve() {
        clearState();
        spinner.setVisibility(View.VISIBLE);
        worker.submit(() -> {
            Playback playback = null;
            String failed = null;
            try {
                playback = catalog.play(video);
            } catch (Exception e) {
                failed = e.getMessage() == null ? e.getClass().getSimpleName() : e.getMessage();
                if (e instanceof java.net.UnknownHostException) failed = "No connection";
            }
            final Playback got = playback;
            final String why = failed;
            runOnUiThread(() -> {
                if (leaving) return;
                if (why != null) {
                    failed("Couldn't open it", why);
                } else if (got == null) {
                    if (resumed) handOver();
                    else handOverDue = true;
                } else {
                    player.setVideoURI(Uri.parse(got.url), got.headers.isEmpty() ? null : got.headers);
                }
            });
        });
    }

    /** No stream here: the video's own page, in whatever opens web pages. */
    private void handOver() {
        spinner.setVisibility(View.GONE);
        if (openPage(this, video.watchUrl)) {
            finish();
            return;
        }
        showState("Only on the website", "No app on this phone opens web pages", null, null, null, null);
    }

    private void prepared(MediaPlayer mp) {
        prepared = true;
        spinner.setVisibility(View.GONE);
        int duration = player.getDuration();
        // Carry on where it was left, unless that was the very end.
        if (resumeAt > 0 && (duration <= 0 || resumeAt < duration - 15000)) player.seekTo(resumeAt);
        resumeAt = -1;
        if (wanted && resumed) {
            player.start();
            flash();
        }
    }

    private void failed(String title, String detail) {
        spinner.setVisibility(View.GONE);
        prepared = false;
        if (player != null) player.stopPlayback();
        showState(title, detail, "Try again", () -> {
            int saved = history.position(video.id);
            resumeAt = saved > 0 ? saved * 1000 : 0;
            resolve();
        }, "Open on the website", () -> {
            if (openPage(this, video.watchUrl)) finish();
            else toast("No app on this phone opens web pages");
        });
    }

    private void showState(String title, String detail, String action, Runnable act, String other, Runnable otherAct) {
        clearState();
        LinearLayout box = vertical();
        box.setGravity(Gravity.CENTER);
        box.setBackgroundColor(color(R.color.row));
        TextView words = Family.empty(this, title, detail);
        box.addView(words, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        View focus = words;
        words.setFocusable(true);
        if (action != null) {
            Button button = new Button(this);
            button.setTextAppearance(com.xp3.common.ui.R.style.FamilyButton);
            button.setBackgroundResource(com.xp3.common.ui.R.drawable.family_button);
            button.setStateListAnimator(null);
            button.setAllCaps(false);
            button.setText(action);
            button.setPadding(dp(20), 0, dp(20), 0);
            button.setOnClickListener(v -> act.run());
            LinearLayout.LayoutParams at = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, dp(36));
            at.gravity = Gravity.CENTER_HORIZONTAL;
            box.addView(button, at);
            focus = button;
        }
        if (other != null) {
            TextView link = new TextView(this);
            link.setText(other);
            link.setTextSize(Look.META);
            link.setTypeface(Family.MEDIUM);
            link.setTextColor(color(R.color.focus_rule));
            link.setGravity(Gravity.CENTER);
            link.setFocusable(true);
            link.setBackgroundResource(com.xp3.common.ui.R.drawable.family_focus);
            link.setPadding(dp(14), dp(10), dp(14), dp(10));
            link.setOnClickListener(v -> otherAct.run());
            LinearLayout.LayoutParams at = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            at.gravity = Gravity.CENTER_HORIZONTAL;
            at.topMargin = dp(6);
            box.addView(link, at);
        }
        state = box;
        root.addView(box, new FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        focus.requestFocus();
    }

    private void clearState() {
        if (state != null) {
            root.removeView(state);
            state = null;
            root.requestFocus();
        }
    }

    /** Shows the title and time, and hides them again after a while if it is playing. */
    private void flash() {
        setChrome(true);
        main.removeCallbacks(hide);
        main.postDelayed(hide, SHOWN_FOR);
    }

    private void setChrome(boolean shown) {
        int visibility = shown ? View.VISIBLE : View.GONE;
        top.setVisibility(visibility);
        bottom.setVisibility(visibility);
        paused.setVisibility(prepared && !player.isPlaying() ? View.VISIBLE : View.GONE);
    }

    private void showTime() {
        int duration = prepared ? player.getDuration() : video.durationSeconds * 1000;
        int at = prepared ? player.getCurrentPosition() : Math.max(0, resumeAt);
        if (duration <= 0) duration = video.durationSeconds * 1000;
        clock.setText(Look.time(at / 1000) + " / " + Look.time(duration / 1000));
        bar.setProgress(duration > 0 ? (int) (1000L * at / duration) : 0);
        if (prepared) paused.setVisibility(!player.isPlaying() && top.getVisibility() == View.VISIBLE ? View.VISIBLE : View.GONE);
    }

    private void remember(int ms) {
        int duration = prepared && player.getDuration() > 0 ? player.getDuration() / 1000 : video.durationSeconds;
        history.left(video.id, ms / 1000, duration);
    }

    // ---- Keys ---------------------------------------------------------------

    @Override
    public boolean dispatchKeyEvent(KeyEvent event) {
        // A state screen (Try again) keeps the ordinary keys.
        if (state != null || !prepared) {
            if (event.getKeyCode() == KeyEvent.KEYCODE_BACK) return super.dispatchKeyEvent(event);
            if (state != null) return super.dispatchKeyEvent(event);
            if (!volume(event)) return super.dispatchKeyEvent(event);
            return true;
        }
        int key = event.getKeyCode();
        boolean down = event.getAction() == KeyEvent.ACTION_DOWN;
        if (Ui.isOk(key) || key == KeyEvent.KEYCODE_MEDIA_PLAY_PAUSE || key == KeyEvent.KEYCODE_SPACE) {
            if (down && event.getRepeatCount() == 0) toggle();
            return true;
        }
        if (key == KeyEvent.KEYCODE_DPAD_LEFT || key == KeyEvent.KEYCODE_DPAD_RIGHT
                || key == KeyEvent.KEYCODE_MEDIA_REWIND || key == KeyEvent.KEYCODE_MEDIA_FAST_FORWARD) {
            if (down) {
                int step = event.getRepeatCount() > 3 ? LONG_STEP : STEP;
                boolean back = key == KeyEvent.KEYCODE_DPAD_LEFT || key == KeyEvent.KEYCODE_MEDIA_REWIND;
                seek(player.getCurrentPosition() + (back ? -step : step));
            }
            return true;
        }
        if (key >= KeyEvent.KEYCODE_0 && key <= KeyEvent.KEYCODE_9) {
            if (down && event.getRepeatCount() == 0) {
                int duration = player.getDuration();
                if (duration > 0) seek((int) ((long) duration * (key - KeyEvent.KEYCODE_0) / 10));
            }
            return true;
        }
        if (volume(event)) return true;
        return super.dispatchKeyEvent(event);
    }

    /** Up and Down: the media volume, with the system's own volume bar. */
    private boolean volume(KeyEvent event) {
        int key = event.getKeyCode();
        if (key != KeyEvent.KEYCODE_DPAD_UP && key != KeyEvent.KEYCODE_DPAD_DOWN) return false;
        if (event.getAction() == KeyEvent.ACTION_DOWN) {
            AudioManager audio = (AudioManager) getSystemService(AUDIO_SERVICE);
            audio.adjustStreamVolume(AudioManager.STREAM_MUSIC,
                key == KeyEvent.KEYCODE_DPAD_UP ? AudioManager.ADJUST_RAISE : AudioManager.ADJUST_LOWER,
                AudioManager.FLAG_SHOW_UI);
        }
        return true;
    }

    private void toggle() {
        if (player.isPlaying()) {
            player.pause();
            wanted = false;
            remember(player.getCurrentPosition());
            setChrome(true);
            main.removeCallbacks(hide);
        } else if (resumed) {
            wanted = true;
            player.start();
            flash();
        }
        showTime();
    }

    private void seek(int ms) {
        int duration = player.getDuration();
        if (ms < 0) ms = 0;
        if (duration > 0 && ms > duration - 1000) ms = Math.max(0, duration - 1000);
        player.seekTo(ms);
        flash();
        showTime();
    }
}
