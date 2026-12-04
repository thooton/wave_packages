# Recipes

## Purpose

A recipe finder for the Sonim XP3 (240x320, d-pad, soft keys, T9 keypad),
driven with keys, never touch. Search a recipe source, open a recipe, and
cook from it with the phone propped on the counter: the amounts scaled to
the people at the table, and your place kept by ticking things off.

It only reads. Nothing is saved or edited: there is no cookbook, no
favourites, no notes. A recipe opened lately is kept in memory while the
app runs, so going back to it is instant; nothing is written to storage.

The recipes come from a **source** (`Source` in `:core`). From 1.2.0 it
is **NYT Cooking through the recipe server** (`Server`): nytserve, from
the nytcook project, which keeps a store of NYT Cooking pages and their
photos. Everything comes from that server; the phone never asks NYT for
a page or a picture. The made-up **Sample** source stays for trying the
screens without a setup (see Sample).

Recipes 1.0.0 was a recipe box that kept recipes in `files/recipes.json`.
1.1.0 no longer reads that file, and leaves it where it is.

## Not wanted

- No header naming the app, no counters for their own sake (DESIGN.md
  rule 8).
- No text telling the user how to use the app (rule 7).
- No touch-first controls, AndroidX, Material or third-party libraries.
- No saving, editing, accounts, sync, meal planning, shopping lists or
  timers without the user asking.
- No request to any host but the recipe server: not NYT's pages, not the
  photo addresses its JSON-LD names. No cleartext.
- No login, token or address built into the APK.

## Look

The launcher and package icons show the whisk and bowl on a rounded orange tile.

Its own look, not the family's hue: ink on white and cream, with one red.
The red means one of three things: where the d-pad is, what is ticked
off, and an amount the servings changed.

- Type: Newsreader Light (serif) for recipe titles, the page's
  description and the empty and failed states; Libre Franklin for
  everything read at a glance; Zilla Slab Bold in spaced capitals for
  section labels ("INGREDIENTS", "PREPARATION", "STEP 2"). All under the SIL
  Open Font License (`OFL.txt`).
- Sizes are a step above the family's, for reading at arm's length:
  recipe title 25sp, result titles, ingredients and steps 14.5 to 15sp,
  grey lines 12.5sp.
- Focus: a warm tint (`#F3EEE4`), without a stripe.
  On an idea tile, a red ring and the tile's word on a red pill.
- Status bar near-black (`#1B1A18`).

## The search (first screen)

On cream, a white search box with a magnifier (hint "Search recipes"),
ringed in ink while it has the keys.

- **Before any search** (the home screen): two columns of food photos with
  white caption pills, using the app's public-domain photos: Chicken, Pasta,
  Baking, Soup, Eggs, Vegetarian. OK on one searches for its word.
- **Browse collections** below the grid opens the server's editorial collections.
  The lead collection has a wide photo; subsequent cards show a smaller photo,
  title, and recipe count when known. Covers are the collections' own images,
  stored on the recipe server (a blank tile while one loads). Where the server
  has no cover, the app uses a bundled public-domain photo. The final **More collections** row loads
  the next page. Opening a card shows recipe links in collection order.
  Back returns to the previous list at its old position.
- **OK** (on its press) or the keyboard's Search runs the search; **Down**
  from the box goes into what is under it. The search field enables the
  installed keypad's predictive T9 by default.
- **Searching**: a small red spinner over "Searching". Back stops it and
  puts back what was there.
- **Results**: rows on white with hairline rules. Each has the recipe's
  photo (60dp square, rounded; an empty square if there is none or it
  doesn't come), the title in bold (at most two lines), and under it in
  grey five stars (as many in ink as the rating earns, to the nearest
  whole, the rest faint), the number of ratings, and the time, joined by
  " · ". Up and Down move the selection to a fully visible row, or scroll
  36dp at a time to bring it into view. Unknown parts are left out. With more than one source, the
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
  there is something to clear; Browse collections; Setup (except in sample mode).
- **Back**: from a search (its results, "No recipes found", or its failure)
  back to the home screen, with the box cleared; from the home screen's tiles
  to the box; from the box, out.

The failure reasons, from `Failure`: "No network, or the site couldn't
be reached." / "The site turned the request away." / "The site isn't
working right now." / "The site's page couldn't be read." / "The recipe
isn't there any more." (no Try again for the last). A token the server
refuses (401): "The recipe server didn't accept the token. Check the
setup."

## Setup

The shared setup screen (`common/SETUP.md`), with no command center
(`assets/wave-setup.json`). Two settings, both required: **Recipe
server**, the https address nytserve answers under (the part before
`/api`; a trailing `/` or `/api` is fine), and **Server token**, its
bearer token (secret, shown as "set"). Payload:

```json
{"wave": 1, "app": "recipes", "settings": {"server": "https://...", "token": "..."}}
```

With no setup the app opens on the setup screen. A setup imported again
or signed out starts the app over, forgetting the recipes kept in memory.

## The recipe (second screen)

While it comes: the spinner over the result's title. If it fails:
"Couldn't open the recipe", the reason, and Try again.

The screen stays awake. The photo, title, author, time, rating, yield or scale,
and explanatory text are a single shared introduction. A missing photo is
hidden. Recipes without a serving count show what they make and a scale
multiplier instead.

- **Ingredients** and **Preparation** are side by side below that introduction.
  They stay at the top of the screen once the introduction has scrolled away.
- Ingredients show leading amounts and units in bold; a scaled amount turns
  red. Preparation starts at Step 1 and ends with the credit. Step numbers
  use the slab; step text uses Libre Franklin Medium.
- In the introduction, **Left / Right** decreases or increases servings
  before the tabs appear or while the yield or scale row is highlighted.
  At the tabs, Left / Right switches panels. Each keeps its own scroll and
  selected row.
- **Up / Down** moves one ingredient per press, bringing it into view if
  needed. In the introduction and Preparation, Up / Down still scrolls by
  36dp or selects a fully visible adjacent row. From the start of either
  panel, Up returns to the introduction.
- **OK** on a highlighted ingredient or step toggles its tick. On the yield
  or scale row it opens the servings menu.
- **Menu**, or the `*` and `#` keys, changes the serving count or scale from 1 to 99.
  The yield and amounts keep the bundled Libre Franklin font when scaled.
  Menu also offers a reset when scaled and a clear option when anything is ticked.
- **Back** returns to the search results or collection, where it was.

Ticks and servings last while the recipe is open.

## Sources

- `Server` (key `nyt`, name "NYT Cooking"): nytserve's API, every request
  with `Authorization: Bearer <token>`:
  - search: `GET /api/search?kind=recipe&limit=10&offset=<page*10>&q=<query>`;
    ten a page, more while `offset + listed < total`. A result needs a
    title and a `https://cooking.nytimes.com/recipes/...` address; its id
    is `nyt:` and that path. Time, rating and count come with it; a
    result with an `image` gets the thumbnail.
  - recipe: `GET /api/page?url=<the recipe's address>`, the stored page's
    header; its `ld` blocks are read as JSON-LD (`JsonLd`). Not in the
    store (404), a stored fetch error, or not a recipe: gone. No Recipe
    in the blocks: unreadable. The page is the canonical address.
  - collections: `GET /api/search?kind=collection&limit=10&offset=<page*10>`;
    opening a result reads its frame with `GET /api/page?url=...`. Its `items`
    array contains the ordered recipe addresses. Accept both `/collections/...`
    and collection paths under publisher profiles. The list uses titles from
    their slugs until a recipe is opened; it does not fetch every recipe page.
  - pictures: `GET /api/image?url=...&w=<width>`, named `nyt:<width>:<path>`:
    120 wide for a result, 240 for the recipe's photo, which it has when
    the header's `image_len` is above 0. The JSON-LD's own photo address
    is never used.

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
  User-Agent; up to four redirects, with credentials such as the bearer
  token sent only to the first address's own origin; 30 seconds; pages cut at 4 MB,
  pictures refused past 1.5 MB or if not JPEG, PNG, GIF or WebP) and
  turns statuses into `Failure`s: 401, 403, 429 turned away; 404, 410
  gone; anything else not 200 unavailable.
- `JsonLd` reads a recipe from a page's schema.org JSON-LD: title,
  author, description, picture (the first https one), yield, time, rating,
  ingredients (decimal amounts such as "0.33333334 cup" tidied to "⅓
  cup") and steps (including sectioned ones).

## Sample

`am start -n com.recipes.xp3/.MainActivity -e sample 1` searches the
samples instead of the server, with no setup and no network, and has no
Setup in its menu; for the emulator, which must never see a real token.
Four editorial-style sample collections and fifteen invented recipes with public-domain (CC0) photos (`PHOTOS.md`);
Garlic Butter Green Beans have no photo and Overnight Oats name one that
doesn't exist, as some recipes on a site will. A search matches when
every word is in the title, description or an ingredient; results are
ordered by number of ratings, eight a page, after a 0.7 second delay
(pictures 0.35 seconds). Words that try the screens: "offline",
"blocked", "down", "garbled" (each failure), "nothing" (no results),
"all" (every recipe), "many" (30 results over four pages), "flaky" (the
second page fails), "souffle" (a result whose recipe has gone).
