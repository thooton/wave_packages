# AGENTS.md

A small, dependency-free, read-only recipe finder for the Sonim XP3: a
sibling of `../list` and the rest, under the same constraints. 240x320
mdpi, portrait, d-pad and keypad driven, never touch-first; no AndroidX,
Material or third-party libraries; `:core` is plain Java `--release 8`
that must run on API 27.

- `SPEC.md` is how the app behaves; change it with the app.
- It only reads: don't add saving or editing without the user asking.
- Its look is its own (SPEC.md, Look), not the family hue: ink, cream and
  one red, Newsreader / Libre Franklin / Zilla Slab (OFL, `OFL.txt`). The
  red is only for focus, ticks and scaled amounts.
- 1.0.0 (published) kept a cookbook in `files/recipes.json`. Don't delete
  that file from code; a user may want it back.

## Layout

- `android/core`:
  - `Recipe` (immutable, repairs rather than refuses input, `matches`),
    `Hit` (a search result), `Results` (a page of hits), `Failure` (why
    something didn't come, with the screen's words).
  - `Source` (the interface), `Combined` (several sources as one),
    `Server` (NYT Cooking through nytserve: search, the stored page's
    JSON-LD, downscaled photos, all from the server with its bearer
    token),
    `Web` (https fetching with redirects and status mapping, through
    common's `Http`; a `Transport` seam for tests), `JsonLd` (a
    schema.org Recipe from a page), `Sample` (the invented source, its
    photos under `src/main/resources/com/recipes/xp3/sample/`),
    `Sources` (the one place the app's sources are chosen).
  - `Quantity` (scaling an ingredient's leading amount).
  - Tests: `SelfTest`, run by `:core:selfTest` (`Web` against common's
    `TestServer`).
- `android/app`: `Backend` (the source made from the setup, remade when
  the setup changes, and a 20-recipe memory),
  `Look` (typefaces and sizes), `Pictures` (background decoding,
  downsampled, a 5 MB memory cache, tag-checked so recycled rows aren't
  overwritten), `Screen` (Menu on its release, type helpers, the focus
  card, stars, waiting and failed states, the tick), `MainActivity`
  (search, ideas, results), `CollectionsActivity` (editorial collections), and
  `RecipeActivity` (the two panels to cook from). `CollectionSource` is the
  optional browse contract implemented by both `Server` and `Sample`.

## Adding a source

1. Implement `Source` in `:core`, with a new key (e.g. `foodcom`). Use
   `Web` for requests: `web.json(uri)` or `web.html(uri)` for search, and
   for a recipe `JsonLd.recipe(web.html(uri), id, name(), url)`; most
   recipe sites carry schema.org JSON-LD. Give hits and recipes their
   picture as `key + ":" + https-url` (`JsonLd` already does) and answer
   `image(ref)` with `web.image(ref)`.
2. Ids must start with `key + ":"`; put whatever you need to fetch the
   recipe again after the colon (a slug or the page's path).
3. Test it in `SelfTest` against saved pages or `TestServer`, not the
   live site.
4. Add it in `Sources.standard()` (and drop `Sample`, or keep it behind
   a flag for testing).
5. Update SPEC.md (Sources, "Not wanted"); the manifest already has
   INTERNET.

Make one request per user action; sites block bursts (Allrecipes 403s,
Taste of Home 429s). No retries in `Web`: Try again is the user's.

## Scaling

`Quantity.scale` multiplies only an amount at the very start of a line
("200 g", "1 1/2", "½", "2-3", "2 to 3"), keeping the rest as written,
and returns where the amount is so the page can colour it. Whole numbers
of ten or more stay whole, decimals stay decimals, everything else
becomes the nearest common fraction glyph or a short decimal. A factor
of exactly 1 returns the line untouched. Lines whose amount comes later
("Flour, 200 g") are not scaled, deliberately.

## Keys

- Lists act on OK through their own click (DPAD_CENTER and ENTER). The
  search box acts on OK's *press*, as T9 eats the first release, and
  sends Down into what is under it itself (a single-line EditText keeps
  it otherwise). The field requests predictive text, not `NO_SUGGESTIONS`.
- Menu opens on its release (`Screen`), as a `PopupMenu`.
- On a recipe, Left and Right scale servings before the tabs appear or on
  the selected yield row; otherwise they choose between the cooking panes,
  which keep independent scroll offsets. Up and Down step by ingredient in
  the Ingredients pane and use the 36dp reading step elsewhere, like `KeyList`
  does in browse lists.

## Build and validation

```bash
JAVA_HOME=/usr/lib/jvm/java-21-openjdk ./gradlew :recipes:core:selfTest :recipes:app:assembleRelease
```

There are no UI automation tests; key, focus and layout changes need a
check in the XP3 emulator (`wm density 160`, the phone's mdpi; with the
soft keyboard disabled, as the phone has a keypad) or on the handset.

## The recipe server

`Server` talks to nytserve (`nytcook/nytserve/main.go` in the nytcook
project; see SPEC.md, Sources, for the calls). It serves only what its
store holds, so the app must never fall back to NYT's own pages or
photo addresses: a recipe or picture the server lacks is "gone". The
server downscales covers itself (`w=`); keep thumbnails small, its host
has two cores.

## Credentials

The server's address and token come from a setup file (`common/SETUP.md`,
`assets/wave-setup.json`), never from the build. This repository is
public: don't commit a real address's token, a payload, or a capture
taken with one. The token goes only to the server's origin (`Web`'s
credentials). For the Actions emulator use `-e sample 1`.
