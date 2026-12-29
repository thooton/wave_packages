package com.dreamingspanish.xp3;

import android.app.AlertDialog;
import android.content.Intent;
import android.os.Bundle;
import android.text.InputFilter;
import android.text.InputType;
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
import android.widget.ListView;
import android.widget.PopupMenu;
import android.widget.ProgressBar;
import android.widget.TextView;
import android.widget.Toast;

import com.dreamingspanish.xp3.catalog.Catalog;
import com.dreamingspanish.xp3.catalog.Page;
import com.dreamingspanish.xp3.catalog.Video;
import com.xp3.common.ui.BaseActivity;
import com.xp3.common.ui.Family;
import com.xp3.common.ui.Ui;

import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.ExecutorService;

/**
 * The feed: every free video, easiest first, a page at a time in both
 * directions. Each row leads with its difficulty (0 to 100). OK plays the
 * video; Menu (or the left softkey) goes to a difficulty; a digit starts
 * typing one.
 */
public final class MainActivity extends BaseActivity {

    /** How close to either end of what is loaded the selection gets before the next page is fetched. */
    private static final int AHEAD = 4;

    private final ExecutorService worker = Ui.worker("dreaming-feed");
    /** Bumped by every new start of the feed, so a late page for an old one is dropped. */
    private int generation;

    private Catalog catalog;
    private History history;
    private TextView header;
    private FrameLayout content;
    private ListView list;
    private FeedAdapter adapter;

    private final List<Video> videos = new ArrayList<Video>();
    private String prev;
    private String next;
    private boolean loadingPrev;
    private boolean loadingNext;
    private String prevFailed;
    private String nextFailed;
    /** The difficulty the feed was last asked to start from, for Try again; -1 for the start. */
    private int asked = -1;
    private AlertDialog jump;

    @Override
    protected void onCreate(Bundle state) {
        super.onCreate(state);
        catalog = Source.get(this, getIntent());
        history = new History(this);
        build();
        start(history.feed(), false);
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
        if (adapter != null) adapter.notifyDataSetChanged();
    }

    @Override
    protected void onDestroy() {
        worker.shutdownNow();
        super.onDestroy();
    }

    // ---- The screen ---------------------------------------------------------

    private void build() {
        LinearLayout root = vertical();
        root.setBackgroundColor(color(R.color.row));

        header = new TextView(this);
        header.setTextAppearance(com.xp3.common.ui.R.style.FamilyTitle);
        header.setBackgroundColor(color(R.color.primary));
        header.setGravity(Gravity.CENTER_VERTICAL);
        header.setPadding(dp(10), 0, dp(10), 0);
        root.addView(header, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(30)));

        content = new FrameLayout(this);
        root.addView(content, Ui.weighted());

        list = new ListView(this);
        list.setId(View.generateViewId());
        Family.list(list);
        list.setItemsCanFocus(false);
        list.setDefaultFocusHighlightEnabled(false);
        adapter = new FeedAdapter(this, videos, history);
        list.setAdapter(adapter);
        list.setOnItemClickListener((parent, view, position, id) -> clicked(position));
        Ui.onSelect(list, position -> {
            adapter.trackSelectedPosition(position);
            selected(position);
        });
        list.setOnKeyListener((view, key, event) -> {
            // Up from the first row: the easier videos before it.
            if (key == KeyEvent.KEYCODE_DPAD_UP && event.getAction() == KeyEvent.ACTION_DOWN
                    && list.getSelectedItemPosition() == 0 && prev != null) {
                if (prevFailed != null || !loadingPrev) loadPrev();
                return true;
            }
            return false;
        });
        setContentView(root);
    }

    /** The header says the selected video's level; with nothing to say, there is none. */
    private void title(String text) {
        header.setText(text);
        header.setVisibility(text.isEmpty() ? View.GONE : View.VISIBLE);
    }

    private void showList() {
        if (list.getParent() != content) Ui.fill(content, list);
        list.requestFocus();
    }

    private void showSpinner() {
        title("");
        FrameLayout frame = new FrameLayout(this);
        frame.setBackgroundColor(color(R.color.row));
        ProgressBar spinner = new ProgressBar(this);
        spinner.setIndeterminateTintList(android.content.res.ColorStateList.valueOf(color(R.color.focus_rule)));
        frame.addView(spinner, new FrameLayout.LayoutParams(dp(36), dp(36), Gravity.CENTER));
        frame.setFocusable(true);
        frame.setDefaultFocusHighlightEnabled(false);
        Ui.fill(content, frame);
        frame.requestFocus();
    }

    /** A state with a title, a detail, and (when given) its one action as a button. */
    private void showState(String title, String detail, String action, Runnable act) {
        title("");
        LinearLayout box = vertical();
        box.setGravity(Gravity.CENTER);
        box.setBackgroundColor(color(R.color.row));
        TextView words = Family.empty(this, title, detail);
        words.setFocusable(action == null);
        box.addView(words, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        View focus = words;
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
        Ui.fill(content, box);
        focus.requestFocus();
    }

    // ---- Paging -------------------------------------------------------------

    /** Starts the feed over, at the first video at or above `difficulty` (or at the start, for -1). */
    private void start(int difficulty, boolean refresh) {
        final int gen = ++generation;
        asked = difficulty;
        loadingPrev = loadingNext = false;
        prevFailed = nextFailed = null;
        showSpinner();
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
                if (got == null) {
                    showState("Couldn't load the videos", why, "Try again", () -> start(asked, false));
                    return;
                }
                started(got, difficulty);
            });
        });
    }

    private void started(Page page, int difficulty) {
        videos.clear();
        videos.addAll(page.videos);
        prev = page.prev;
        next = page.next;
        if (videos.isEmpty() && prev == null) {
            showState("No free videos", null, "Try again", () -> start(-1, true));
            return;
        }
        adapter.setEnds(prev != null, next != null);
        adapter.notifyDataSetChanged();
        showList();
        if (videos.isEmpty()) {
            // Past the hardest free video: show the hardest ones, the last of them selected.
            loadPrev();
            return;
        }
        int first = adapter.offset();
        list.setSelectionFromTop(first, 0);
        adapter.trackSelectedPosition(first);
        selected(first);
    }

    private void loadNext() {
        if (next == null || loadingNext) return;
        final int gen = generation;
        final String cursor = next;
        loadingNext = true;
        nextFailed = null;
        adapter.setStates(prevState(), nextState());
        worker.submit(() -> {
            Page page = null;
            String failed = null;
            try {
                page = catalog.page(cursor);
            } catch (Exception e) {
                failed = reason(e);
            }
            final Page got = page;
            final String why = failed;
            runOnUiThread(() -> {
                if (gen != generation || isDestroyed()) return;
                loadingNext = false;
                if (got == null) {
                    nextFailed = why;
                } else {
                    videos.addAll(got.videos);
                    next = got.next;
                }
                adapter.setEnds(prev != null, next != null);
                adapter.setStates(prevState(), nextState());
                adapter.notifyDataSetChanged();
                // Still near the end (a short page): keep going.
                if (got != null) selected(list.getSelectedItemPosition());
            });
        });
    }

    private void loadPrev() {
        if (prev == null || loadingPrev) return;
        final int gen = generation;
        final String cursor = prev;
        loadingPrev = true;
        prevFailed = null;
        adapter.setStates(prevState(), nextState());
        worker.submit(() -> {
            Page page = null;
            String failed = null;
            try {
                page = catalog.page(cursor);
            } catch (Exception e) {
                failed = reason(e);
            }
            final Page got = page;
            final String why = failed;
            runOnUiThread(() -> {
                if (gen != generation || isDestroyed()) return;
                loadingPrev = false;
                if (got == null) {
                    prevFailed = why;
                    adapter.setStates(prevState(), nextState());
                    return;
                }
                prepend(got);
            });
        });
    }

    /** Puts a page of easier videos above, keeping the selected row where it is on screen. */
    private void prepend(Page page) {
        int selected = list.getSelectedItemPosition();
        View row = list.getSelectedView();
        int top = row != null ? row.getTop() : 0;
        int oldOffset = adapter.offset();
        boolean onTopRow = oldOffset == 1 && selected <= 0;
        boolean wasEmpty = videos.isEmpty();
        videos.addAll(0, page.videos);
        prev = page.prev;
        adapter.setEnds(prev != null, next != null);
        adapter.setStates(prevState(), nextState());
        adapter.notifyDataSetChanged();
        int added = page.videos.size();
        int target;
        if (wasEmpty) {
            // Jumped past the hardest: land on the hardest.
            target = adapter.offset() + videos.size() - 1;
            top = Math.max(0, list.getHeight() - dp(60));
        } else if (onTopRow || selected < 0) {
            // Up from the loading row: the video just above the old first one.
            target = adapter.offset() + added - 1;
        } else {
            target = selected - oldOffset + adapter.offset() + added;
        }
        if (target < 0) target = 0;
        list.setSelectionFromTop(target, top);
        adapter.trackSelectedPosition(target);
        selected(target);
    }

    private String prevState() {
        if (prevFailed != null) return "Couldn't load easier videos";
        return loadingPrev ? "" : null;
    }

    private String nextState() {
        if (nextFailed != null) return "Couldn't load more";
        return loadingNext ? "" : null;
    }

    private void clicked(int position) {
        Object item = adapter.getItem(position);
        if (item instanceof Video) {
            play((Video) item);
        } else if (position == 0 && prev != null) {
            loadPrev();
        } else if (next != null) {
            loadNext();
        }
    }

    /** The d-pad landed on `position`: the header follows it, and nearing either end fetches more. */
    private void selected(int position) {
        if (position < 0) return;
        Object item = adapter.getItem(position);
        if (item instanceof Video) {
            Video video = (Video) item;
            String level = Look.level(video.level);
            title(level != null ? level : "");
            history.feed(video.difficulty);
        }
        int index = position - adapter.offset();
        if (next != null && nextFailed == null && index >= videos.size() - AHEAD) loadNext();
        if (prev != null && prevFailed == null && index < 0) loadPrev();
    }

    private void play(Video video) {
        Intent intent = PlayerActivity.intent(this, video);
        startActivity(intent);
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
            askDifficulty(String.valueOf(key - KeyEvent.KEYCODE_0));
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
        View anchor = list.getParent() == content && list.getSelectedView() != null ? list.getSelectedView() : header;
        PopupMenu popup = new PopupMenu(this, anchor);
        popup.getMenu().add(0, 1, 0, "Go to difficulty");
        popup.getMenu().add(0, 2, 1, "Easiest first");
        final Video video = selectedVideo();
        popup.getMenu().add(0, 3, 2, "Refresh");
        if (catalog.signedIn()) popup.getMenu().add(0, 4, 3, "Sign out");
        popup.setOnMenuItemClickListener(item -> {
            switch (item.getItemId()) {
                case 1: askDifficulty(null); return true;
                case 2: start(-1, false); return true;
                case 3: start(video != null ? video.difficulty : asked, true); return true;
                case 4:
                    catalog.signOut();
                    Toast.makeText(this, "Signed out", Toast.LENGTH_SHORT).show();
                    return true;
                default: return false;
            }
        });
        popup.show();
    }

    private Video selectedVideo() {
        if (list.getParent() != content) return null;
        Object item = adapter.getItem(list.getSelectedItemPosition());
        return item instanceof Video ? (Video) item : null;
    }

    /** Asks for a difficulty from 0 to 100 and starts the feed there. `typed` is a first digit, or null for the current one. */
    private void askDifficulty(String typed) {
        if (jump != null && jump.isShowing()) return;
        final EditText field = new EditText(this);
        field.setInputType(InputType.TYPE_CLASS_NUMBER);
        field.setFilters(new InputFilter[] {new InputFilter.LengthFilter(3)});
        field.setSingleLine(true);
        field.setTextSize(18);
        field.setGravity(Gravity.CENTER);
        field.setImeOptions(EditorInfo.IME_ACTION_GO);
        field.setHint("0 to 100");
        Video current = selectedVideo();
        if (typed != null) {
            field.setText(typed);
            field.setSelection(typed.length());
        } else if (current != null) {
            field.setText(String.valueOf(current.difficulty));
            field.selectAll();
        }
        FrameLayout box = new FrameLayout(this);
        box.setPadding(dp(20), dp(8), dp(20), 0);
        box.addView(field, new FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        jump = new AlertDialog.Builder(this)
            .setTitle("Go to difficulty")
            .setView(box)
            .setPositiveButton("Go", (d, w) -> go(field))
            .setNegativeButton("Cancel", null)
            .create();
        field.setOnEditorActionListener((v, action, event) -> {
            if (action != EditorInfo.IME_ACTION_GO && action != EditorInfo.IME_ACTION_DONE) return false;
            go(field);
            jump.dismiss();
            return true;
        });
        // OK in the field goes at once (T9 keypads send it as DPAD_CENTER).
        field.setOnKeyListener((v, key, event) -> {
            if (!Ui.isOk(key)) return false;
            if (event.getAction() == KeyEvent.ACTION_UP) {
                go(field);
                jump.dismiss();
            }
            return true;
        });
        jump.getWindow().setSoftInputMode(WindowManager.LayoutParams.SOFT_INPUT_STATE_VISIBLE);
        jump.show();
        field.requestFocus();
    }

    private void go(EditText field) {
        String text = field.getText().toString().trim();
        if (text.isEmpty()) return;
        int value;
        try {
            value = Integer.parseInt(text);
        } catch (NumberFormatException e) {
            return;
        }
        start(Math.max(0, Math.min(100, value)), false);
    }
}
