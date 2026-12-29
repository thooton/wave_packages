package com.dreamingspanish.xp3;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.graphics.SurfaceTexture;
import android.media.AudioAttributes;
import android.media.AudioFocusRequest;
import android.media.AudioManager;
import android.media.MediaMetadata;
import android.media.MediaPlayer;
import android.media.session.MediaSession;
import android.media.session.PlaybackState;
import android.os.Handler;
import android.os.Looper;
import android.os.PowerManager;
import android.view.Surface;
import android.view.SurfaceHolder;

import com.dreamingspanish.xp3.catalog.Catalog;
import com.dreamingspanish.xp3.catalog.Download;
import com.dreamingspanish.xp3.catalog.Playback;
import com.dreamingspanish.xp3.catalog.Video;
import com.xp3.common.ui.Ui;

import java.io.IOException;
import java.util.concurrent.ExecutorService;

/**
 * The lesson being played. It belongs to the process rather than to the
 * player's screen, which only watches it: with the screen gone (the flip
 * closed, the End key, another app) a lesson that was playing carries on as
 * audio, with {@link PlaybackService} keeping the process alive. One that was
 * paused rests instead: it lets go of the decoder and keeps its place. One
 * that ends turns into the next in the feed.
 *
 * The whole lesson is downloaded as soon as it opens, so that the radio can
 * sleep while it plays, and the player reads it from there (see Download).
 *
 * Used on the main thread only. Nothing here may log the stream's URL or an
 * exception about it. MediaPlayer gets the URL as a string: given a Uri, as
 * VideoView does, it writes the whole signed URL to the system log.
 */
final class Lesson {

    /** What the player's screen has to show. */
    enum Stage { OPENING, READY, SIGN_IN, UNAVAILABLE, FAILED }

    interface Watcher {
        /** Something to show is different: the stage, playing or paused, waiting, or the picture's size. */
        void changed();
    }

    private static final int IDLE = 0, PREPARING = 1, PREPARED = 2;

    /** How long a stream may take to start. */
    private static final int START_WITHIN = 45000;
    /** A stream that breaks off midway is opened again by itself after these waits. */
    private static final int[] AGAIN_AFTER = {2000, 10000, 30000, 60000, 90000};
    /** How many videos in a row that can't be played are passed over on the way to the next. */
    private static final int MOST_SKIPPED = 5;
    private static final int SAVE_EVERY = 30000;
    /** How long a lesson paused out of sight stays at hand for the headset, the car or its notification. */
    private static final int REST_AFTER = 30 * 60 * 1000;

    private static final int STEP = 10000;

    private static Lesson current;

    /** The lesson there is, whether or not a screen shows it, or null. */
    static Lesson current() {
        return current;
    }

    /** The lesson for this video: the one already there, or a new one in its place, which starts at once. */
    static Lesson open(Context context, Video video, Catalog catalog) {
        if (current != null && current.video == video) return current;
        if (current != null) current.close();
        current = new Lesson(context.getApplicationContext(), video, catalog);
        current.resolve();
        return current;
    }

    private Video video;
    private final Context context;
    private final Catalog catalog;
    private final History history;
    private final ExecutorService worker = Ui.worker("dreaming-play");
    private final Handler main = new Handler(Looper.getMainLooper());
    /** For answers that must arrive even after close(), which clears `main`: they hold something to let go of. */
    private final Handler answers = new Handler(Looper.getMainLooper());
    private final AudioManager audio;
    private final AudioAttributes attributes = new AudioAttributes.Builder()
        .setUsage(AudioAttributes.USAGE_MEDIA).setContentType(AudioAttributes.CONTENT_TYPE_MOVIE).build();
    private final AudioFocusRequest focus;
    private final MediaSession session;
    private final PowerManager.WakeLock awake;

    private Watcher watcher;
    private SurfaceHolder display;
    /** Playing, or paused for a moment, with no screen showing it. */
    private boolean carrying;
    private boolean closed;

    private Stage stage = Stage.OPENING;
    private String problem;
    private String advice;
    private String diagnostic;
    /** Counts requests for a stream, so a late answer to an old one is dropped. */
    private int asked;
    private int attempts;

    /**
     * Takes the picture while no screen does. With no surface at all, Android
     * 8.1's player stops decoding the picture but keeps every packet of it in
     * memory, some 7 MB a minute, until the lesson ends. A surface nobody
     * reads from just drops the frames. The texture is kept here because the
     * surface alone doesn't keep it from being collected.
     */
    private final SurfaceTexture unread = new SurfaceTexture(false);
    private final Surface nowhere = new Surface(unread);
    /** What the player opens: the download's address on this phone, or else the stream's. */
    private String url;
    /** The stream's own address, for when the download can't be played. */
    private String stream;
    /** The lesson being kept on the card or the phone, or null. It outlives the player, which comes and goes. */
    private Download download;
    /** The player has opened this download, so what goes wrong later isn't its doing. */
    private boolean opened;
    private MediaPlayer player;
    private int state = IDLE;
    /** It has played, so breaking off is worth another go. */
    private boolean played;
    /** It came by itself after the last one, so perhaps with nobody watching. */
    private boolean followed;
    private int skipped;
    /** Whether it should be playing, as opposed to paused. */
    private boolean wanted = true;
    /** Paused by a call or the like, to go on when that ends. */
    private boolean interrupted;
    private boolean focused;
    private boolean buffering;
    private boolean completed;
    /** The place to go to while opening or seeking; -1 when the decoder has it. */
    private int seekTo = -1;
    /** Only one native seek at a time; the user can queue a newer target. */
    private int seekingTo = -1;
    private int duration = -1;
    private int width;
    private int height;

    private boolean listening;
    /** The headphones came out, or the car went: don't go on through the speaker. */
    private final BroadcastReceiver unplugged = new BroadcastReceiver() {
        @Override
        public void onReceive(Context context, Intent intent) {
            pause();
        }
    };
    private final Runnable tooSlow = () -> broke("Couldn't play it", "The video took too long to start. Check your connection.");
    private final Runnable again = this::resolve;
    private final Runnable rest = this::rest;
    private final Runnable save = new Runnable() {
        @Override
        public void run() {
            attempts = 0;
            remember();
            main.postDelayed(this, SAVE_EVERY);
        }
    };

    private Lesson(Context context, Video video, Catalog catalog) {
        this.context = context;
        this.video = video;
        this.catalog = catalog;
        history = new History(context);
        seekTo = saved();
        audio = (AudioManager) context.getSystemService(Context.AUDIO_SERVICE);
        focus = new AudioFocusRequest.Builder(AudioManager.AUDIOFOCUS_GAIN).setAudioAttributes(attributes)
            .setOnAudioFocusChangeListener(this::focusChanged, main).build();
        awake = ((PowerManager) context.getSystemService(Context.POWER_SERVICE))
            .newWakeLock(PowerManager.PARTIAL_WAKE_LOCK, "dreaming:audio");
        awake.setReferenceCounted(false);
        session = new MediaSession(context, "Dreaming");
        session.setFlags(MediaSession.FLAG_HANDLES_MEDIA_BUTTONS | MediaSession.FLAG_HANDLES_TRANSPORT_CONTROLS);
        session.setCallback(new MediaSession.Callback() {
            @Override public void onPlay() { play(); }
            @Override public void onPause() { pause(); }
            @Override public void onStop() { stop(); }
            @Override public void onSeekTo(long ms) { seek((int) ms); }
            @Override public void onRewind() { step(-STEP); }
            @Override public void onFastForward() { step(STEP); }
            @Override public void onSkipToPrevious() { skip(false); }
            @Override public void onSkipToNext() { skip(true); }
        }, main);
        describe();
    }

    // ---- For the player's screen and the notification -------------------------

    Video video() { return video; }
    Stage stage() { return stage; }
    /** Why it failed, and what to do about it. */
    String problem() { return problem; }
    String advice() { return advice; }
    String diagnostic() { return diagnostic; }
    boolean closed() { return closed; }
    boolean carrying() { return carrying; }
    MediaSession.Token token() { return session.getSessionToken(); }
    int width() { return width; }
    int height() { return height; }

    /** Playing, or about to be: not paused, finished or failed. */
    boolean wanted() { return wanted; }

    /** Waiting for the network or the decoder. */
    boolean waiting() {
        return stage == Stage.OPENING || stage == Stage.READY && (buffering || wanted && state != PREPARED);
    }

    boolean playing() { return state == PREPARED && player.isPlaying(); }

    int duration() {
        if (state == PREPARED) duration = player.getDuration();
        return duration > 0 ? duration : video.durationSeconds * 1000;
    }

    int position() {
        if (seekTo >= 0) return seekTo;
        return state == PREPARED ? player.getCurrentPosition() : 0;
    }

    /** The screen is there. It gets a surface soon after. */
    void watch(Watcher watcher) {
        this.watcher = watcher;
        carrying = false;
        changed();
    }

    /** The screen has gone: carry on as audio if it was playing. */
    void unwatch(Watcher watcher) {
        if (this.watcher != watcher) return;
        this.watcher = null;
        if ((wanted || interrupted) && (stage == Stage.OPENING || stage == Stage.READY)) {
            carrying = PlaybackService.start(context);
        }
        if (carrying) changed();
        else rest();
    }

    /**
     * A surface to draw on. A lesson that carried on without one is opened
     * again at its place: moved back to a screen, the decoder stays black.
     */
    void show(SurfaceHolder holder) {
        display = holder;
        release();
        start();
        changed();
    }

    /** The surface is going, and may not be used once this returns. */
    void hide(SurfaceHolder holder) {
        if (display != holder) return;
        display = null;
        if (player == null) return;
        if (!wanted && !interrupted) {
            release();
            return;
        }
        try {
            player.setSurface(nowhere);
        } catch (RuntimeException e) {
            release();
            start();
        }
    }

    void play() {
        if (closed || watcher == null && !carrying) return;
        interrupted = false;
        wanted = true;
        if (player == null) start();
        else advance();
        changed();
    }

    void pause() {
        interrupted = false;
        if (!wanted) return;
        wanted = false;
        if (playing()) player.pause();
        remember();
        changed();
    }

    void toggle() {
        if (wanted) pause();
        else play();
    }

    void step(int ms) {
        seek(position() + ms);
    }

    void seek(int ms) {
        if (stage != Stage.READY) return;
        if (completed) asked++; // Not on to the next one after all.
        completed = false;
        seekTo = Math.max(0, Math.min(ms, duration() - 1000));
        advance();
        changed();
    }

    /** Previous/next changes lessons, not the position. At either end, leave playback alone. */
    void skip(boolean forward) {
        if (canSkip()) move(forward, null);
    }

    private boolean canSkip() {
        return !closed && (watcher != null || carrying) && stage != Stage.SIGN_IN;
    }

    /** From the notification or a headset. The lesson stays where it was for when the app is opened again. */
    void stop() {
        pause();
        if (watcher == null) rest();
    }

    /** Try again, or go on after signing in. */
    void retry() {
        attempts = 0;
        wanted = true;
        if (seekTo < 0) seekTo = saved();
        resolve();
    }

    /** The one end of a lesson, remembering where. */
    void close() {
        if (closed) return;
        remember();
        closed = true;
        carrying = false;
        wanted = false;
        if (current == this) current = null;
        worker.shutdownNow();
        release();
        drop(completed);
        changed();
        main.removeCallbacksAndMessages(null);
        session.release();
        nowhere.release();
        unread.release();
    }

    // ---- The stream ---------------------------------------------------------

    /** Asks the catalog for a stream, off the main thread, and opens it. */
    private void resolve() {
        main.removeCallbacks(again);
        release();
        drop(false);
        stage = Stage.OPENING;
        final int ask = ++asked;
        final Video video = this.video;
        worker.submit(() -> {
            Playback playback = null;
            try {
                playback = catalog.play(video);
            } catch (Exception ignored) {
                // Its text isn't shown: a network or media error can contain a signed URL.
            }
            final Playback got = playback;
            final Download kept = got != null && got.status == Playback.Status.STREAM ? Downloads.start(context, video, got) : null;
            answers.post(() -> {
                if (!closed && ask == asked) resolved(got, kept);
                else if (kept != null) kept.close();
            });
        });
        changed();
    }

    /** Lets go of the stream and its download, whose files go too if it was `finished`. */
    private void drop(boolean finished) {
        url = stream = null;
        Download old = download;
        download = null;
        opened = false;
        if (old == null) return;
        old.close();
        if (finished) new Thread(old::discard, "dreaming-discard").start();
    }

    /** `got` is null when Dreaming couldn't be reached, and `kept` when the lesson can't be downloaded. */
    private void resolved(Playback got, Download kept) {
        diagnostic = got == null ? null : got.diagnostic;
        if (got == null) {
            broke("Couldn't open it", "Check your connection and try again.");
        } else if (got.status == Playback.Status.STREAM) {
            stream = got.url;
            download = kept;
            url = kept == null ? stream : kept.url();
            start();
        } else {
            Stage why = got.status == Playback.Status.SIGN_IN ? Stage.SIGN_IN : Stage.UNAVAILABLE;
            if (why == Stage.UNAVAILABLE && followed && skipped++ < MOST_SKIPPED) move(true, () -> end(why));
            else end(why);
        }
    }

    /** Looks up a neighbor in the whole feed. Only autoplay has a fallback when it can't advance. */
    private void move(boolean forward, Runnable otherwise) {
        boolean automatic = otherwise != null;
        final int ask = automatic ? ++asked : asked;
        final Video from = video;
        worker.submit(() -> {
            Video neighbor = null;
            try {
                neighbor = forward ? catalog.next(from) : catalog.previous(from);
            } catch (IOException | RuntimeException ignored) { }
            final Video got = neighbor;
            main.post(() -> {
                if (closed || video != from) return;
                if (automatic) {
                    if (ask != asked) return;
                    if (got != null && wanted) follow(got, true);
                    else otherwise.run();
                } else if (got != null && canSkip()) {
                    // Don't cancel a pending open or autoplay until we know we can switch.
                    follow(got, false);
                }
            });
        });
    }

    private void follow(Video next, boolean automatic) {
        remember();
        release();
        drop(true);
        video = next;
        Source.open(next);
        history.feed(next.difficulty);
        followed = automatic;
        if (!automatic) skipped = 0;
        played = completed = false;
        attempts = 0;
        duration = -1;
        seekTo = saved();
        describe();
        resolve();
    }

    /** Opens the stream, if there is something to play it for: a surface, or listeners. */
    private void start() {
        if (url == null || player != null || display == null && !wanted) return;
        player = new MediaPlayer();
        state = PREPARING;
        main.postDelayed(tooSlow, START_WITHIN);
        // Listeners are called on the main thread, and not at all after release().
        player.setOnPreparedListener(mp -> prepared());
        player.setOnSeekCompleteListener(mp -> sought());
        player.setOnVideoSizeChangedListener((mp, w, h) -> size(w, h));
        player.setOnCompletionListener(mp -> finished());
        player.setOnErrorListener((mp, what, extra) -> {
            if (extra == MediaPlayer.MEDIA_ERROR_IO) broke("Couldn't play it", "Check your connection and try again.");
            else broke("Couldn't play it", "The phone can't play this stream (" + what + ",\u00A0" + extra + ")");
            return true;
        });
        player.setOnInfoListener((mp, what, extra) -> {
            if (what == MediaPlayer.MEDIA_INFO_BUFFERING_START) buffering = true;
            else if (what == MediaPlayer.MEDIA_INFO_BUFFERING_END || what == MediaPlayer.MEDIA_INFO_VIDEO_RENDERING_START) buffering = false;
            else return false;
            changed();
            return true;
        });
        try {
            player.setDataSource(url);
            player.setAudioAttributes(attributes);
            if (display != null) player.setDisplay(display);
            else player.setSurface(nowhere);
            player.prepareAsync();
        } catch (IOException | RuntimeException e) {
            broke("Couldn't play it", "The phone can't play this stream.");
        }
    }

    private void prepared() {
        main.removeCallbacks(tooSlow);
        state = PREPARED;
        opened = true;
        stage = Stage.READY;
        size(player.getVideoWidth(), player.getVideoHeight());
        // Carry on where it was left, unless that was the very end.
        if (!played && seekTo >= duration() - 15000) seekTo = -1;
        played = true;
        skipped = 0;
        describe();
        advance();
        changed();
    }

    private void sought() {
        if (seekingTo < 0) return;
        if (seekTo == seekingTo) seekTo = -1;
        seekingTo = -1;
        advance();
        changed();
    }

    /** The next thing the decoder is owed: a seek, then playing. */
    private void advance() {
        if (state != PREPARED || seekingTo >= 0) return;
        if (seekTo >= 0) {
            seekingTo = seekTo;
            player.seekTo(seekingTo);
        } else if (wanted && !player.isPlaying()) {
            if (!focused) focused = audio.requestAudioFocus(focus) == AudioManager.AUDIOFOCUS_REQUEST_GRANTED;
            if (focused) {
                completed = false;
                player.start();
            } else {
                // In a call.
                wanted = false;
            }
        }
    }

    private void size(int w, int h) {
        if (w <= 0 || h <= 0 || w == width && h == height) return;
        width = w;
        height = h;
        changed();
    }

    private void finished() {
        history.finished(video.id);
        completed = true;
        move(true, () -> {
            wanted = false;
            if (watcher == null) rest();
            else changed();
        });
    }

    /**
     * The stream or the request for it failed. Midway through a lesson that is
     * usually the network, or a signed URL that ran out, so it is asked for
     * again, as is one nobody chose to open just now; otherwise it is the screen's to show.
     */
    private void broke(String problem, String advice) {
        remember();
        release();
        if (download != null && (!opened || download.unwritable())) {
            // The card was taken out or is full, or the player can't make anything of the copy.
            String direct = stream;
            drop(false);
            url = stream = direct;
            stage = Stage.OPENING;
            start();
            changed();
            return;
        }
        if ((played || followed) && attempts < AGAIN_AFTER.length) {
            stage = Stage.OPENING;
            main.postDelayed(again, AGAIN_AFTER[attempts++]);
            changed();
            return;
        }
        this.problem = problem;
        this.advice = advice;
        end(Stage.FAILED);
    }

    private void end(Stage stage) {
        this.stage = stage;
        wanted = false;
        interrupted = false;
        release();
        if (watcher == null) rest();
        else changed();
    }

    /** Lets go of the decoder and the notification, and keeps the place for when the screen is back. */
    private void rest() {
        carrying = false;
        interrupted = false;
        remember();
        release();
        changed();
    }

    /** Lets go of the decoder, keeping the place. */
    private void release() {
        main.removeCallbacks(tooSlow);
        if (player != null) {
            int at = completed ? 0 : position();
            seekTo = at > 0 ? at : -1;
            duration();
            player.release();
            player = null;
        }
        state = IDLE;
        seekingTo = -1;
        buffering = false;
        // One about to be opened again, or waiting for a call to end, still has its turn.
        if (!wanted && !interrupted) {
            focused = false;
            audio.abandonAudioFocusRequest(focus);
        }
    }

    private void focusChanged(int change) {
        if (closed) return;
        if (change == AudioManager.AUDIOFOCUS_GAIN) {
            focused = true;
            if (interrupted) play();
        } else if (change == AudioManager.AUDIOFOCUS_LOSS || change == AudioManager.AUDIOFOCUS_LOSS_TRANSIENT) {
            focused = false;
            boolean before = wanted || interrupted;
            pause();
            // Only a passing interruption gives it back. (Android itself lowers the volume for a short prompt.)
            interrupted = before && change == AudioManager.AUDIOFOCUS_LOSS_TRANSIENT;
            changed();
        }
    }

    // ---- What follows from it -------------------------------------------------

    private void changed() {
        boolean active = wanted && !closed && (stage == Stage.OPENING || stage == Stage.READY);
        if (active != listening) {
            listening = active;
            if (active) context.registerReceiver(unplugged, new IntentFilter(AudioManager.ACTION_AUDIO_BECOMING_NOISY));
            else context.unregisterReceiver(unplugged);
        }
        main.removeCallbacks(save);
        if (playing()) main.postDelayed(save, SAVE_EVERY);

        // On screen, the window keeps the phone awake.
        if (active && carrying) awake.acquire();
        else if (awake.isHeld()) awake.release();
        main.removeCallbacks(rest);
        if (carrying && !active && !interrupted) main.postDelayed(rest, REST_AFTER);

        if (!closed) {
            int now = playing() ? PlaybackState.STATE_PLAYING : active ? PlaybackState.STATE_BUFFERING
                : stage == Stage.READY ? PlaybackState.STATE_PAUSED : PlaybackState.STATE_STOPPED;
            session.setPlaybackState(new PlaybackState.Builder()
                .setActions(PlaybackState.ACTION_PLAY | PlaybackState.ACTION_PAUSE | PlaybackState.ACTION_PLAY_PAUSE
                    | PlaybackState.ACTION_STOP | PlaybackState.ACTION_SEEK_TO | PlaybackState.ACTION_REWIND
                    | PlaybackState.ACTION_FAST_FORWARD | PlaybackState.ACTION_SKIP_TO_PREVIOUS | PlaybackState.ACTION_SKIP_TO_NEXT)
                .setState(now, position(), playing() ? 1 : 0).build());
            session.setActive(watcher != null || carrying);
        }
        PlaybackService.update(context, this);
        if (watcher != null) watcher.changed();
    }

    /** What a car or headset with a display shows. */
    private void describe() {
        session.setMetadata(new MediaMetadata.Builder()
            .putString(MediaMetadata.METADATA_KEY_TITLE, video.title)
            .putString(MediaMetadata.METADATA_KEY_ARTIST, "Dreaming Spanish")
            .putLong(MediaMetadata.METADATA_KEY_DURATION, duration()).build());
    }

    /** Where it was left before, or -1. */
    private int saved() {
        int seconds = history.position(video.id);
        return seconds > 0 ? seconds * 1000 : -1;
    }

    private void remember() {
        if (played && !completed && !closed) history.left(video.id, position() / 1000, duration() / 1000);
    }
}
