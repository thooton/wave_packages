package com.recipes.xp3;

import android.os.Bundle;
import android.text.SpannableString;
import android.text.SpannableStringBuilder;
import android.text.Spanned;
import android.text.style.ForegroundColorSpan;
import android.text.style.UnderlineSpan;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.BaseAdapter;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ListView;
import android.widget.PopupMenu;
import android.widget.TextView;

import com.xp3.common.ui.Ui;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Future;

/**
 * A recipe, to cook from: fetched from its source (or the memory of one
 * opened lately), then on one page that Up and Down move through: its
 * photo across the top, title, author, time, rating and yield; what it is;
 * the ingredients; the numbered steps; and where it comes from. Left and
 * Right change the servings, and the amounts with them; OK ticks off an
 * ingredient or a step. The screen stays on while it is open.
 */
public final class RecipeActivity extends Screen {

    static final String EXTRA_ID = "id";
    /** The result's title, shown while the recipe comes. */
    static final String EXTRA_TITLE = "title";
    /** The result's picture, so the photo can be on its way while the recipe comes. */
    static final String EXTRA_IMAGE = "image";

    private static final int HEAD = 0, ABOUT = 1, SECTION = 2, INGREDIENT = 3, STEP = 4, CREDIT = 5;
    /** The photo's height: the top half of the screen, under the status bar. */
    private static final int PHOTO_DP = 150;

    private final ExecutorService worker = Ui.worker("recipes-open");
    private Future<?> running;
    private int generation;

    private String id;
    private String title;
    private Recipe recipe;
    private int servings;
    private final Set<Integer> ticked = new HashSet<Integer>();
    private final Set<Integer> done = new HashSet<Integer>();
    /** Whether the photo came; until it does (or if it never does), the page starts at the title. */
    private boolean photoShown;

    private FrameLayout content;
    private ListView list;
    private final List<int[]> rows = new ArrayList<int[]>();
    private final PageAdapter adapter = new PageAdapter();

    @Override
    protected void onCreate(Bundle state) {
        super.onCreate(state);
        getWindow().addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);
        id = getIntent().getStringExtra(EXTRA_ID);
        title = getIntent().getStringExtra(EXTRA_TITLE);
        if (id == null) {
            finish();
            return;
        }
        content = new FrameLayout(this);
        content.setBackgroundColor(color(R.color.paper));
        setContentView(content);

        list = new ListView(this);
        list.setSelector(new android.graphics.drawable.ColorDrawable(0));
        list.setDivider(null);
        list.setDividerHeight(0);
        list.setBackgroundColor(color(R.color.paper));
        list.setCacheColorHint(0);
        list.setItemsCanFocus(false);
        list.setAdapter(adapter);
        list.setOnItemClickListener((parent, view, position, rowId) -> toggle(position));
        list.setOnKeyListener((view, key, event) -> {
            if (key != KeyEvent.KEYCODE_DPAD_LEFT && key != KeyEvent.KEYCODE_DPAD_RIGHT) return false;
            if (event.getAction() == KeyEvent.ACTION_DOWN) serve(key == KeyEvent.KEYCODE_DPAD_RIGHT ? 1 : -1);
            return true;
        });

        Recipe cached = Backend.get(this).cached(id);
        if (cached != null) show(cached);
        else load();
    }

    @Override
    protected void onDestroy() {
        generation++;
        if (running != null) running.cancel(true);
        worker.shutdownNow();
        super.onDestroy();
    }

    private void load() {
        final int ticket = ++generation;
        Ui.fill(content, waiting(title != null ? title : "Opening the recipe"));
        final Source source = Backend.get(this).source();
        running = worker.submit(() -> {
            Recipe found = null;
            Failure failure = null;
            try {
                found = source.recipe(id);
            } catch (InterruptedException e) {
                return;
            } catch (Exception e) {
                failure = failure(e);
            }
            final Recipe answer = found;
            final Failure problem = failure;
            runOnUiThread(() -> {
                if (ticket != generation || isFinishing() || isDestroyed()) return;
                running = null;
                if (problem != null) {
                    showFailure(problem);
                } else {
                    Backend.get(this).keep(answer);
                    show(answer);
                }
            });
        });
    }

    private void showFailure(Failure failure) {
        LinearLayout box = message("Couldn't open the recipe", failure.getMessage());
        TextView again = failed(box, failure, this::load);
        Ui.fill(content, box);
        if (again != null) again.requestFocus();
    }

    private void show(Recipe found) {
        recipe = found;
        servings = base(recipe);
        rebuild();
        Ui.fill(content, list);
        list.setSelection(0);
        list.requestFocus();
    }

    private static int base(Recipe recipe) {
        return recipe.serves > 0 ? recipe.serves : 1;
    }

    private void rebuild() {
        rows.clear();
        rows.add(new int[] {HEAD, 0});
        if (recipe.description.length() > 0) rows.add(new int[] {ABOUT, 0});
        if (!recipe.ingredients.isEmpty()) {
            rows.add(new int[] {SECTION, INGREDIENT});
            for (int i = 0; i < recipe.ingredients.size(); i++) rows.add(new int[] {INGREDIENT, i});
        }
        if (!recipe.steps.isEmpty()) {
            rows.add(new int[] {SECTION, STEP});
            for (int i = 0; i < recipe.steps.size(); i++) rows.add(new int[] {STEP, i});
        }
        rows.add(new int[] {CREDIT, 0});
        adapter.notifyDataSetChanged();
    }

    private void toggle(int position) {
        if (recipe == null || position < 0 || position >= rows.size()) return;
        int[] row = rows.get(position);
        Set<Integer> set = row[0] == INGREDIENT ? ticked : row[0] == STEP ? done : null;
        if (set == null) return;
        Integer index = Integer.valueOf(row[1]);
        if (!set.remove(index)) set.add(index);
        adapter.notifyDataSetChanged();
    }

    private void serve(int change) {
        int next = Math.max(1, Math.min(Recipe.MAX_SERVES, servings + change));
        if (next == servings) return;
        servings = next;
        adapter.notifyDataSetChanged();
    }

    @Override
    void menu() {
        if (recipe == null) return;
        boolean scaled = servings != base(recipe);
        boolean anyTicked = !ticked.isEmpty() || !done.isEmpty();
        if (!scaled && !anyTicked) return;
        View anchor = list.getSelectedView() != null ? list.getSelectedView() : list;
        PopupMenu popup = new PopupMenu(this, anchor);
        if (scaled) popup.getMenu().add(0, 1, 0, recipe.serves > 0 ? "Back to " + servingsText(recipe.serves) : "Amounts as written");
        if (anyTicked) popup.getMenu().add(0, 2, 1, "Clear ticks");
        popup.setOnMenuItemClickListener(item -> {
            if (item.getItemId() == 1) {
                servings = base(recipe);
            } else {
                ticked.clear();
                done.clear();
            }
            adapter.notifyDataSetChanged();
            return true;
        });
        popup.show();
    }

    private static String servingsText(int n) {
        return n == 1 ? "1 serving" : n + " servings";
    }

    // ---- The page -----------------------------------------------------------

    private final class PageAdapter extends BaseAdapter {
        @Override
        public int getCount() {
            return rows.size();
        }

        @Override
        public Object getItem(int position) {
            return rows.get(position);
        }

        @Override
        public long getItemId(int position) {
            return position;
        }

        @Override
        public int getViewTypeCount() {
            return 6;
        }

        @Override
        public int getItemViewType(int position) {
            return rows.get(position)[0];
        }

        @Override
        public boolean areAllItemsEnabled() {
            return false;
        }

        @Override
        public boolean isEnabled(int position) {
            return rows.get(position)[0] != SECTION;
        }

        @Override
        public View getView(int position, View reuse, ViewGroup parent) {
            int[] row = rows.get(position);
            switch (row[0]) {
                case HEAD: return head(reuse);
                case ABOUT: return about();
                case SECTION: return heading(row[1]);
                case INGREDIENT: return ingredient(row[1]);
                case STEP: return step(row[1]);
                default: return credit();
            }
        }
    }

    /**
     * The photo across the top, then on the focus card the title in the
     * serif, the author, and Time, Rating and Yield (or Amounts) as a small
     * table. The photo isn't part of the card: the red rule starts under it.
     */
    private View head(View reuse) {
        LinearLayout row;
        ImageView photo;
        if (reuse instanceof LinearLayout && reuse.getTag() == "head") {
            row = (LinearLayout) reuse;
            photo = (ImageView) row.getChildAt(0);
            row.removeViewAt(1);
        } else {
            row = vertical();
            row.setTag("head");
            row.setBackgroundColor(color(R.color.paper));
            photo = new ImageView(this);
            photo.setScaleType(ImageView.ScaleType.CENTER_CROP);
            photo.setBackgroundColor(color(R.color.rule));
            row.addView(photo, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(PHOTO_DP)));
            showPhoto(photo);
        }
        LinearLayout card = vertical();
        card.setDuplicateParentStateEnabled(true);
        card.setBackground(focusCard(color(R.color.paper)));
        card.setPadding(dp(10), dp(10), dp(10), dp(11));
        TextView name = type(recipe.title, Look.TITLE, look.serifLight, R.color.ink);
        name.setLineSpacing(0, 1.02f);
        name.setLetterSpacing(-0.01f);
        card.addView(name, wide());
        if (recipe.author.length() > 0) {
            TextView by = type("By " + recipe.author, Look.META, look.sansBold, R.color.ink);
            by.setPadding(0, dp(7), 0, 0);
            card.addView(by, wide());
        }
        LinearLayout facts = vertical();
        facts.setPadding(0, dp(7), 0, 0);
        if (recipe.time.length() > 0) facts.addView(fact("Time", longTime(recipe.time)));
        CharSequence rating = stars(recipe.rating, recipe.ratings, true);
        if (rating.length() > 0) facts.addView(fact("Rating", rating));
        if (recipe.serves > 0) {
            facts.addView(fact("Yield", arrows(servingsText(servings), servings != base(recipe))));
        } else {
            if (recipe.yield.length() > 0) facts.addView(fact("Yield", recipe.yield.replaceFirst("^Makes ", "")));
            String scale = servings == 1 ? "as written" : "\u00d7" + servings;
            facts.addView(fact("Scale", arrows(scale, servings != 1)));
        }
        card.addView(facts, wide());
        row.addView(card, wide());
        return row;
    }

    /** The photo, once: hidden for good if there is none or it doesn't come. */
    private void showPhoto(final ImageView photo) {
        String ref = recipe.image.length() > 0 ? recipe.image : nonNull(getIntent().getStringExtra(EXTRA_IMAGE));
        if (ref.length() == 0) {
            photo.setVisibility(View.GONE);
            return;
        }
        int width = getResources().getDisplayMetrics().widthPixels;
        Pictures.show(photo, ref, width, dp(PHOTO_DP), ok -> {
            photoShown = ok;
            if (!ok) photo.setVisibility(View.GONE);
        });
    }

    private static String nonNull(String text) {
        return text == null ? "" : text;
    }

    /** "40 min" as the page writes it: "40 minutes", "1 hour 10 minutes". */
    private static String longTime(String time) {
        return time.replaceAll("\\bhr\\b", "hour").replaceAll("(\\d+) hour", "$1 hour")
            .replaceAll("\\bmin\\b", "minutes").replaceAll("^1 minutes", "1 minute")
            .replaceAll("([02-9]|\\d\\d) hour\\b", "$1 hours").replaceAll(" 1 minutes$", " 1 minute");
    }

    /** "‹ 6 servings ›": the chevrons red; the value red too once it isn't as written. */
    private CharSequence arrows(String value, boolean changed) {
        SpannableStringBuilder out = new SpannableStringBuilder("\u2039 " + value + " \u203a");
        int red = color(R.color.red);
        out.setSpan(new ForegroundColorSpan(red), 0, 1, Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
        out.setSpan(new ForegroundColorSpan(red), out.length() - 1, out.length(), Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
        if (changed) {
            out.setSpan(new ForegroundColorSpan(red), 2, 2 + value.length(), Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
            out.setSpan(new android.text.style.TypefaceSpan("sans-serif-medium"), 2, 2 + value.length(), Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
        }
        return out;
    }

    /** One line of the facts table: the name in bold in a narrow column, the value after it. */
    private View fact(String name, CharSequence value) {
        LinearLayout line = new LinearLayout(this);
        line.setOrientation(LinearLayout.HORIZONTAL);
        line.setPadding(0, dp(2), 0, dp(2));
        line.setGravity(Gravity.CENTER_VERTICAL);
        TextView key = type(name, Look.META, look.sansBold, R.color.ink);
        line.addView(key, new LinearLayout.LayoutParams(dp(50), ViewGroup.LayoutParams.WRAP_CONTENT));
        TextView text = type(value, Look.FACTS, look.sans, R.color.ink);
        line.addView(text, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1));
        return line;
    }

    private View about() {
        LinearLayout row = card();
        row.setPadding(dp(10), dp(6), dp(10), dp(10));
        TextView text = type(recipe.description, Look.BODY, look.serif, R.color.ink);
        text.setLineSpacing(dp(2), 1.05f);
        row.addView(text, wide());
        return row;
    }

    /** "INGREDIENTS" or "PREPARATION" in the slab, underlined in ink, over a hairline. */
    private View heading(int kind) {
        LinearLayout row = vertical();
        row.setBackgroundColor(color(R.color.paper));
        row.setPadding(dp(10), dp(14), dp(10), 0);
        TextView label = label(kind == INGREDIENT ? "Ingredients" : "Preparation", Look.LABEL, R.color.ink);
        label.setPadding(0, 0, 0, dp(6));
        android.graphics.drawable.LayerDrawable underline = new android.graphics.drawable.LayerDrawable(new android.graphics.drawable.Drawable[] {
            new android.graphics.drawable.ColorDrawable(color(R.color.ink))});
        underline.setLayerGravity(0, Gravity.BOTTOM | Gravity.FILL_HORIZONTAL);
        underline.setLayerHeight(0, Math.max(2, Math.round(2.5f * getResources().getDisplayMetrics().density)));
        label.setBackground(underline);
        row.addView(label, wrap());
        View rule = new View(this);
        rule.setBackgroundColor(color(R.color.rule));
        row.addView(rule, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, Math.max(1, dp(1))));
        return row;
    }

    private LinearLayout card() {
        LinearLayout row = new LinearLayout(this);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setBackground(focusCard(color(R.color.paper)));
        return row;
    }

    /** A hairline under a row, inset to the text. */
    private LinearLayout ruled(View body) {
        LinearLayout column = vertical();
        column.setBackground(focusCard(color(R.color.paper)));
        column.addView(body, wide());
        View rule = new View(this);
        rule.setBackgroundColor(color(R.color.hairline));
        LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, Math.max(1, dp(1)));
        column.addView(rule, params);
        return column;
    }

    /** A tick box, then the line with its amount in bold (red once scaled); ticked, the box goes red and the line grey. */
    private View ingredient(int index) {
        boolean isTicked = ticked.contains(Integer.valueOf(index));
        LinearLayout row = new LinearLayout(this);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setPadding(dp(10), dp(8), dp(10), dp(8));
        row.setGravity(Gravity.TOP);
        Tick tick = new Tick(this);
        tick.set(isTicked);
        LinearLayout.LayoutParams tickParams = new LinearLayout.LayoutParams(dp(18), dp(18));
        tickParams.topMargin = dp(0);
        row.addView(tick, tickParams);

        Quantity.Scaled scaled = Quantity.scale(recipe.ingredients.get(index), Quantity.factor(recipe.serves, servings));
        SpannableString body = new SpannableString(scaled.text);
        int end = amountEnd(scaled);
        if (end > 0) {
            body.setSpan(new BoldSpan(look.sansBold), 0, end, Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
            if (scaled.changed() && !isTicked) {
                body.setSpan(new ForegroundColorSpan(color(R.color.red)), scaled.start, scaled.end, Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
            }
        }
        TextView text = type(body, Look.LINE, look.sans, isTicked ? R.color.faint : R.color.ink);
        text.setLineSpacing(dp(2), 1f);
        text.setPadding(dp(10), dp(1), 0, 0);
        row.addView(text, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1));
        return ruled(row);
    }

    /**
     * Where the amount ends: the number Quantity found and the unit word after
     * it ("1½ tbsp", "900 g"), or nothing if the line doesn't start with one.
     */
    private static int amountEnd(Quantity.Scaled scaled) {
        if (scaled.end <= 0 && !scaled.text.matches("^[\\d\u00bc-\u00be\u2150-\u215e].*")) return 0;
        java.util.regex.Matcher m = java.util.regex.Pattern
            .compile("^[\\d\u00bc-\u00be\u2150-\u215e][\\d\u00bc-\u00be\u2150-\u215e./,\\-\u2013 ]*"
                + "(?:\\s*(?:x|\u00d7)\\s*\\d+\\s*)?"
                + "(?:\\s*(?:g|kg|mg|ml|l|cl|dl|oz|lb|lbs|tsp|tbsp|cups?|teaspoons?|tablespoons?|pounds?|ounces?|pints?|quarts?|cloves?|tins?|cans?|pinch(?:es)?)\\b\\.?)?")
            .matcher(scaled.text);
        if (!m.find()) return 0;
        int end = m.end();
        while (end > 0 && scaled.text.charAt(end - 1) == ' ') end--;
        return end;
    }

    /** "STEP 2" in the slab, underlined, then the step; done, the label turns red with a tick and the step grey. */
    private View step(int index) {
        boolean isDone = done.contains(Integer.valueOf(index));
        LinearLayout row = vertical();
        row.setPadding(dp(10), dp(10), dp(10), dp(11));
        SpannableString name = new SpannableString(("Step " + (index + 1)).toUpperCase(java.util.Locale.US) + (isDone ? " \u2713" : ""));
        name.setSpan(new UnderlineSpan(), 0, name.length() - (isDone ? 2 : 0), Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
        TextView label = type(name, Look.STEP_LABEL, look.slab, isDone ? R.color.red : R.color.ink);
        label.setLetterSpacing(0.12f);
        row.addView(label, wrap());
        TextView text = type(recipe.steps.get(index), Look.LINE, isDone ? look.sans : look.sansMedium, isDone ? R.color.faint : R.color.ink);
        text.setLineSpacing(dp(3), 1f);
        text.setPadding(0, dp(7), 0, 0);
        row.addView(text, wide());
        return ruled(row);
    }

    /** Where it comes from, on cream: the site, and who wrote it. */
    private View credit() {
        LinearLayout row = card();
        row.setBackground(focusCard(color(R.color.cream)));
        row.setPadding(dp(10), dp(12), dp(10), dp(16));
        SpannableStringBuilder text = new SpannableStringBuilder("From ");
        int start = text.length();
        text.append(recipe.source);
        text.setSpan(new BoldSpan(look.sansBold), start, text.length(), Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
        text.setSpan(new ForegroundColorSpan(color(R.color.ink)), start, text.length(), Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
        if (recipe.author.length() > 0) {
            text.append("\nRecipe by ");
            start = text.length();
            text.append(recipe.author);
            text.setSpan(new BoldSpan(look.sansBold), start, text.length(), Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
            text.setSpan(new ForegroundColorSpan(color(R.color.ink)), start, text.length(), Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
        }
        TextView view = type(text, Look.META, look.sans, R.color.grey);
        view.setLineSpacing(dp(4), 1f);
        row.addView(view, wide());
        return row;
    }

    /** A span in one of the app's own typefaces (TypefaceSpan takes only a family name before API 28). */
    static final class BoldSpan extends android.text.style.MetricAffectingSpan {
        private final android.graphics.Typeface face;

        BoldSpan(android.graphics.Typeface face) {
            this.face = face;
        }

        @Override
        public void updateDrawState(android.text.TextPaint paint) {
            paint.setTypeface(face);
        }

        @Override
        public void updateMeasureState(android.text.TextPaint paint) {
            paint.setTypeface(face);
        }
    }
}
