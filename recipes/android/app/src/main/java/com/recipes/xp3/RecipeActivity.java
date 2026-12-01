package com.recipes.xp3;

import android.content.Context;
import android.content.Intent;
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
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.PopupMenu;
import android.widget.TextView;

import com.xp3.common.ui.Ui;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Future;

/** A shared recipe intro above two independently scrolling cooking panels. */
public final class RecipeActivity extends Screen {

    static final String EXTRA_ID = "id";
    /** The result's title, shown while the recipe comes. */
    static final String EXTRA_TITLE = "title";
    /** The result's picture, so the photo can be on its way while the recipe comes. */
    static final String EXTRA_IMAGE = "image";

    static Intent intent(Context context, Hit hit) {
        return new Intent(context, RecipeActivity.class).putExtra(EXTRA_ID, hit.id)
            .putExtra(EXTRA_TITLE, hit.title).putExtra(EXTRA_IMAGE, hit.image);
    }

    private static final int INGREDIENTS = 0, PREPARATION = 1;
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
    private FrameLayout content;
    private Pane intro;
    private LinearLayout cooking;
    private final Pane[] panes = new Pane[2];
    private final TextView[] tabs = new TextView[2];
    private int active;
    private TextView yieldValue;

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
        cooking = vertical();
        // The shared intro scrolls away; the tabs and their panel then fill one viewport.
        cooking.setLayoutParams(wide());
        intro = new Pane(new ScrollView(this) {
            @Override
            protected void onMeasure(int width, int height) {
                cooking.getLayoutParams().height = MeasureSpec.getSize(height);
                super.onMeasure(width, height);
            }
        });
        intro.scroll.setVerticalScrollBarEnabled(false);
        overview(intro);
        if (!recipe.description.isEmpty()) intro.page.addView(about(), wide());
        intro.page.addView(cooking);
        LinearLayout tabBar = new LinearLayout(this);
        tabBar.setBackgroundColor(color(R.color.cream));
        FrameLayout panels = new FrameLayout(this);
        String[] labels = {"Ingredients", "Preparation"};
        for (int i = 0; i < panes.length; i++) {
            final int which = i;
            TextView tab = label(labels[i], Look.LABEL, R.color.ink);
            tab.setLetterSpacing(0.05f);
            tab.setGravity(Gravity.CENTER);
            tab.setOnClickListener(v -> select(which));
            tab.setFocusable(false);
            tabs[i] = tab;
            tabBar.addView(tab, new LinearLayout.LayoutParams(0, dp(36), 1));
            Pane pane = new Pane(new ScrollView(this));
            panes[i] = pane;
            panels.addView(pane.scroll, new FrameLayout.LayoutParams(-1, -1));
        }
        cooking.addView(tabBar, wide());
        cooking.addView(panels, Ui.weighted());

        Pane ingredients = panes[INGREDIENTS];
        for (int i = 0; i < recipe.ingredients.size(); i++) ingredients.add(ingredient(i));
        if (recipe.ingredients.isEmpty()) ingredients.page.addView(empty("No ingredients listed"), wide());
        Pane preparation = panes[PREPARATION];
        for (int i = 0; i < recipe.steps.size(); i++) preparation.add(step(i));
        if (recipe.steps.isEmpty()) preparation.page.addView(empty("No preparation listed"), wide());
        preparation.page.addView(credit(), wide());

        Ui.fill(content, intro.scroll);
        select(INGREDIENTS);
        intro.scroll.setFocusable(true);
        intro.scroll.requestFocus();
    }

    private View empty(String words) {
        TextView text = type(words, Look.BODY, look.serif, R.color.grey);
        text.setPadding(dp(10), dp(14), dp(10), dp(14));
        return text;
    }

    private void select(int which) {
        active = which;
        for (int i = 0; i < panes.length; i++) {
            boolean current = i == active;
            panes[i].scroll.setVisibility(current ? View.VISIBLE : View.INVISIBLE);
            tabs[i].setSelected(current);
            tabs[i].setTextColor(color(current ? R.color.ink : R.color.grey));
            android.graphics.drawable.LayerDrawable underline = new android.graphics.drawable.LayerDrawable(
                new android.graphics.drawable.Drawable[] {new android.graphics.drawable.ColorDrawable(
                    color(current ? R.color.ink : R.color.rule))});
            underline.setLayerGravity(0, Gravity.BOTTOM | Gravity.FILL_HORIZONTAL);
            underline.setLayerHeight(0, dp(current ? 2 : 1));
            tabs[i].setBackground(underline);
        }
        // Both panels stay laid out, so changing tabs doesn't change either scroll offset.
    }

    private boolean tabsVisible() {
        return cooking.getTop() - intro.scroll.getScrollY() + tabs[0].getHeight() <= intro.scroll.getHeight();
    }

    private void move(int direction) {
        Pane pane = panes[active];
        if (intro.scroll.canScrollVertically(1) || (direction < 0 && pane.selected <= 0
                && !pane.scroll.canScrollVertically(-1) && intro.scroll.canScrollVertically(-1))) {
            intro.move(direction);
        } else if (active == INGREDIENTS) {
            pane.moveRow(direction);
        } else {
            pane.move(direction);
        }
    }

    private void leftRight(int direction, int repeat) {
        if (!tabsVisible() || intro.hasVisibleSelection()) {
            serve(direction);
        } else if (repeat == 0) {
            select(direction < 0 ? INGREDIENTS : PREPARATION);
        }
    }

    @Override
    public boolean dispatchKeyEvent(KeyEvent event) {
        if (panes[INGREDIENTS] == null) return super.dispatchKeyEvent(event);
        int key = event.getKeyCode();
        boolean down = event.getAction() == KeyEvent.ACTION_DOWN;
        switch (key) {
            case KeyEvent.KEYCODE_DPAD_LEFT:
            case KeyEvent.KEYCODE_DPAD_RIGHT:
                if (down) leftRight(key == KeyEvent.KEYCODE_DPAD_LEFT ? -1 : 1, event.getRepeatCount());
                return true;
            case KeyEvent.KEYCODE_DPAD_UP:
            case KeyEvent.KEYCODE_DPAD_DOWN:
                if (down) move(key == KeyEvent.KEYCODE_DPAD_UP ? -1 : 1);
                return true;
            case KeyEvent.KEYCODE_STAR:
            case KeyEvent.KEYCODE_POUND:
                if (down) serve(key == KeyEvent.KEYCODE_STAR ? -1 : 1);
                return true;
            default:
                if (!Ui.isOk(key)) return super.dispatchKeyEvent(event);
                if (!down && !event.isCanceled()) {
                    if (intro.scroll.canScrollVertically(1)) intro.activate();
                    else panes[active].activate();
                }
                return true;
        }
    }

    /** A viewport and its own selected row. Vertical keys never let Android jump to a child. */
    private final class Pane {
        final ScrollView scroll;
        final LinearLayout page = vertical();
        final List<View> rows = new ArrayList<>();
        int selected = -1;

        Pane(ScrollView scroll) {
            this.scroll = scroll;
            scroll.setFocusable(false);
            scroll.setDefaultFocusHighlightEnabled(false);
            scroll.setDescendantFocusability(ViewGroup.FOCUS_BLOCK_DESCENDANTS);
            scroll.addView(page, wide());
        }

        void add(View row) {
            rows.add(row);
            page.addView(row, wide());
        }

        void replace(int position, View row) {
            View old = rows.set(position, row);
            int child = page.indexOfChild(old);
            page.removeViewAt(child);
            row.setSelected(position == selected);
            page.addView(row, child, wide());
        }

        void choose(int position) {
            if (selected == position) return;
            if (selected >= 0) rows.get(selected).setSelected(false);
            selected = position;
            if (position >= 0) rows.get(position).setSelected(true);
        }

        int top(View row) { return row.getTop() - scroll.getScrollY(); }
        int bottom(View row) { return row.getBottom() - scroll.getScrollY(); }

        void move(int direction) {
            if (selected < 0 && direction < 0) {
                scroll.scrollBy(0, -dp(KeyList.STEP_DP));
                return;
            }
            int next = selected + direction;
            View target = next >= 0 && next < rows.size() ? rows.get(next) : null;
            int height = scroll.getHeight();
            // Like the New Yorker: choose the next fully visible row, otherwise move a small fixed step.
            if (target != null && top(target) >= 0 && bottom(target) <= height) {
                choose(next);
                return;
            }
            int before = scroll.getScrollY();
            scroll.scrollBy(0, direction * dp(KeyList.STEP_DP));
            if (target != null && top(target) < height && bottom(target) > 0 &&
                (before == scroll.getScrollY() || (direction > 0 ? top(target) < height * 0.6f : bottom(target) > height * 0.4f))) {
                choose(next);
            } else if (target == null && selected == 0 && direction < 0 && top(rows.get(0)) >= height) {
                choose(-1);
            }
        }

        /** Ingredients advance exactly one row; only scroll enough to make it readable. */
        void moveRow(int direction) {
            int height = scroll.getHeight();
            if (selected >= 0) {
                // Exception for an ingredient taller than the viewport: read the rest before leaving it.
                View current = rows.get(selected);
                if (current.getHeight() > height) {
                    int remaining = direction > 0 ? bottom(current) - height : -top(current);
                    if (remaining > 0) {
                        scroll.scrollBy(0, direction * Math.min(remaining, dp(KeyList.STEP_DP)));
                        return;
                    }
                }
            }
            int next = selected + direction;
            if (next < 0) {
                scroll.scrollTo(0, 0);
                return;
            }
            if (next >= rows.size()) return;
            View target = rows.get(next);
            int start = top(target), end = bottom(target);
            if (target.getHeight() > height) scroll.scrollBy(0, direction > 0 ? start : end - height);
            else if (start < 0) scroll.scrollBy(0, start);
            else if (end > height) scroll.scrollBy(0, end - height);
            choose(next);
        }

        boolean hasVisibleSelection() {
            return selected >= 0 && top(rows.get(selected)) < scroll.getHeight() && bottom(rows.get(selected)) > 0;
        }

        void activate() {
            if (hasVisibleSelection()) rows.get(selected).performClick();
        }
    }

    private static int base(Recipe recipe) {
        return recipe.serves > 0 ? recipe.serves : 1;
    }

    private void toggle(int which, int index) {
        Set<Integer> set = which == INGREDIENTS ? ticked : done;
        if (!set.remove(index)) set.add(index);
        panes[which].replace(index, which == INGREDIENTS ? ingredient(index) : step(index));
    }

    private void updateIngredients() {
        for (int i = 0; i < recipe.ingredients.size(); i++) panes[INGREDIENTS].replace(i, ingredient(i));
    }

    private void serve(int change) {
        int next = Math.max(1, Math.min(Recipe.MAX_SERVES, servings + change));
        if (next == servings) return;
        servings = next;
        yieldValue.setText(yieldText());
        updateIngredients();
    }

    @Override
    void menu() {
        if (recipe == null) return;
        PopupMenu popup = new PopupMenu(this, tabsVisible() ? tabs[active] : intro.scroll);
        popup.getMenu().add(0, 1, 0, recipe.serves > 0 ? "Fewer servings" : "Scale down").setEnabled(servings > 1);
        popup.getMenu().add(0, 2, 1, recipe.serves > 0 ? "More servings" : "Scale up").setEnabled(servings < Recipe.MAX_SERVES);
        if (servings != base(recipe)) popup.getMenu().add(0, 3, 2,
            recipe.serves > 0 ? "Back to " + servingsText(recipe.serves) : "Amounts as written");
        if (!ticked.isEmpty() || !done.isEmpty()) popup.getMenu().add(0, 4, 3, "Clear ticks");
        popup.setOnMenuItemClickListener(item -> {
            switch (item.getItemId()) {
                case 1: serve(-1); break;
                case 2: serve(1); break;
                case 3: serve(base(recipe) - servings); break;
                case 4:
                    ticked.clear();
                    done.clear();
                    updateIngredients();
                    for (int i = 0; i < recipe.steps.size(); i++) panes[PREPARATION].replace(i, step(i));
                    break;
            }
            return true;
        });
        popup.show();
    }

    private static String servingsText(int n) {
        return n == 1 ? "1 serving" : n + " servings";
    }

    private CharSequence yieldText() {
        boolean scaled = servings != base(recipe);
        String value = recipe.serves > 0 ? servingsText(servings) : scaled ? "\u00d7" + servings : "as written";
        SpannableString out = new SpannableString("\u2039 " + value + " \u203a");
        out.setSpan(new ForegroundColorSpan(color(R.color.grey)), 0, 1, Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
        out.setSpan(new ForegroundColorSpan(color(R.color.grey)), out.length() - 1, out.length(), Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
        if (scaled) {
            out.setSpan(new ForegroundColorSpan(color(R.color.red)), 2, 2 + value.length(), Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
            out.setSpan(new FontSpan(look.sansMedium), 2, 2 + value.length(), Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
        }
        return out;
    }

    private void overview(Pane pane) {
        ImageView photo = new ImageView(this);
        photo.setScaleType(ImageView.ScaleType.CENTER_CROP);
        photo.setBackgroundColor(color(R.color.rule));
        pane.page.addView(photo, new LinearLayout.LayoutParams(-1, dp(PHOTO_DP)));
        showPhoto(photo);

        LinearLayout card = vertical();
        card.setPadding(dp(10), dp(10), dp(10), dp(4));
        TextView name = type(recipe.title, Look.TITLE, look.serifLight, R.color.ink);
        name.setLineSpacing(0, 1.02f);
        name.setLetterSpacing(-0.01f);
        card.addView(name, wide());
        if (recipe.author.length() > 0) {
            TextView by = type("By " + recipe.author, Look.META, look.sansBold, R.color.ink);
            by.setPadding(0, dp(7), 0, dp(7));
            card.addView(by, wide());
        }
        if (recipe.time.length() > 0) card.addView(fact("Time", longTime(recipe.time)));
        CharSequence rating = stars(recipe.rating, recipe.ratings, true);
        if (rating.length() > 0) card.addView(fact("Rating", rating));
        if (recipe.serves == 0 && recipe.yield.length() > 0) card.addView(fact("Yield", recipe.yield.replaceFirst("^Makes ", "")));
        pane.page.addView(card, wide());

        LinearLayout yield = fact(recipe.serves > 0 ? "Yield" : "Scale", yieldText());
        yieldValue = (TextView) yield.getChildAt(1);
        yield.setPadding(dp(10), dp(6), dp(10), dp(6));
        yield.setBackground(focusCard(color(R.color.paper)));
        yield.setOnClickListener(v -> menu());
        pane.add(yield);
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

    /** One line of the facts table: the name in bold in a narrow column, the value after it. */
    private LinearLayout fact(String name, CharSequence value) {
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
        row.setPadding(dp(10), dp(9), dp(10), dp(9));
        row.setGravity(Gravity.TOP);
        Tick tick = new Tick(this);
        tick.set(isTicked);
        LinearLayout.LayoutParams tickParams = new LinearLayout.LayoutParams(dp(18), dp(18));
        row.addView(tick, tickParams);

        Quantity.Scaled scaled = Quantity.scale(recipe.ingredients.get(index), Quantity.factor(recipe.serves, servings));
        SpannableString body = new SpannableString(scaled.text);
        int end = amountEnd(scaled);
        if (end > 0) {
            body.setSpan(new FontSpan(look.sansBold), 0, end, Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
            if (scaled.changed() && !isTicked) {
                body.setSpan(new ForegroundColorSpan(color(R.color.red)), scaled.start, scaled.end, Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
            }
        }
        TextView text = type(body, Look.LINE, look.sans, isTicked ? R.color.faint : R.color.ink);
        text.setLineSpacing(dp(2), 1f);
        text.setPadding(dp(10), dp(1), 0, 0);
        row.addView(text, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1));
        View item = ruled(row);
        item.setOnClickListener(v -> toggle(INGREDIENTS, index));
        return item;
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
        View item = ruled(row);
        item.setOnClickListener(v -> toggle(PREPARATION, index));
        return item;
    }

    /** Where it comes from, on cream: the site, and who wrote it. */
    private View credit() {
        LinearLayout row = card();
        row.setBackground(focusCard(color(R.color.cream)));
        row.setPadding(dp(10), dp(12), dp(10), dp(16));
        SpannableStringBuilder text = new SpannableStringBuilder("From ");
        int start = text.length();
        text.append(recipe.source);
        text.setSpan(new FontSpan(look.sansBold), start, text.length(), Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
        text.setSpan(new ForegroundColorSpan(color(R.color.ink)), start, text.length(), Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
        if (recipe.author.length() > 0) {
            text.append("\nRecipe by ");
            start = text.length();
            text.append(recipe.author);
            text.setSpan(new FontSpan(look.sansBold), start, text.length(), Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
            text.setSpan(new ForegroundColorSpan(color(R.color.ink)), start, text.length(), Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
        }
        TextView view = type(text, Look.META, look.sans, R.color.grey);
        view.setLineSpacing(dp(4), 1f);
        row.addView(view, wide());
        return row;
    }

    /** A span in one of the app's own typefaces (TypefaceSpan takes only a family name before API 28). */
    static final class FontSpan extends android.text.style.MetricAffectingSpan {
        private final android.graphics.Typeface face;

        FontSpan(android.graphics.Typeface face) {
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
