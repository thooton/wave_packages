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
    `Web` (https fetching with redirects and status mapping, through
    common's `Http`; a `Transport` seam for tests), `JsonLd` (a
    schema.org Recipe from a page), `Sample` (the invented source, its
    photos under `src/main/resources/com/recipes/xp3/sample/`),
    `Sources` (the one place the app's sources are chosen).
  - `Quantity` (scaling an ingredient's leading amount).
  - Tests: `SelfTest`, run by `:core:selfTest` (`Web` against common's
    `TestServer`).
- `android/app`: `Backend` (the source and a 20-recipe memory),
  `Look` (typefaces and sizes), `Pictures` (background decoding,
  downsampled, a 5 MB memory cache, tag-checked so recycled rows aren't
  overwritten), `Screen` (Menu on its release, type helpers, the focus
  card, stars, waiting and failed states, the tick), `MainActivity`
  (search, ideas, results) and `RecipeActivity` (the page to cook from).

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
5. Add `<uses-permission android:name="android.permission.INTERNET" />`
   to the manifest, and update SPEC.md (Sources, "Not wanted").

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
  it otherwise).
- Menu opens on its release (`Screen`), as a `PopupMenu`.
- On a recipe, Left and Right are taken by the ListView's key listener.

## Build and validation

```bash
JAVA_HOME=/usr/lib/jvm/java-21-openjdk ./gradlew :recipes:core:selfTest :recipes:app:assembleRelease
```

There are no UI automation tests; key, focus and layout changes need a
check in the XP3 emulator (`wm density 160`, the phone's mdpi; with the
soft keyboard disabled, as the phone has a keypad) or on the handset.

## Credentials

None: no login, and the only source so far needs no network.
