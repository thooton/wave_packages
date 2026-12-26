# AGENTS.md

## Purpose and scope

A dependency-free player for Dreaming Spanish's free videos on the Sonim
XP3: one feed in difficulty order, a difficulty jump, full-screen playback.
240x320 mdpi, d-pad driven, no AndroidX or third-party libraries, `:core`
plain Java `--release 8` running on API 27. Read `SPEC.md` first. Free
videos only; never list `private` entries, never work around the site's
sign-up gate, and never handle account credentials in native code (the
official watch page handles sign-in).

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
- **Playback** (`GuestPlayback`): the official web client's guest flow. One
  guest token from `/api/newEphemeralAccount`, kept in
  `noBackupFilesDir/dreaming-guest-v1` and never replaced to change an
  assignment. Playback is offered only when `/api/user` says the guest's
  `abTests.conversionFlow` is `B` and `/api/video?id=` confirms the video is
  free, Spanish and `hasAccess`; the signed first-party Bunny (or Cloudflare)
  HLS base becomes the manifest. `Hls` then pins the server-emitted variant
  with the lowest bandwidth at 240 lines or more (480x240 today), so
  NuPlayer never switches variants or decodes 1080p for a 240-pixel screen;
  the guest token is never sent to playlist or media hosts. Return explicit
  sign-in or unavailable states instead of a browser handoff. `play` only
  accepts the very `Video` objects the current snapshot listed, so the app
  hands the player the object (`Source.open`) rather than a copy. Never log
  or persist the HLS URL.
- **Watch page** (`WatchPage`): offer the official HTTPS watch page in a
  compatible WebView on demand. Initialize only the official origin with
  the same existing guest, and never read or replace an existing web token.
  Dreaming handles its own email sign-in and authorization. No native access
  to the WebView's signed-in session. No credentials in URLs, Intent extras,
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
