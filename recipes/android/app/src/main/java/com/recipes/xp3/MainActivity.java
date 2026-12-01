package com.recipes.xp3;

import android.content.Intent;
import android.graphics.Outline;
import android.os.Bundle;
import android.text.InputFilter;
import android.text.InputType;
import android.text.SpannableStringBuilder;
import android.text.TextUtils;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewOutlineProvider;
import android.view.inputmethod.EditorInfo;
import android.widget.BaseAdapter;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.GridView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ListView;
import android.widget.PopupMenu;
import android.widget.TextView;

import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.StateListDrawable;

import com.xp3.common.ui.Setup;
import com.xp3.common.ui.Ui;

import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Future;

/**
 * The search: a box on cream, and under it ideas to start from until the
 * first search, then the recipes the source finds, a page at a time. OK in
 * the box searches; OK on an idea searches for it; OK on a result opens
 * it. Moving onto the last result fetches the next page.
 */
public final class MainActivity extends Screen {

    /** `am start -n com.recipes.xp3/.MainActivity -e sample 1`: the made-up recipes, with no setup and no network. */
    static final String EXTRA_SAMPLE = "sample";

    /** The ideas on the home screen: a word to search for, and a picture of it. */
    private static final String[] IDEAS = {"Chicken", "Pasta", "Baking", "Soup", "Eggs", "Vegetarian"};
    private static final int[] IDEA_PICTURES = {
        R.drawable.idea_chicken, R.drawable.idea_pasta, R.drawable.idea_baking,
        R.drawable.idea_soup, R.drawable.idea_eggs, R.drawable.idea_vegetarian,
    };
    private static final int COLUMNS = 2;

    private final ExecutorService worker = Ui.worker("recipes-search");
    private Future<?> running;
    /** Bumped by every search, page and cancel, so a late answer to an old one is dropped. */
    private int generation;

    private Source source;
    private boolean severalSources;
    private boolean sample;
    /** The setup the source was made from, to start over when it changes. */
    private String setupStamp;
    private EditText field;
    private FrameLayout content;
    private View ideas;
    private GridView grid;
    private TextView collections;
    private ListView list;
    private final ResultAdapter adapter = new ResultAdapter();

    /** What is on the list, and the query it is for (null before any search). */
    private final List<Hit> hits = new ArrayList<Hit>();
    private String shownQuery;
    private int nextPage;
    private boolean more;
    /** The next page is on its way. */
    private boolean loadingMore;
    /** Why the next page didn't come, while that is the last thing on the list. */
    private Failure moreFailed;
    /** A first page is on its way (as opposed to a next one). */
    private boolean searching;

    @Override
    protected void onCreate(Bundle state) {
        super.onCreate(state);
        sample = getIntent().hasExtra(EXTRA_SAMPLE);
        if (!sample && !Setup.require(this)) return;
        setupStamp = sample ? null : Setup.stamp(this);
        source = sample ? Backend.sample().source() : Backend.get(this).source();
        severalSources = source instanceof Combined && ((Combined) source).sources().size() > 1;
        build();
        showBlank();
    }

    @Override
    protected void onResume() {
        super.onResume();
        // A setup imported again or signed out from the setup screen: start over with it.
        if (setupStamp != null && !setupStamp.equals(Setup.stamp(this))) recreate();
    }

    @Override
    protected void onDestroy() {
        cancel();
        worker.shutdownNow();
        super.onDestroy();
    }

    // ---- The screen ---------------------------------------------------------

    private void build() {
        LinearLayout root = vertical();
        root.setBackgroundColor(color(R.color.cream));

        FrameLayout bar = new FrameLayout(this);
        bar.setBackgroundColor(color(R.color.cream));
        bar.setPadding(dp(10), dp(8), dp(10), dp(8));
        field = new EditText(this);
        field.setId(View.generateViewId());
        field.setBackground(searchBox());
        field.setElevation(dp(2));
        field.setPadding(dp(10), 0, dp(10), 0);
        field.setCompoundDrawablesRelativeWithIntrinsicBounds(R.drawable.ic_search, 0, 0, 0);
        field.setCompoundDrawablePadding(dp(8));
        field.setTextSize(TypedValue.COMPLEX_UNIT_SP, Look.BODY);
        field.setTextColor(color(R.color.ink));
        field.setHintTextColor(color(R.color.faint));
        field.setHint("Search recipes");
        field.setIncludeFontPadding(false);
        field.setSingleLine(true);
        field.setGravity(Gravity.CENTER_VERTICAL);
        // The stock keypad treats NO_SUGGESTIONS as a non-predictive field.
        field.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_AUTO_CORRECT);
        field.setTypeface(look.sans);
        field.setImeOptions(EditorInfo.IME_ACTION_SEARCH);
        field.setFilters(new InputFilter[] {new InputFilter.LengthFilter(80)});
        // OK on its press (T9 eats the first release), or the keyboard's Search: search.
        field.setOnKeyListener((view, key, event) -> {
            // Down: into what is under the box (the ideas, the results, Try again).
            if (key == KeyEvent.KEYCODE_DPAD_DOWN) {
                if (event.getAction() != KeyEvent.ACTION_DOWN) return true;
                View below = ideas.getParent() == content ? grid : content.getChildCount() > 0 ? content.getChildAt(0) : null;
                if (below == null) return false;
                if (below.requestFocus(View.FOCUS_DOWN)) hideKeyboard(field);
                return true;
            }
            if (!Ui.isOk(key)) return false;
            if (event.getAction() == KeyEvent.ACTION_DOWN && event.getRepeatCount() == 0) search(query());
            return true;
        });
        field.setOnEditorActionListener((view, action, event) -> {
            if (action != EditorInfo.IME_ACTION_SEARCH) return false;
            search(query());
            return true;
        });
        bar.addView(field, new FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(36)));
        root.addView(bar, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        content = new FrameLayout(this);
        root.addView(content, Ui.weighted());

        list = new ListView(this);
        list.setId(View.generateViewId());
        list.setSelector(new android.graphics.drawable.ColorDrawable(0));
        list.setDivider(new android.graphics.drawable.ColorDrawable(color(R.color.rule)));
        list.setDividerHeight(Math.max(1, dp(1)));
        list.setBackgroundColor(color(R.color.paper));
        list.setCacheColorHint(0);
        list.setAdapter(adapter);
        list.setItemsCanFocus(false);
        list.setNextFocusUpId(field.getId());
        KeyList.install(list, dp(KeyList.STEP_DP), field);
        list.setOnItemClickListener((parent, view, position, id) -> {
            if (position < hits.size()) open(hits.get(position));
            else if (moreFailed != null) loadMore();
        });
        // Onto the last result: the next page, if there is one.
        Ui.onSelect(list, position -> {
            if (position >= hits.size() - 1 && more && !loadingMore && moreFailed == null) loadMore();
        });

        ideas = buildIdeas();
        setContentView(root);
    }

    /** The box: white with a soft shadow; ringed in ink while it has the keys. */
    private StateListDrawable searchBox() {
        GradientDrawable plain = new GradientDrawable();
        plain.setColor(color(R.color.paper));
        plain.setCornerRadius(dp(4));
        GradientDrawable focused = new GradientDrawable();
        focused.setColor(color(R.color.paper));
        focused.setCornerRadius(dp(4));
        focused.setStroke(Math.max(1, Math.round(1.5f * getResources().getDisplayMetrics().density)), color(R.color.ink));
        StateListDrawable states = new StateListDrawable();
        states.addState(new int[] {android.R.attr.state_focused}, focused);
        states.addState(new int[] {}, plain);
        return states;
    }

    /** The Play Store layout adapted to keys: a three-column browse grid and a collections entry. */
    private View buildIdeas() {
        LinearLayout box = vertical();
        box.setBackgroundColor(color(R.color.cream));
        grid = new GridView(this);
        grid.setId(View.generateViewId());
        grid.setNumColumns(COLUMNS);
        grid.setHorizontalSpacing(dp(4));
        grid.setVerticalSpacing(dp(3));
        grid.setPadding(dp(6), 0, dp(6), dp(3));
        grid.setClipToPadding(false);
        grid.setSelector(new android.graphics.drawable.ColorDrawable(0));
        grid.setDrawSelectorOnTop(false);
        grid.setNextFocusUpId(field.getId());
        grid.setAdapter(new IdeaAdapter());
        grid.setOnItemClickListener((parent, view, position, id) -> search(IDEAS[position]));
        box.addView(grid, Ui.weighted());

        collections = type("Browse collections  \u203a", Look.FACTS, look.sansBold, R.color.ink);
        collections.setGravity(Gravity.CENTER);
        collections.setId(View.generateViewId());
        collections.setFocusable(true);
        collections.setBackground(focusCard(color(R.color.paper)));
        collections.setNextFocusUpId(grid.getId());
        collections.setOnClickListener(v -> browseCollections());
        grid.setNextFocusDownId(collections.getId());
        grid.setOnKeyListener((v, key, event) -> {
            int selected = grid.getSelectedItemPosition();
            View destination = key == KeyEvent.KEYCODE_DPAD_UP && selected >= 0 && selected < COLUMNS ? field
                : key == KeyEvent.KEYCODE_DPAD_DOWN && selected >= IDEAS.length - COLUMNS ? collections : null;
            if (destination == null) return false;
            if (event.getAction() == KeyEvent.ACTION_DOWN) destination.requestFocus();
            return true;
        });
        box.addView(collections, new LinearLayout.LayoutParams(-1, dp(38)));
        return box;
    }

    private void browseCollections() {
        hideKeyboard(field);
        startActivity(new Intent(this, CollectionsActivity.class));
    }

    private String query() {
        return field.getText().toString().trim();
    }

    /** Before any search, or after New search: the box, and the ideas under it. */
    private void showBlank() {
        shownQuery = null;
        clearHits();
        Ui.fill(content, ideas);
        focusField();
    }

    private void clearHits() {
        hits.clear();
        more = false;
        loadingMore = false;
        moreFailed = null;
        nextPage = 0;
        adapter.notifyDataSetChanged();
    }

    /** The first page of a search, or that it found nothing. */
    private void showResults(Results results) {
        shownQuery = results.query;
        clearHits();
        hits.addAll(results.hits);
        more = results.more;
        nextPage = 1;
        if (hits.isEmpty()) {
            Ui.fill(content, message("No recipes found", null));
            focusField();
            return;
        }
        Ui.fill(content, list);
        // A list emptied while off the screen stays unfocusable when it comes back; data and focus again.
        adapter.notifyDataSetChanged();
        list.setFocusable(true);
        list.setSelection(0);
        hideKeyboard(field);
        list.requestFocus();
    }

    private void showFailure(final String query, Failure failure) {
        shownQuery = query;
        clearHits();
        LinearLayout box = message("Couldn't search", failure.getMessage());
        TextView again = failed(box, failure, () -> search(query));
        if (again != null) again.setNextFocusUpId(field.getId());
        Ui.fill(content, box);
        if (again != null) {
            hideKeyboard(field);
            again.requestFocus();
        } else {
            focusField();
        }
    }

    private void focusField() {
        field.requestFocus();
        field.setSelection(field.length());
    }

    // ---- Searching ----------------------------------------------------------

    private void search(final String query) {
        if (query.length() == 0) return;
        cancel();
        final int ticket = ++generation;
        if (!query.equals(query())) {
            field.setText(query);
            field.setSelection(field.length());
        }
        searching = true;
        hideKeyboard(field);
        Ui.fill(content, waiting("Searching"));
        field.requestFocus();
        running = worker.submit(() -> {
            Results results = null;
            Failure failure = null;
            try {
                results = source.search(query, 0);
            } catch (InterruptedException e) {
                return;
            } catch (Exception e) {
                failure = failure(e);
            }
            final Results answer = results;
            final Failure problem = failure;
            runOnUiThread(() -> {
                if (ticket != generation || isFinishing() || isDestroyed()) return;
                running = null;
                searching = false;
                if (problem != null) showFailure(query, problem);
                else showResults(answer);
            });
        });
    }

    /** The next page, added under what is there; a footer row shows it coming, or why it didn't. */
    private void loadMore() {
        if (shownQuery == null || running != null) return;
        final String query = shownQuery;
        final int page = nextPage;
        final int ticket = ++generation;
        loadingMore = true;
        moreFailed = null;
        adapter.notifyDataSetChanged();
        running = worker.submit(() -> {
            Results results = null;
            Failure failure = null;
            try {
                results = source.search(query, page);
            } catch (InterruptedException e) {
                return;
            } catch (Exception e) {
                failure = failure(e);
            }
            final Results answer = results;
            final Failure problem = failure;
            runOnUiThread(() -> {
                if (ticket != generation || isFinishing() || isDestroyed()) return;
                running = null;
                loadingMore = false;
                if (problem != null) {
                    moreFailed = problem;
                } else {
                    // A site's pages can overlap when its results shift; show each recipe once.
                    for (Hit hit : answer.hits) if (!contains(hit.id)) hits.add(hit);
                    more = answer.more && !answer.hits.isEmpty();
                    nextPage = page + 1;
                }
                adapter.notifyDataSetChanged();
            });
        });
    }

    private boolean contains(String id) {
        for (Hit hit : hits) if (hit.id.equals(id)) return true;
        return false;
    }

    /** Stops whatever is under way; its answer, should it still come, is dropped. */
    private void cancel() {
        generation++;
        if (running != null) running.cancel(true);
        running = null;
        searching = false;
        if (loadingMore) {
            loadingMore = false;
            adapter.notifyDataSetChanged();
        }
    }

    private void open(Hit hit) {
        startActivity(RecipeActivity.intent(this, hit));
    }

    // ---- Keys and the menu --------------------------------------------------

    @Override
    void menu() {
        if (field == null) return;
        boolean clearable = query().length() > 0 || shownQuery != null;
        PopupMenu popup = new PopupMenu(this, field);
        if (clearable) popup.getMenu().add(0, 1, 0, "New search");
        if (!sample) popup.getMenu().add(0, 2, 1, "Setup");
        popup.getMenu().add(0, 3, 2, "Browse collections");
        popup.setOnMenuItemClickListener(item -> {
            if (item.getItemId() == 3) {
                browseCollections();
                return true;
            }
            if (item.getItemId() == 2) {
                startActivity(Setup.intent(this));
                return true;
            }
            cancel();
            field.setText("");
            showBlank();
            return true;
        });
        popup.show();
    }

    @Override
    public void onBackPressed() {
        // Back stops a search under way and puts back what was there; from a
        // search (its results, nothing found, or its failure) it goes home to
        // the ideas; from the home screen's tiles to the box; from the box, out.
        if (searching) {
            cancel();
            if (!hits.isEmpty()) {
                Ui.fill(content, list);
                list.requestFocus();
            } else {
                showBlank();
            }
            return;
        }
        if (shownQuery != null) {
            cancel();
            field.setText("");
            showBlank();
            return;
        }
        if (!field.hasFocus()) {
            focusField();
            return;
        }
        super.onBackPressed();
    }

    // ---- The ideas ----------------------------------------------------------

    private final class IdeaAdapter extends BaseAdapter {
        @Override
        public int getCount() {
            return IDEAS.length;
        }

        @Override
        public Object getItem(int position) {
            return IDEAS[position];
        }

        @Override
        public long getItemId(int position) {
            return position;
        }

        @Override
        public View getView(int position, View reuse, ViewGroup parent) {
            FrameLayout tile = reuse instanceof FrameLayout ? (FrameLayout) reuse : tile();
            ((ImageView) tile.getChildAt(0)).setImageResource(IDEA_PICTURES[position]);
            ((TextView) tile.getChildAt(1)).setText(IDEAS[position]);
            return tile;
        }

        /** A picture with rounded corners, and its word on a pill across the bottom edge; focused, a red ring and a red pill. */
        private FrameLayout tile() {
            FrameLayout tile = new FrameLayout(this_());
            tile.setLayoutParams(new android.widget.AbsListView.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(66)));
            tile.setPadding(dp(3), dp(3), dp(3), 0);
            GradientDrawable ring = new GradientDrawable();
            ring.setColor(0);
            ring.setCornerRadius(dp(6));
            ring.setStroke(dp(2), color(R.color.red));
            StateListDrawable frame = new StateListDrawable();
            frame.addState(new int[] {android.R.attr.state_selected}, ring);
            frame.addState(new int[] {android.R.attr.state_focused}, ring);
            frame.addState(new int[] {}, new android.graphics.drawable.ColorDrawable(0));
            tile.setForeground(frame);

            ImageView picture = new ImageView(this_());
            picture.setScaleType(ImageView.ScaleType.CENTER_CROP);
            picture.setClipToOutline(true);
            picture.setOutlineProvider(new ViewOutlineProvider() {
                @Override
                public void getOutline(View view, Outline outline) {
                    outline.setRoundRect(0, 0, view.getWidth(), view.getHeight(), dp(4));
                }
            });
            FrameLayout.LayoutParams pictureParams = new FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(52));
            tile.addView(picture, pictureParams);

            TextView word = type("", Look.FACTS, look.sansBold, R.color.ink);
            word.setDuplicateParentStateEnabled(true);
            word.setPadding(dp(11), dp(3), dp(11), dp(4));
            word.setSingleLine(true);
            GradientDrawable pill = new GradientDrawable();
            pill.setColor(color(R.color.paper));
            pill.setCornerRadius(dp(13));
            GradientDrawable redPill = new GradientDrawable();
            redPill.setColor(color(R.color.red));
            redPill.setCornerRadius(dp(13));
            StateListDrawable pills = new StateListDrawable();
            pills.addState(new int[] {android.R.attr.state_selected}, redPill);
            pills.addState(new int[] {android.R.attr.state_focused}, redPill);
            pills.addState(new int[] {}, pill);
            word.setBackground(pills);
            word.setElevation(dp(2));
            word.setTextColor(new android.content.res.ColorStateList(
                new int[][] {{android.R.attr.state_selected}, {android.R.attr.state_focused}, {}},
                new int[] {color(R.color.paper), color(R.color.paper), color(R.color.ink)}));
            FrameLayout.LayoutParams wordParams = new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT, Gravity.BOTTOM | Gravity.CENTER_HORIZONTAL);
            tile.addView(word, wordParams);
            return tile;
        }
    }

    private MainActivity this_() {
        return this;
    }

    // ---- The results --------------------------------------------------------

    /** A result: its picture, its title, and under it in grey its stars, time (and site). Then, while there is more, a footer. */
    private final class ResultAdapter extends BaseAdapter {
        private static final int HIT = 0, FOOTER = 1;

        private boolean footer() {
            return loadingMore || moreFailed != null;
        }

        @Override
        public int getCount() {
            return hits.size() + (footer() ? 1 : 0);
        }

        @Override
        public Object getItem(int position) {
            return position < hits.size() ? hits.get(position) : null;
        }

        @Override
        public long getItemId(int position) {
            return position;
        }

        @Override
        public int getViewTypeCount() {
            return 2;
        }

        @Override
        public int getItemViewType(int position) {
            return position < hits.size() ? HIT : FOOTER;
        }

        @Override
        public boolean areAllItemsEnabled() {
            return false;
        }

        @Override
        public boolean isEnabled(int position) {
            return position < hits.size() || moreFailed != null;
        }

        @Override
        public View getView(int position, View reuse, ViewGroup parent) {
            if (position >= hits.size()) return footerRow();
            LinearLayout row = reuse instanceof LinearLayout ? (LinearLayout) reuse : row();
            Hit hit = hits.get(position);
            Pictures.show((ImageView) row.getChildAt(0), hit.image, dp(60), dp(60), null);
            LinearLayout words = (LinearLayout) row.getChildAt(1);
            ((TextView) words.getChildAt(0)).setText(hit.title);
            ((TextView) words.getChildAt(1)).setText(meta(hit));
            return row;
        }

        private CharSequence meta(Hit hit) {
            SpannableStringBuilder out = new SpannableStringBuilder(stars(hit.rating, hit.ratings, false));
            for (String part : new String[] {hit.time, severalSources ? hit.source : ""}) {
                if (part.length() == 0) continue;
                if (out.length() > 0) out.append(" \u00b7 ");
                out.append(part);
            }
            return out;
        }

        private LinearLayout row() {
            LinearLayout row = new LinearLayout(MainActivity.this);
            row.setOrientation(LinearLayout.HORIZONTAL);
            row.setBackground(focusCard(color(R.color.paper)));
            row.setPadding(dp(10), dp(9), dp(10), dp(9));
            row.setGravity(Gravity.CENTER_VERTICAL);
            ImageView picture = new ImageView(MainActivity.this);
            picture.setScaleType(ImageView.ScaleType.CENTER_CROP);
            picture.setBackgroundColor(color(R.color.rule));
            picture.setClipToOutline(true);
            picture.setOutlineProvider(new ViewOutlineProvider() {
                @Override
                public void getOutline(View view, Outline outline) {
                    outline.setRoundRect(0, 0, view.getWidth(), view.getHeight(), dp(3));
                }
            });
            row.addView(picture, new LinearLayout.LayoutParams(dp(60), dp(60)));
            LinearLayout words = vertical();
            words.setPadding(dp(10), 0, 0, 0);
            TextView title = type("", Look.BODY, look.sansBold, R.color.ink);
            title.setMaxLines(2);
            title.setEllipsize(TextUtils.TruncateAt.END);
            title.setLineSpacing(0, 1.12f);
            words.addView(title, wide());
            TextView meta = type("", Look.META, look.sans, R.color.grey);
            meta.setPadding(0, dp(5), 0, 0);
            meta.setSingleLine(true);
            meta.setEllipsize(TextUtils.TruncateAt.END);
            words.addView(meta, wide());
            row.addView(words, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1));
            return row;
        }

        /** "Loading more" while the next page comes; "Couldn't load more" and why, with OK to try again, if it didn't. */
        private View footerRow() {
            LinearLayout row = vertical();
            row.setBackground(focusCard(color(R.color.paper)));
            row.setPadding(dp(10), dp(12), dp(10), dp(12));
            row.setGravity(Gravity.CENTER);
            if (moreFailed == null) {
                row.addView(type("Loading more", Look.META, look.sansMedium, R.color.grey));
                return row;
            }
            TextView title = type("Couldn't load more", Look.FACTS, look.sansBold, R.color.red);
            row.addView(title);
            TextView why = type(moreFailed.getMessage(), Look.META, look.sans, R.color.grey);
            why.setGravity(Gravity.CENTER);
            why.setPadding(0, dp(4), 0, 0);
            row.addView(why);
            return row;
        }
    }
}
