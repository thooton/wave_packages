package com.dreamingspanish.xp3;

import android.content.Context;
import android.media.AudioAttributes;
import android.media.AudioFocusRequest;
import android.media.AudioManager;
import android.media.MediaPlayer;
import android.view.SurfaceHolder;
import android.view.SurfaceView;

import java.io.IOException;

/**
 * Plays one stream, as the platform's VideoView does: it opens it once there
 * is a surface, opens it again when the surface comes back, and fits it to the
 * screen. VideoView itself can't be used: it hands MediaPlayer a Uri, which
 * is first tried as a local file, and the failure writes the whole signed URL
 * to the system log. Nothing here may log the URL or an exception about it.
 */
final class StreamView extends SurfaceView implements SurfaceHolder.Callback {

    private static final int IDLE = 0, PREPARING = 1, READY = 2, FAILED = 3;

    private final AudioManager audio;
    private final AudioAttributes attributes = new AudioAttributes.Builder()
        .setUsage(AudioAttributes.USAGE_MEDIA).setContentType(AudioAttributes.CONTENT_TYPE_MOVIE).build();
    private final AudioFocusRequest focus = new AudioFocusRequest.Builder(AudioManager.AUDIOFOCUS_GAIN)
        .setAudioAttributes(attributes).build();

    private String url;
    private MediaPlayer player;
    private int state = IDLE;
    private boolean surface;
    /** Whether to play as soon as it can. */
    private boolean wanted;
    /** The logical position while reopening or seeking; -1 when the decoder has it. */
    private int seekTo = -1;
    /** Only one native seek at a time; the user can queue a newer target. */
    private int seekingTo = -1;
    private int duration = -1;
    private boolean completed;
    private int videoWidth;
    private int videoHeight;

    private MediaPlayer.OnPreparedListener onPrepared;
    private MediaPlayer.OnCompletionListener onCompletion;
    private MediaPlayer.OnErrorListener onError;
    private MediaPlayer.OnInfoListener onInfo;

    StreamView(Context context) {
        super(context);
        audio = (AudioManager) context.getSystemService(Context.AUDIO_SERVICE);
        getHolder().addCallback(this);
    }

    void setOnPreparedListener(MediaPlayer.OnPreparedListener listener) { onPrepared = listener; }
    void setOnCompletionListener(MediaPlayer.OnCompletionListener listener) { onCompletion = listener; }
    void setOnErrorListener(MediaPlayer.OnErrorListener listener) { onError = listener; }
    void setOnInfoListener(MediaPlayer.OnInfoListener listener) { onInfo = listener; }

    void open(String url) {
        this.url = url;
        seekTo = -1;
        duration = -1;
        completed = false;
        open();
        requestLayout();
    }

    private void open() {
        if (url == null || !surface) return;
        release();
        audio.requestAudioFocus(focus);
        MediaPlayer mp = new MediaPlayer();
        player = mp;
        state = PREPARING;
        mp.setOnPreparedListener(this::prepared);
        mp.setOnSeekCompleteListener(this::sought);
        mp.setOnVideoSizeChangedListener((p, width, height) -> {
            if (p == player) size(width, height);
        });
        mp.setOnCompletionListener(p -> {
            if (p != player) return;
            completed = true;
            wanted = false;
            if (onCompletion != null) onCompletion.onCompletion(p);
        });
        mp.setOnErrorListener((p, what, extra) -> {
            fail(p, what, extra);
            return true;
        });
        mp.setOnInfoListener((p, what, extra) -> p == player && onInfo != null && onInfo.onInfo(p, what, extra));
        try {
            mp.setDataSource(url);
            mp.setDisplay(getHolder());
            mp.setAudioAttributes(attributes);
            mp.setScreenOnWhilePlaying(true);
            mp.prepareAsync();
        } catch (IOException | RuntimeException e) {
            fail(mp, MediaPlayer.MEDIA_ERROR_UNKNOWN, 0);
        }
    }

    private void prepared(MediaPlayer mp) {
        if (mp != player) return;
        state = READY;
        size(mp.getVideoWidth(), mp.getVideoHeight());
        // The listener may supply an initial seek from history or stop playback.
        if (onPrepared != null) onPrepared.onPrepared(mp);
        advance();
    }

    private void sought(MediaPlayer mp) {
        if (mp != player || seekingTo < 0) return;
        if (seekTo == seekingTo) seekTo = -1;
        seekingTo = -1;
        advance();
    }

    private void advance() {
        if (state != READY || seekingTo >= 0) return;
        if (seekTo >= 0) {
            seekingTo = seekTo;
            player.seekTo(seekingTo);
        } else if (wanted && !player.isPlaying()) {
            player.start();
        }
    }

    private void fail(MediaPlayer mp, int what, int extra) {
        if (mp != player) return;
        state = FAILED;
        wanted = false;
        if (onError != null) onError.onError(mp, what, extra);
    }

    private void size(int width, int height) {
        if (width <= 0 || height <= 0) return;
        videoWidth = width;
        videoHeight = height;
        getHolder().setFixedSize(width, height);
        requestLayout();
    }

    void start() {
        completed = false;
        wanted = true;
        advance();
    }

    void pause() {
        if (isPlaying()) player.pause();
        wanted = false;
    }

    void seekTo(int ms) {
        completed = false;
        seekTo = ms;
        advance();
    }

    boolean isPlaying() {
        return state == READY && player.isPlaying();
    }

    int getDuration() {
        if (state == READY) duration = player.getDuration();
        return duration;
    }

    int getCurrentPosition() {
        if (seekTo >= 0) return seekTo;
        return state == READY ? player.getCurrentPosition() : 0;
    }

    /** Stops for good: a surface that comes back opens nothing. */
    void stopPlayback() {
        url = null;
        wanted = false;
        seekTo = -1;
        duration = -1;
        release();
    }

    private void release() {
        if (player == null) return;
        player.release();
        player = null;
        state = IDLE;
        seekingTo = -1;
        audio.abandonAudioFocusRequest(focus);
    }

    @Override
    public void surfaceCreated(SurfaceHolder holder) {
        surface = true;
        open();
    }

    @Override
    public void surfaceChanged(SurfaceHolder holder, int format, int width, int height) {}

    @Override
    public void surfaceDestroyed(SurfaceHolder holder) {
        surface = false;
        if (state == READY && !completed) {
            int at = getCurrentPosition();
            seekTo = at > 0 ? at : -1;
            getDuration();
        }
        release();
    }

    /** As large as fits, in the video's own shape. */
    @Override
    protected void onMeasure(int widthSpec, int heightSpec) {
        int width = MeasureSpec.getSize(widthSpec);
        int height = MeasureSpec.getSize(heightSpec);
        if (videoWidth > 0 && videoHeight > 0) {
            if ((long) videoWidth * height > (long) width * videoHeight) height = width * videoHeight / videoWidth;
            else width = height * videoWidth / videoHeight;
        }
        setMeasuredDimension(width, height);
    }
}
