package com.dreamingspanish.xp3;

import android.content.Intent;
import android.os.Bundle;
import android.view.KeyEvent;
import android.widget.FrameLayout;
import android.widget.Toast;

import com.dreamingspanish.xp3.catalog.Catalog;
import com.dreamingspanish.xp3.catalog.Page;
import com.dreamingspanish.xp3.catalog.Video;
import com.xp3.common.ui.BaseActivity;
import com.xp3.common.ui.Ui;

import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.ExecutorService;

/**
 * The feed: every free video, easiest first, a page at a time in both
 * directions. Each row leads with its difficulty (0 to 100) and wears its
 * colour. OK plays the video; Menu (or the left softkey) goes to a
 * difficulty; a digit starts typing one.
 */
public final class MainActivity extends BaseActivity {

    /** How close to either end of what is loaded the selection gets before the next page is fetched. */
    private static final int AHEAD = 4;

    private final ExecutorService worker = Ui.worker("dreaming-feed");
    /** Bumped by every new start of the feed, so a late page for an old one is dropped. */
    private int generation;

    private Catalog catalog;
    private History history;
    private FrameLayout content;
    private FeedView feed;

    private final List<Video> videos = new ArrayList<Video>();
    private String prev;
    private String next;
    private boolean loadingPrev;
    private boolean loadingNext;
    /** A new start is on its way, and what is here is about to go. */
    private boolean starting;
    private final Runnable waiting = this::showWaiting;
    private String prevFailed;
    private String nextFailed;
    /** The difficulty the feed was last asked to start from, for Try again; -1 for the start. */
    private int asked = -1;
    private JumpDialog jump;
    /** The video last opened, or last played after it: the feed keeps up with the player. */
    private Video playing = Source.opened();
    /** The one to select when the feed has started over, if it is there. */
    private Video landing;

    @Override
    protected void onCreate(Bundle state) {
        super.onCreate(state);
        // Opened first from elsewhere (Wave, say) and now from the launcher or the notification,
        // Android puts a second feed over the player. What is under it is what was wanted.
        if (!isTaskRoot() && Intent.ACTION_MAIN.equals(getIntent().getAction())) {
            finish();
            return;
        }
        catalog = Source.get(this, getIntent());
        history = new History(this);
        build();
        if (Lesson.current() == null) new Thread(() -> Downloads.sweep(getApplicationContext()), "dreaming-sweep").start();
        // Its screen was swept away while the lesson carried on: the app opens on the lesson.
        Lesson lesson = Lesson.current();
        boolean back = state == null && lesson != null && lesson.carrying();
        if (back) landing = lesson.video();
        start(history.feed(), false);
        if (back) startActivity(PlayerActivity.intent(this, lesson.video()));
    }

    @Override
    protected void onNewIntent(Intent intent) {
        super.onNewIntent(intent);
        if (intent.hasExtra(Source.EXTRA_FIXTURE)) {
            setIntent(intent);
            catalog = Source.get(this, intent);
            start(-1, false);
        }
    }

    @Override
    protected void onResume() {
        super.onResume();
        // Back from the player: its row may now be watched, or part watched.
        feed.invalidate();
        Video video = Source.opened();
        if (video == playing) return;
        playing = video;
        int row = videos.indexOf(video);
        if (starting) return;
        if (row >= 0) {
            feed.select(row);
        } else {
            landing = video;
            start(video.difficulty, false);
        }
    }

    @Override
    protected void onDestroy() {
        worker.shutdownNow();
        if (feed != null) feed.shutdown();
        super.onDestroy();
    }

    // ---- The screen ---------------------------------------------------------

    private void build() {
        content = new FrameLayout(this);
        feed = new FeedView(this, history, new FeedView.Listener() {
            @Override
            public void selected(int position) {
                near(position);
            }

            @Override
            public void settled(int position) {
                Video video = feed.selectedVideo();
                if (video != null) history.feed(video.difficulty);
            }

            @Override
            public void clicked(int position) {
                open(position);
            }
        });
        setContentView(content);
    }

    private void showWaiting() {
        StateView wait = StateView.waiting(this);
        Ui.fill(content, wait);
        wait.focus();
    }

    private void showFeed() {
        if (feed.getParent() == content) return;
        Ui.fill(content, feed);
        feed.requestFocus();
    }

    private void showState(String title, String detail, String action, Runnable act) {
        StateView state = new StateView(this, title, detail, false).action(action, act);
        Ui.fill(content, state);
        state.focus();
    }

    // ---- Paging -------------------------------------------------------------

    /** Starts the feed over, at the first video at or above `difficulty` (or at the start, for -1). */
    private void start(int difficulty, boolean refresh) {
        final int gen = ++generation;
        asked = difficulty;
        loadingPrev = loadingNext = false;
        prevFailed = nextFailed = null;
        starting = true;
        // Usually the page is at hand: the wait shows only once there is one.
        content.removeCallbacks(waiting);
        if (feed.getParent() == content) content.postDelayed(waiting, 200);
        else showWaiting();
        worker.submit(() -> {
            Page page;
            String failed = null;
            try {
                if (refresh) catalog.refresh();
                page = difficulty < 0 ? catalog.page(null) : catalog.from(difficulty);
            } catch (Exception e) {
                page = null;
                failed = reason(e);
            }
            final Page got = page;
            final String why = failed;
            runOnUiThread(() -> {
                if (gen != generation || isDestroyed()) return;
                starting = false;
                content.removeCallbacks(waiting);
                if (got == null) {
                    showState("Couldn't load the videos", why, "Try again", () -> start(asked, false));
                    return;
                }
                started(got);
            });
        });
    }

    private void started(Page page) {
        videos.clear();
        videos.addAll(page.videos);
        prev = page.prev;
        next = page.next;
        if (videos.isEmpty() && prev == null) {
            showState("No free videos", null, "Try again", () -> start(-1, true));
            return;
        }
        feed.show(videos, before(), after());
        int row = videos.indexOf(landing);
        if (row >= 0) feed.select(row);
        landing = null;
        showFeed();
    }

    private void loadNext() {
        if (next == null || loadingNext) return;
        final int gen = generation;
        final String cursor = next;
        loadingNext = true;
        nextFailed = null;
        feed.ends(before(), after());
        fetch(cursor, (page, why) -> {
            if (gen != generation) return;
            loadingNext = false;
            nextFailed = why;
            if (page != null) {
                videos.addAll(page.videos);
                next = page.next;
            }
            feed.ends(before(), after());
            // Its row may be the selected one, and a short page may leave the end still near.
            if (page != null) feed.appended();
        });
    }

    private void loadPrev() {
        if (prev == null || loadingPrev) return;
        final int gen = generation;
        final String cursor = prev;
        loadingPrev = true;
        prevFailed = null;
        feed.ends(before(), after());
        fetch(cursor, (page, why) -> {
            if (gen != generation) return;
            loadingPrev = false;
            prevFailed = why;
            if (page != null) {
                boolean first = videos.isEmpty();
                videos.addAll(0, page.videos);
                prev = page.prev;
                // Jumped past the hardest: land on the hardest.
                if (first) {
                    feed.ends(before(), after());
                    feed.select(videos.size() - 1);
                } else {
                    feed.prepended(page.videos.size(), before(), after());
                }
            } else {
                feed.ends(before(), after());
            }
        });
    }

    private interface Fetched {
        /** The page, or null and why not. On the main thread, while the screen is there. */
        void done(Page page, String why);
    }

    private void fetch(String cursor, Fetched fetched) {
        worker.submit(() -> {
            Page page = null;
            String failed = null;
            try {
                page = catalog.page(cursor);
            } catch (Exception e) {
                failed = reason(e);
                if (failed == null) failed = "";
            }
            final Page got = page;
            final String why = failed;
            runOnUiThread(() -> {
                if (!isDestroyed()) fetched.done(got, why);
            });
        });
    }

    private String before() {
        if (prev == null) return FeedView.NONE;
        return prevFailed != null ? "Couldn't load easier" : FeedView.MORE;
    }

    private String after() {
        if (next == null) return FeedView.NONE;
        return nextFailed != null ? "Couldn't load more" : FeedView.MORE;
    }

    private void open(int position) {
        if (starting) return;
        Video video = feed.selectedVideo();
        if (video != null) startActivity(PlayerActivity.intent(this, playing = video));
        else if (position < 0) loadPrev();
        else loadNext();
    }

    /** Nearing either end fetches more. */
    private void near(int position) {
        if (starting) return;
        if (nextFailed == null && position >= videos.size() - AHEAD) loadNext();
        if (prevFailed == null && position < AHEAD) loadPrev();
    }

    private static String reason(Exception e) {
        String message = e.getMessage();
        if (e instanceof java.net.UnknownHostException || e instanceof java.net.ConnectException) return "No connection";
        if (e instanceof java.net.SocketTimeoutException) return "The connection timed out";
        return message == null || message.isEmpty() ? null : message;
    }

    // ---- Keys and the menu --------------------------------------------------

    @Override
    public boolean onKeyDown(int key, KeyEvent event) {
        if (key == KeyEvent.KEYCODE_MENU || key == KeyEvent.KEYCODE_SOFT_LEFT) return true;
        if (key >= KeyEvent.KEYCODE_0 && key <= KeyEvent.KEYCODE_9 && event.getRepeatCount() == 0) {
            askDifficulty(key - KeyEvent.KEYCODE_0);
            return true;
        }
        return super.onKeyDown(key, event);
    }

    @Override
    public boolean onKeyUp(int key, KeyEvent event) {
        if (key == KeyEvent.KEYCODE_MENU || key == KeyEvent.KEYCODE_SOFT_LEFT) {
            if (!event.isCanceled()) menu();
            return true;
        }
        return super.onKeyUp(key, event);
    }

    private void menu() {
        final Video video = selectedVideo();
        MenuCard menu = new MenuCard(this)
            .add("Go to difficulty", () -> askDifficulty(-1))
            .add("Easiest first", () -> start(-1, false))
            .add("Refresh", () -> start(video != null ? video.difficulty : asked, true));
        if (catalog.signedIn()) menu.add("Sign out", () -> {
            catalog.signOut();
            new Thread(() -> Downloads.clear(getApplicationContext()), "dreaming-sweep").start();
            Toast.makeText(this, "Signed out", Toast.LENGTH_SHORT).show();
        });
        menu.show();
    }

    private Video selectedVideo() {
        return feed.getParent() == content ? feed.selectedVideo() : null;
    }

    /** Asks for a difficulty from 0 to 100 and starts the feed there. `typed` is a digit already pressed, or -1. */
    private void askDifficulty(int typed) {
        if (jump != null && jump.isShowing()) return;
        Video video = selectedVideo();
        int current = video != null ? video.difficulty : Math.max(0, asked);
        jump = new JumpDialog(this, current, typed, difficulty -> start(difficulty, false));
        jump.show();
    }
}
