package com.dreamingspanish.xp3;

import android.app.AlertDialog;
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
import android.text.InputFilter;
import android.text.InputType;
import android.text.TextUtils;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.view.inputmethod.EditorInfo;
import android.widget.Button;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.webkit.WebChromeClient;
import android.widget.PopupMenu;
import android.widget.ProgressBar;
import android.widget.TextView;
import android.widget.VideoView;

import com.dreamingspanish.xp3.catalog.Catalog;
import com.dreamingspanish.xp3.catalog.Playback;
import com.dreamingspanish.xp3.catalog.SignIn;
import com.dreamingspanish.xp3.catalog.Video;
import com.xp3.common.ui.BaseActivity;
import com.xp3.common.ui.Family;
import com.xp3.common.ui.Ui;

import java.io.IOException;
import java.util.concurrent.ExecutorService;

/**
 * One video, full screen on black. OK plays and pauses; Left and Right go
 * back and forward 10 seconds (30 while held); Up and Down change the volume;
 * 1 to 9 go to that tenth of the video and 0 to its start; Back leaves,
 * remembering where. When Dreaming Spanish has no stream the phone can play
 * for it (or wants a sign-in first), offer the official watch page in the app.
 */
public final class PlayerActivity extends BaseActivity {

    private static final int SHOWN_FOR = 3000;
    private static final int STEP = 10000;
    private static final int LONG_STEP = 30000;

    private static final String WATCH = "watch";

    static Intent intent(Context context, Video video) {
        return intent(context, video, false);
    }

    static Intent intent(Context context, Video video, boolean watch) {
        Source.open(video);
        Intent intent = new Intent(context, PlayerActivity.class).putExtra(WATCH, watch);
        String fixture = Source.fixtureMode();
        if (fixture != null) intent.putExtra(Source.EXTRA_FIXTURE, fixture);
        return intent;
    }

    private Intent browserIntent() {
        return new Intent(Intent.ACTION_VIEW, Uri.parse(video.watchUrl)).addCategory(Intent.CATEGORY_BROWSABLE);
    }

    private boolean hasBrowser() {
        return Source.fixtureMode() == null && browserIntent().resolveActivity(getPackageManager()) != null;
    }

    private void openBrowser() {
        try {
            startActivity(browserIntent());
            finish();
        } catch (ActivityNotFoundException | SecurityException e) {
            toast("No browser is available.");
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
    private WatchPage watchPage;
    private AlertDialog signInDialog;
    private String playbackDiagnostic;
    private View webFullScreen;
    private WebChromeClient.CustomViewCallback webFullScreenCallback;

    private boolean prepared;
    /** Where to start or carry on, in ms; -1 when the player has it. */
    private int resumeAt = -1;
    /** Whether it should be playing (as opposed to paused by the user). */
    private boolean wanted = true;
    private boolean leaving;
    private boolean resumed;
    private Runnable pendingWatch;
    private Runnable pendingSignIn;
    private final Runnable watchTimeout = () -> watchFailed("Dreaming's watch page didn't load in time.");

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
        if (in.getBooleanExtra(WATCH, false)) openWatch();
        else resolve();
    }

    @Override
    protected void onPause() {
        resumed = false;
        super.onPause();
        if (watchPage != null) watchPage.pausePage();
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
        if (watchPage != null) watchPage.onResume();
        if (pendingWatch != null) {
            Runnable next = pendingWatch;
            pendingWatch = null;
            next.run();
        }
        if (prepared && wanted) {
            if (resumeAt >= 0) player.seekTo(resumeAt);
            player.start();
            flash();
        }
        if (pendingSignIn != null) {
            Runnable next = pendingSignIn;
            pendingSignIn = null;
            next.run();
        }
        main.post(tick);
    }

    @Override
    protected void onDestroy() {
        leaving = true;
        pendingWatch = null;
        pendingSignIn = null;
        if (signInDialog != null) signInDialog.dismiss();
        closeWatch();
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
        playbackDiagnostic = null;
        clearState();
        wanted = true;
        spinner.setVisibility(View.VISIBLE);
        worker.submit(() -> {
            try {
                Playback got = catalog.play(video);
                runOnUiThread(() -> {
                    if (leaving) return;
                    playbackDiagnostic = got.diagnostic;
                    switch (got.status) {
                        case STREAM:
                            try {
                                player.setVideoURI(Uri.parse(got.url));
                            } catch (RuntimeException e) {
                                failed("Couldn't play it", "The phone can't play this stream.");
                            }
                            break;
                        case SIGN_IN:
                            spinner.setVisibility(View.GONE);
                            if (Source.fixtureMode() != null) {
                                showState("Dreaming requires sign-in", "Continue on Dreaming to sign in or create a free account.",
                                    "Continue on Dreaming", this::openWatch, null, null);
                            } else {
                                showState("Dreaming requires sign-in", "Sign in with your Dreaming account to watch here.",
                                    "Sign in with email", () -> signInInput(false), "Watch on Dreaming", this::openWatch);
                            }
                            break;
                        case UNAVAILABLE:
                            failed("Video unavailable", "Dreaming didn't provide a playable free stream for this session.");
                            break;
                    }
                });
            } catch (Exception e) {
                // Don't show exception text: a network/media error can contain a signed URL.
                runOnUiThread(() -> {
                    if (!leaving) failed("Couldn't open it", "Check your connection or try the Dreaming watch page.");
                });
            }
        });
    }

    private void signInInput(boolean enteringCode) {
        EditText input = new EditText(this);
        input.setSingleLine(true);
        input.setSaveEnabled(false);
        input.setImportantForAutofill(View.IMPORTANT_FOR_AUTOFILL_NO);
        input.setHint(enteringCode ? "4-digit code" : "Email address");
        input.setInputType(enteringCode ? InputType.TYPE_CLASS_NUMBER | InputType.TYPE_NUMBER_VARIATION_PASSWORD
            : InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_VARIATION_EMAIL_ADDRESS | InputType.TYPE_TEXT_FLAG_NO_SUGGESTIONS);
        input.setFilters(new InputFilter[]{new InputFilter.LengthFilter(enteringCode ? 4 : 254)});
        input.setImeOptions(EditorInfo.IME_ACTION_DONE | EditorInfo.IME_FLAG_NO_PERSONALIZED_LEARNING);
        LinearLayout body = vertical();
        body.setPadding(dp(16), 0, dp(16), 0);
        body.addView(input);
        AlertDialog dialog = new AlertDialog.Builder(this)
            .setTitle(enteringCode ? "Enter the email code" : "Sign in to Dreaming")
            .setMessage(enteringCode ? "Enter the code Dreaming sent to your email."
                : "Use the email for your existing Dreaming account.")
            .setView(body).setPositiveButton(enteringCode ? "Verify" : "Send code", null)
            .setNegativeButton("Cancel", null).create();
        dialog.setOnDismissListener(d -> {
            input.setText("");
            signInDialog = null;
        });
        dialog.getWindow().addFlags(WindowManager.LayoutParams.FLAG_SECURE);
        signInDialog = dialog;
        dialog.show();
        Runnable submit = () -> {
            String value = input.getText().toString().trim();
            if (!(enteringCode ? value.matches("[0-9]{4}") : value.matches("[^\\s@]+@[^\\s@]+"))) {
                input.setError(enteringCode ? "Enter four digits." : "Enter your email address.");
                return;
            }
            dialog.dismiss();
            signIn(enteringCode, value);
        };
        dialog.getButton(AlertDialog.BUTTON_POSITIVE).setOnClickListener(v -> submit.run());
        input.setOnEditorActionListener((v, action, event) -> {
            if (action != EditorInfo.IME_ACTION_DONE) return false;
            submit.run();
            return true;
        });
        input.requestFocus();
    }

    private void signIn(boolean enteringCode, String value) {
        clearState();
        spinner.setVisibility(View.VISIBLE);
        worker.submit(() -> {
            SignIn result;
            try {
                result = enteringCode ? catalog.verifyCode(value) : catalog.requestCode(value);
            } catch (IOException | RuntimeException ignored) {
                result = SignIn.UNAVAILABLE;
            }
            final SignIn outcome = result;
            runOnUiThread(() -> {
                if (leaving) return;
                Runnable next = () -> showSignInResult(enteringCode, outcome);
                if (resumed) next.run();
                else pendingSignIn = next;
            });
        });
    }

    private void showSignInResult(boolean enteringCode, SignIn result) {
        spinner.setVisibility(View.GONE);
        switch (result) {
            case SIGNED_IN:
                retry();
                return;
            case CODE_SENT:
                showState("Check your email", "Dreaming sent a four-digit code.", "Enter code",
                    () -> signInInput(true), "Use another email", () -> signInInput(false));
                signInInput(true);
                return;
            case RATE_LIMITED:
                showState("Try again later", "Dreaming is limiting sign-in attempts.",
                    "Back to playback", this::retry, null, null);
                return;
            case REJECTED:
                if (enteringCode) {
                    showState("Code not accepted", "Check the code or request a new one.",
                        "Enter code", () -> signInInput(true), "Request a new code", () -> signInInput(false));
                } else {
                    showState("Couldn't send a code", "Check your email or sign in on Dreaming.",
                        "Try again", () -> signInInput(false), "Watch on Dreaming", this::openWatch);
                }
                return;
            default:
                showState("Sign-in unavailable", "Dreaming didn't accept an email-code sign-in this time.",
                    "Try again", () -> signInInput(false), "Watch on Dreaming", this::openWatch);
        }
    }

    private void openWatch() {
        clearState();
        if (Source.fixtureMode() != null) {
            watchFailed("The built-in web viewer is unavailable.");
            return;
        }
        try {
            if (!WatchPage.supported(this)) {
                watchFailed("This phone's web viewer is too old for Dreaming. Update Android System WebView if available.");
                return;
            }
        } catch (RuntimeException | LinkageError e) {
            watchFailed("The built-in web viewer is unavailable.");
            return;
        }
        spinner.setVisibility(View.VISIBLE);
        worker.submit(() -> {
            String guest = null;
            try {
                guest = catalog.watchGuest(video);
            } catch (Exception ignored) { }
            final String session = guest;
            runOnUiThread(() -> {
                if (leaving) return;
                Runnable next = () -> {
                    if (session == null) watchFailed("Couldn't start the official Dreaming session.");
                    else showWatch(session);
                };
                if (resumed) next.run();
                else pendingWatch = next;
            });
        });
    }

    private void showWatch(String guest) {
        try {
            watchPage = new WatchPage(this);
            watchPage.setWebChromeClient(new WebChromeClient() {
                @Override public void onShowCustomView(View view, CustomViewCallback callback) {
                    if (!resumed || webFullScreen != null || watchPage == null) {
                        callback.onCustomViewHidden();
                        return;
                    }
                    webFullScreen = view;
                    webFullScreenCallback = callback;
                    getWindow().addFlags(WindowManager.LayoutParams.FLAG_FULLSCREEN);
                    root.addView(view, new FrameLayout.LayoutParams(-1, -1));
                    view.requestFocus();
                }

                @Override public void onHideCustomView() { hideWebFullScreen(); }
            });
            // The website handles credentials. Exclude its view from screenshots and recents.
            getWindow().addFlags(WindowManager.LayoutParams.FLAG_SECURE);
            getWindow().clearFlags(WindowManager.LayoutParams.FLAG_FULLSCREEN);
            root.addView(watchPage, new FrameLayout.LayoutParams(-1, -1));
            watchPage.requestFocus();
            spinner.bringToFront();
            main.postDelayed(watchTimeout, 30000);
            watchPage.open(video.watchUrl, guest, new WatchPage.Listener() {
                @Override public void ready() {
                    main.removeCallbacks(watchTimeout);
                    spinner.setVisibility(View.GONE);
                }

                @Override public void failed(String reason) {
                    // Remove/destroy the viewer after leaving the WebView callback.
                    main.post(() -> {
                        if (!leaving && watchPage != null) watchFailed(reason);
                    });
                }
            });
        } catch (RuntimeException | LinkageError e) {
            watchFailed("The built-in web viewer is unavailable.");
        }
    }

    private void hideWebFullScreen() {
        if (webFullScreen == null) return;
        root.removeView(webFullScreen);
        webFullScreen = null;
        getWindow().clearFlags(WindowManager.LayoutParams.FLAG_FULLSCREEN);
        WebChromeClient.CustomViewCallback callback = webFullScreenCallback;
        webFullScreenCallback = null;
        callback.onCustomViewHidden();
        if (watchPage != null) watchPage.requestFocus();
    }

    private void closeWatch() {
        main.removeCallbacks(watchTimeout);
        if (watchPage == null) return;
        hideWebFullScreen();
        WatchPage old = watchPage;
        watchPage = null;
        root.removeView(old);
        old.dispose();
        getWindow().clearFlags(WindowManager.LayoutParams.FLAG_SECURE);
        getWindow().addFlags(WindowManager.LayoutParams.FLAG_FULLSCREEN);
    }

    private void watchFailed(String reason) {
        closeWatch();
        spinner.setVisibility(View.GONE);
        boolean browser = hasBrowser();
        showState("Can't open Dreaming here", browser ? reason : reason + " No browser is installed.",
            "Try playback again", this::retry, browser ? "Open in browser" : null, this::openBrowser);
    }

    @Override public void onBackPressed() {
        if (webFullScreen != null) hideWebFullScreen();
        else if (watchPage == null || !watchPage.goBackWithinPage()) super.onBackPressed();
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
        if (BuildConfig.PLAYBACK_TRIAL && playbackDiagnostic != null) {
            showState(title, detail, "Try again", this::retry, "Playback details", () -> new AlertDialog.Builder(this)
                .setTitle("Playback details").setMessage(playbackDiagnostic).setPositiveButton("Close", null).show());
        } else {
            showState(title, detail, "Try again", this::retry, "Watch on Dreaming", this::openWatch);
        }
    }

    private void retry() {
        int saved = history.position(video.id);
        resumeAt = saved > 0 ? saved * 1000 : 0;
        resolve();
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
        if (watchPage != null) {
            int key = event.getKeyCode();
            if (key == KeyEvent.KEYCODE_MENU || key == KeyEvent.KEYCODE_SOFT_LEFT) {
                if (event.getAction() == KeyEvent.ACTION_UP && !event.isCanceled()) watchMenu();
                return true;
            }
            return super.dispatchKeyEvent(event);
        }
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

    private void watchMenu() {
        PopupMenu menu = new PopupMenu(this, webFullScreen == null ? watchPage : webFullScreen);
        menu.getMenu().add("Back to feed").setOnMenuItemClickListener(item -> { finish(); return true; });
        if (hasBrowser()) menu.getMenu().add("Open in browser").setOnMenuItemClickListener(item -> {
            openBrowser();
            return true;
        });
        menu.show();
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
