# AGENTS.md

## Purpose and scope

A dependency-free player for Dreaming Spanish's free videos on the Sonim
XP3: one feed in difficulty order, a difficulty jump, full-screen playback.
240x320 mdpi, d-pad driven, no AndroidX or third-party libraries, `:core`
plain Java `--release 8` running on API 27. Read `SPEC.md` first. Free
videos only; never list `private` entries or work around Dreaming's verification.
For native sign-in, accept only a Dreaming account email and its one-time
code. Never ask for a password or store the email, code or verified session.

## How it reads the site

- **Catalog** (`DreamingCatalog`): `https://app.dreaming.com/videos/prod/es.json`,
  the logged-out site's public snapshot (about 3 MB, ~8,500 entries, ~1,000
  free). Kept: `_id` of 24 hex digits, `private == false`, `language == "es"`,
  a title and a finite `difficultyScore`; ids seen twice are dropped. Sorted
  by raw score then id (the site's Easy order); displayed difficulty is
  `round(clamp((raw - 200) / 24, 0, 100))`. A slim copy of just those
  entries is written to `noBackupFilesDir/free-spanish-v1.json` and used
  for a day, or longer when offline. Pages are 24 videos; cursors carry a
  snapshot generation and are refused after `refresh()`.
- **Playback** (`GuestPlayback`): keep one pre-auth guest from
  `/api/newEphemeralAccount` in `noBackupFilesDir/dreaming-guest-v1`; do not
  replace it to change the guest assignment. Native sign-in for existing
  accounts uses `POST /api/signIn` with the email and `POST /api/verify`
  with the email and code on that same pre-auth guest. Require verification
  and a subsequent authenticated `/api/user` response before use. Keep the
  email only during the challenge; never persist the email, code or native
  session. Guests additionally require `abTests.conversionFlow == B`.
  `/api/video?id=` must confirm the lesson is free, Spanish and `hasAccess`.
  Accept only issued Bunny or Cloudflare HLS sources. Never log/persist
  signed URLs or send bearer headers to manifests/media. `play` accepts
  only `Video` objects listed by the current snapshot (`Source.open`).
  `Hls` applies the HTTPS allowlist to each manifest redirect and resolves
  the selected (AVC, muxed audio when specified) variant against the final
  manifest URI. Keep `PLAYBACK_TRIAL` off in builds for the catalog. Its
  extra manifest probe and on-screen diagnostic are for private QA only;
  never surface manifest/redirect URLs, unknown codec text or API bodies.
- **Watch page** (`WatchPage`): offer the official HTTPS watch page in a
  compatible WebView on demand. Initialize only the official origin with
  the same existing guest, and never read or replace an existing web token.
  Dreaming handles its own web sign-in; do not pass it the native session
  or read the WebView's signed-in session. No credentials in URLs, Intent extras,
  backups, or QA captures. Android 8.1 can have a WebView too old for the site;
  report that explicitly and offer an external browser only if one exists.
- **Fixture** (`catalog/Fixture`): 300 made-up videos at every score, for
  QA with `--es fixture stream|page|unavailable|offline`; `stream` plays Apple's
  public bipbop HLS sample, `page` simulates sign-in plus no browser/viewer,
  `unavailable` gives no playable media, `offline` fails every request.

## Layout

- `android/core`: `catalog/` (`Catalog`, `Video`, `Page`, `Playback`,
  `DreamingCatalog`, `GuestPlayback`, `Fixture`); tests in `src/test`
  (`CatalogTest` against a loopback `TestServer`), run with
  `./gradlew :dreamingspanish:core:selfTest`.
- `android/app`: `MainActivity` (the feed, paging both ways, the Menu and
  the difficulty dialog), `FeedAdapter` (rows and the edge rows),
  `PlayerActivity` (VideoView, keys, overlay, official watch fallback), `History`
  (watched, positions, the last difficulty, in the `history` preferences),
  `Source` (the shared catalog and fixture switch), `Look`.

## Look

The family look (see `../DESIGN.md`) in a deep violet: `primary`
`#1F1A3D`, accent `#5034B5`, wash `#EFEBFB`. The difficulty chip is the one
place the accent appears at rest, because the number is what the feed is
for. The launcher icon is a white play triangle with a gold crescent moon
on violet, drawn for this app (not the company's mark).
