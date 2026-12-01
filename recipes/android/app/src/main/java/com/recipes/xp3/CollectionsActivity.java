package com.recipes.xp3;

import android.content.Intent;
import android.os.Bundle;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ListView;
import android.widget.TextView;

import com.xp3.common.ui.Ui;

import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.ExecutorService;

/** Browse the server's editorial collections and open their recipes in source order. */
public final class CollectionsActivity extends Screen {
    private static final String ID = "collection", TITLE = "title";
    private static final int[] COVERS = {R.drawable.idea_chicken, R.drawable.idea_baking,
        R.drawable.idea_risotto, R.drawable.idea_vegetarian};

    private final ExecutorService worker = Ui.worker("recipes-collections");
    private final List<RecipeCollection> collections = new ArrayList<>();
    private final List<Hit> recipes = new ArrayList<>();
    private final Cards adapter = new Cards();
    private FrameLayout content;
    private ListView list;
    private String id;
    private CollectionSource source;
    private boolean loading, more;
    private int page;
    private Failure footerFailure;

    @Override
    protected void onCreate(Bundle state) {
        super.onCreate(state);
        id = getIntent().getStringExtra(ID);
        LinearLayout root = vertical();
        root.setBackgroundColor(color(R.color.cream));
        String heading = id == null ? "Collections" : getIntent().getStringExtra(TITLE);
        TextView title = type(heading, Look.STATE, look.serifLight, R.color.ink);
        title.setPadding(dp(10), dp(8), dp(10), dp(8));
        root.addView(title, wide());
        content = new FrameLayout(this);
        root.addView(content, Ui.weighted());
        setContentView(root);

        source = Backend.get(this).collectionSource();
        if (source == null) {
            Ui.fill(content, message("No collections available", null));
            return;
        }
        list = new ListView(this);
        list.setSelector(new android.graphics.drawable.ColorDrawable(0));
        list.setDivider(new android.graphics.drawable.ColorDrawable(color(R.color.rule)));
        list.setDividerHeight(dp(1));
        list.setAdapter(adapter);
        KeyList.install(list, dp(KeyList.STEP_DP), null);
        list.setOnItemClickListener((parent, view, position, rowId) -> {
            if (id != null) {
                startActivity(RecipeActivity.intent(this, recipes.get(position)));
            } else if (position < collections.size()) {
                RecipeCollection selected = collections.get(position);
                startActivity(new Intent(this, CollectionsActivity.class).putExtra(ID, selected.id).putExtra(TITLE, selected.title));
            } else {
                load();
            }
        });
        load();
    }

    @Override
    protected void onDestroy() {
        worker.shutdownNow();
        super.onDestroy();
    }

    @Override
    void menu() { }

    private void load() {
        if (loading) return;
        loading = true;
        footerFailure = null;
        boolean first = list.getParent() == null;
        if (first) Ui.fill(content, waiting(id == null ? "Loading collections" : "Opening collection"));
        else adapter.notifyDataSetChanged();
        int requested = page;
        worker.execute(() -> {
            try {
                if (id == null) {
                    CollectionSource.Page answer = source.collections(requested);
                    runOnUiThread(() -> {
                        if (isFinishing() || isDestroyed()) return;
                        loading = false;
                        for (RecipeCollection collection : answer.collections) {
                            if (!contains(collection.id)) collections.add(collection);
                        }
                        page = requested + 1;
                        more = answer.more;
                        show(first);
                    });
                } else {
                    List<Hit> answer = source.members(id);
                    runOnUiThread(() -> {
                        if (isFinishing() || isDestroyed()) return;
                        loading = false;
                        recipes.addAll(answer);
                        show(true);
                    });
                }
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
            } catch (Exception e) {
                runOnUiThread(() -> {
                    if (isFinishing() || isDestroyed()) return;
                    loading = false;
                    Failure problem = failure(e);
                    if (first) {
                        LinearLayout box = message(id == null ? "Couldn't load collections" : "Couldn't open collection", problem.getMessage());
                        TextView again = failed(box, problem, this::load);
                        Ui.fill(content, box);
                        if (again != null) again.requestFocus();
                    } else {
                        footerFailure = problem;
                        adapter.notifyDataSetChanged();
                    }
                });
            }
        });
    }

    private boolean contains(String id) {
        for (RecipeCollection collection : collections) if (collection.id.equals(id)) return true;
        return false;
    }

    private void show(boolean first) {
        if (adapter.getCount() == 0) {
            Ui.fill(content, message(id == null ? "No collections found" : "No recipes in this collection", null));
            return;
        }
        if (first) Ui.fill(content, list);
        adapter.notifyDataSetChanged();
        if (first) {
            list.setFocusable(true);
            list.setSelection(0);
            list.requestFocus();
        }
    }

    private final class Cards extends BaseAdapter {
        @Override public int getCount() { return id == null ? collections.size() + (more ? 1 : 0) : recipes.size(); }
        @Override public Object getItem(int pos) { return id != null ? recipes.get(pos) : pos < collections.size() ? collections.get(pos) : null; }
        @Override public long getItemId(int pos) { return pos; }
        @Override public int getViewTypeCount() { return 2; }
        @Override public int getItemViewType(int pos) { return id == null && pos == collections.size() ? 1 : 0; }
        @Override public boolean areAllItemsEnabled() { return false; }
        @Override public boolean isEnabled(int pos) { return getItemViewType(pos) == 0 || !loading; }

        @Override
        public View getView(int pos, View reuse, ViewGroup parent) {
            if (getItemViewType(pos) == 1) {
                String text = loading ? "Loading more" : footerFailure == null ? "More collections" : "Couldn't load more · Try again";
                TextView footer = type(text, Look.META, look.sansBold, R.color.ink);
                footer.setGravity(Gravity.CENTER);
                footer.setPadding(dp(6), dp(13), dp(6), dp(13));
                footer.setBackground(focusCard(color(R.color.paper)));
                return footer;
            }
            // The lead collection gets a wide photo, as in the editorial browse screen.
            boolean lead = id == null && pos == 0;
            Card card = reuse instanceof Card ? (Card) reuse : new Card();
            card.bind(pos, lead);
            return card;
        }
    }

    private final class Card extends LinearLayout {
        final ImageView image;
        final TextView name, detail;
        final LinearLayout words;

        Card() {
            super(CollectionsActivity.this);
            setPadding(dp(8), dp(6), dp(8), dp(6));
            setBackground(focusCard(color(R.color.paper)));
            setGravity(Gravity.CENTER_VERTICAL);
            image = new ImageView(CollectionsActivity.this);
            image.setScaleType(ImageView.ScaleType.CENTER_CROP);
            image.setBackgroundColor(color(R.color.rule));
            addView(image);
            words = vertical();
            name = type("", Look.BODY, look.sansBold, R.color.ink);
            name.setMaxLines(3);
            name.setEllipsize(android.text.TextUtils.TruncateAt.END);
            words.addView(name, wide());
            detail = type("", Look.META, look.sans, R.color.grey);
            detail.setPadding(0, dp(4), 0, 0);
            words.addView(detail, wide());
            addView(words);
        }

        void bind(int pos, boolean lead) {
            setOrientation(lead ? VERTICAL : HORIZONTAL);
            int height = dp(lead ? 105 : 58);
            int width = lead ? getResources().getDisplayMetrics().widthPixels - dp(16) : height;
            image.setLayoutParams(new LinearLayout.LayoutParams(lead ? -1 : width, height));
            words.setLayoutParams(lead ? wide() : new LinearLayout.LayoutParams(0, -2, 1));
            words.setPadding(lead ? 0 : dp(9), lead ? dp(7) : 0, 0, 0);
            if (id == null) {
                RecipeCollection group = collections.get(pos);
                name.setText(group.title);
                detail.setVisibility(group.count > 0 ? View.VISIBLE : View.GONE);
                detail.setText(group.count == 1 ? "1 recipe" : group.count + " recipes");
                int fallback = COVERS[pos % COVERS.length];
                Pictures.show(image, group.image, width, height, ok -> { if (!ok) image.setImageResource(fallback); });
                // Keep a photo visible while a remote cover is loading.
                if (image.getDrawable() == null) image.setImageResource(fallback);
            } else {
                Hit hit = recipes.get(pos);
                name.setText(hit.title);
                detail.setVisibility(View.GONE);
                Pictures.show(image, hit.image, width, height, null);
            }
        }
    }
}
