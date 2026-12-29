# AGENTS.md

## Purpose and scope

A dependency-free player for Dreaming Spanish's free videos on the Sonim
XP3: one feed in difficulty order, a difficulty jump, full-screen playback.
240x320 mdpi, d-pad driven, no AndroidX or third-party libraries, `:core`
plain Java `--release 8` running on API 27. Read `SPEC.md` first. Free
videos only; never list `private` entries or work around Dreaming's verification.
Never open or embed a browser, WebView or web page. Signing in takes only a
Dreaming account's email (and a name to create one) and its one-time code.
Never ask for a password, store the name, email or code, or get around a
CAPTCHA.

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
- **Sign-in** (`AccountPlayback`): Dreaming's own client shows its sign-up wall
  to every unverified guest, whatever `/api/video` says about access, so only
  a verified account plays. Never play with a guest or create one to get around
  the wall. One guest, from `/api/newEphemeralAccount` and kept in
  `noBackupFilesDir/dreaming-guest-v1`, carries the sign-in requests and is
  replaced only when Dreaming answers 401.
  - Existing account: `POST /api/signIn {email}`, then
    `POST /api/verify {code, email}`. A reply without a true
    `loginWithCodeEnabled` means codes are paused.
  - New account: `POST /api/signUp {name, email, language}`, then
    `POST /api/verify {code}` as the same guest.
  - Refusals are `errorType` with a status; see `refusal()` and its tests.
  - The verified token is kept owner-only in `dreaming-account-v1`, as
    Dreaming's client keeps its own, and deleted on sign-out, a 401 or an
    unverified account. Keep the email only until its code is accepted.
- **Playback** (`AccountPlayback`): `/api/user` must say `verified` each time.
  `/api/video?id=` must confirm the lesson is free, Spanish and `hasAccess`;
  with `parentalControls`, `18+` lessons are refused.
  Accept only issued Bunny or Cloudflare HLS sources. Never log/persist
  signed URLs or send bearer headers to manifests/media. `play` accepts
  only `Video` objects listed by the current snapshot (`Source.open`).
  `Hls` applies the HTTPS allowlist to each manifest redirect and resolves
  the selected (AVC, muxed audio when specified) variant against the final
  manifest URI. Keep `PLAYBACK_TRIAL` off in builds for the catalog. Its
  extra manifest probe and on-screen diagnostic are for private QA only;
  never surface manifest/redirect URLs, unknown codec text or API bodies.
- **Download** (`Download`, `Loopback`, the app's `Downloads`): every lesson is
  fetched whole, at full speed, as soon as it opens, and MediaPlayer reads it
  from a server on 127.0.0.1 with a random path. This is for the battery:
  streaming fetched a 4-second segment about every 5 seconds, so an LTE radio
  never got to sleep. Don't add anything that uses the network now and then
  during playback. Only a finished VOD media playlist with whole segments,
  plain or AES-128, is kept; for anything else, no room, or a failure before
  the first picture, `Lesson` plays the stream's own address. Segments go to
  the app's cache folder on the SD card, else on the phone; keys and
  addresses are never written.
- **Fixture** (`catalog/Fixture`): 300 made-up videos at every score, for
  QA with `--es fixture stream|signin|unavailable|offline`; `stream` plays Apple's
  public bipbop HLS sample, `signin` plays it after a made-up sign-in (see `Fixture`),
  `unavailable` gives no playable media, `offline` fails every request.

## Layout

- `android/core`: `catalog/` (`Catalog`, `Video`, `Page`, `Playback`,
  `DreamingCatalog`, `AccountPlayback`, `Hls`, `Download`, `Loopback`, `SignIn`,
  `Fixture`), with `CatalogTest` and `DownloadTest` against a loopback `TestServer`, run with
  `./gradlew :dreamingspanish:core:selfTest`.
- `android/app`: `MainActivity` (paging both ways, the Menu), `FeedView`
  (virtualized fixed video cards and keypad viewport), `Pictures` (bounded
  prefetch queue and image caches, with synthetic thumbnails for fixtures),
  `JumpDialog`, `MenuCard`, `StateView` (messages and waiting),
  `PlayerActivity` (keys, sign-in dialogs and states), `PlayerBars`,
  `StreamView` (the surface), `Lesson` (the one owner of playback: stream,
  MediaPlayer, audio focus, media session, locks, autoplay), `PlaybackService`
  (foreground service and notification, only while playing out of sight),
  `Downloads` (where the lesson is kept, and for how long), `History` (watched, positions, the last
  difficulty, in the `history` preferences), `Source` (the shared catalog
  and fixture switch), `Look` (system typography and labels).
- `mockups`: render `feed.html` at 240x320 before changing the app's look;
  see its README for the renderer and historical designs.

Out of sight, `Lesson` moves the picture to a surface nobody reads. Without any
surface, Android 8.1 keeps every undecoded video packet, about 7 MB a minute,
even from a playlist that declares only audio.

`Lesson` uses MediaPlayer, not VideoView, on purpose: VideoView writes the whole signed
URL to the system log each time it opens a stream. Android's own media service
still logs a segment's URL when fetching it fails, which the app can't turn
off; for a downloaded lesson that is only the phone's own address. After changing playback, check `adb logcat` for the stream's host.

## Look

One white vertical video stream with system typography and fixed
thumbnails; see “Dreaming: vertical video feed” in `../DESIGN.md`.
Difficulty is a number, not a color. Blue marks d-pad focus.

The launcher icon is a white play triangle with a gold crescent moon on
violet, drawn for this app (not the company's mark).
