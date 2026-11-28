# Recipes

## Purpose

A recipe finder for the Sonim XP3 (240x320, d-pad, soft keys, T9 keypad),
driven with keys, never touch. Search a recipe source, open a recipe, and
cook from it with the phone propped on the counter: the amounts scaled to
the people at the table, and your place kept by ticking things off.

It only reads. Nothing is saved or edited: there is no cookbook, no
favourites, no notes. A recipe opened lately is kept in memory while the
app runs, so going back to it is instant; nothing is written to storage.

The recipes come from a **source** (`Source` in `:core`). Version 1.1.0
ships one made-up source, **Sample**, of fifteen invented recipes, so the
app can be built and tried without the network. A real site is plugged in
later in `Sources.standard()` (see AGENTS.md).

Recipes 1.0.0 was a recipe box that kept recipes in `files/recipes.json`.
1.1.0 no longer reads that file, and leaves it where it is.

## Not wanted

- No header naming the app, no counters for their own sake (DESIGN.md
  rule 8).
- No text telling the user how to use the app (rule 7).
- No touch-first controls, AndroidX, Material or third-party libraries.
- No saving, editing, accounts, sync, meal planning, shopping lists or
  timers without the user asking.
- No INTERNET permission until a real source is plugged in.

## Look

Its own look, not the family's hue: ink on white and cream, with one red.
The red means one of three things: where the d-pad is, what is ticked
off, and an amount the servings changed.

- Type: Newsreader Light (serif) for recipe titles, the page's
  description and the empty and failed states; Libre Franklin for
  everything read at a glance; Zilla Slab Bold in spaced capitals for
  section labels ("IDEAS", "INGREDIENTS", "STEP 2"). All under the SIL
  Open Font License (`OFL.txt`).
- Sizes are a step above the family's, for reading at arm's length:
  recipe title 25sp, result titles, ingredients and steps 14.5 to 15sp,
  grey lines 12.5sp.
- Focus: a warm tint (`#F3EEE4`) with a 3dp red rule down the left edge.
  On an idea tile, a red ring and the tile's word on a red pill.
- Status bar near-black (`#1B1A18`).

## The search (first screen)

On cream, a white search box with a magnifier (hint "Search recipes"),
ringed in ink while it has the keys.

- **Before any search**: "IDEAS" in the slab, over two columns of photo
  tiles, each with its word on a white pill across its bottom edge:
  Chicken, Pasta, Baking, Soup, Eggs, Vegetarian. OK on one searches for
  its word.
- **OK** (on its press) or the keyboard's Search runs the search; **Down**
  from the box goes into what is under it.
- **Searching**: a small red spinner over "Searching". Back stops it and
  puts back what was there.
- **Results**: rows on white with hairline rules. Each has the recipe's
  photo (60dp square, rounded; an empty square if there is none or it
  doesn't come), the title in bold (at most two lines), and under it in
  grey five stars (as many in ink as the rating earns, to the nearest
  whole, the rest faint), the number of ratings, and the time, joined by
  " · ". Unknown parts are left out. With more than one source, the
  site's name follows.
- **More results**: moving onto the last row fetches the next page; a
  "Loading more" row shows it coming. If it fails, "Couldn't load more"
  in red with why under it; OK on that row tries again.
- **Nothing found**: "No recipes found" in the serif; the box keeps the
  focus.
- **Failed**: "Couldn't search" in the serif, the reason in grey, and a
  red **Try again** pill (ringed in ink when focused) unless trying again
  can't help.
- **Menu**: New search (clears the box and goes back to the ideas), once
  there is something to clear.
- **Back**: from the results to the box; from the box, out.

The failure reasons, from `Failure`: "No network, or the site couldn't
be reached." / "The site turned the request away." / "The site isn't
working right now." / "The site's page couldn't be read." / "The recipe
isn't there any more." (no Try again for the last).

## The recipe (second screen)

While it comes: the spinner over the result's title. If it fails:
"Couldn't open the recipe", the reason, and Try again.

One page that Up and Down move through, row by row, the screen kept on:

1. **The photo** across the top, 150dp high, cropped to fill. If there
   is none, or it doesn't come, the page starts at the title.
2. **The head** (one focus stop, the red rule starting under the photo):
   the title in the serif at 25sp; "By" and the author in bold; then a
   small table, names in bold: **Time** ("40 minutes", "2 hours"),
   **Rating** (stars and "(1,284)"), **Yield** ("‹ 6 servings ›", the
   chevrons red). A recipe that doesn't say how many it serves shows
   what it makes as Yield and a **Scale** line instead ("‹ as written ›",
   then "×2" and so on).
3. **The description**, in the serif, if there is one.
4. **INGREDIENTS**, underlined in ink over a hairline, then one row per
   ingredient: a tick ring, then the line with its leading amount and
   unit in bold. Scaled amounts turn red.
5. **PREPARATION**, then one row per step: "STEP 2" in the slab,
   underlined, and the step in Libre Franklin Medium.
6. **The credit**, on cream: "From" and the source in bold, and "Recipe
   by" and the author.

- **Left / Right** anywhere on the page: fewer or more servings (1 to 99);
  the amounts follow (Quantity scaling). Changed servings turn red.
- **OK** on an ingredient: ticks it (a red disc with a white check, the
  line greyed) or back. On a step: marks it done ("STEP 2 ✓" in red, the
  step greyed) or back.
- **Menu**: "Back to 6 servings" (or "Amounts as written") once scaled,
  and "Clear ticks" once anything is ticked. Nothing when neither applies.
- **Back**: to the results, where they were.

Ticks and servings last while the page is open.

## Sources

- `Source`: a key (lower-case letters and digits, the prefix of every id
  and picture it names, e.g. "sample:curry"), a name, `search(query,
  page)` giving `Results` (hits, and whether there are more), `recipe(id)`
  and `image(ref)` (a picture's bytes). Calls block and run off the main
  thread.
- `Combined` merges several sources: page n interleaves page n of each,
  without repeats; a failing source is skipped while the others answer;
  only when all fail is the first failure shown. Recipes and pictures go
  to the source whose key starts their name.
- `Web` fetches a page or a picture (https only; a mobile browser's
  User-Agent; up to four redirects; 30 seconds; pages cut at 4 MB,
  pictures refused past 1.5 MB or if not JPEG, PNG, GIF or WebP) and
  turns statuses into `Failure`s: 401, 403, 429 turned away; 404, 410
  gone; anything else not 200 unavailable.
- `JsonLd` reads a recipe from a page's schema.org JSON-LD: title,
  author, description, picture (the first https one), yield, time, rating,
  ingredients (decimal amounts such as "0.33333334 cup" tidied to "⅓
  cup") and steps (including sectioned ones).

## Sample

Fifteen invented recipes with public-domain (CC0) photos (`PHOTOS.md`);
Garlic Butter Green Beans have no photo and Overnight Oats name one that
doesn't exist, as some recipes on a site will. A search matches when
every word is in the title, description or an ingredient; results are
ordered by number of ratings, eight a page, after a 0.7 second delay
(pictures 0.35 seconds). Words that try the screens: "offline",
"blocked", "down", "garbled" (each failure), "nothing" (no results),
"all" (every recipe), "many" (30 results over four pages), "flaky" (the
second page fails), "souffle" (a result whose recipe has gone).
