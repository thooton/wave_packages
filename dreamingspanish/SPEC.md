# Dreaming Spanish

## Purpose

One simple, endless, keypad-driven feed of Dreaming Spanish's **free**
Spanish videos on the Sonim XP3800 (Android 8.1, 240x320, d-pad, soft
keys, T9 keypad), each shown with its actual 0 to 100 difficulty, a Menu
option to jump to a chosen difficulty, and playback when a video is opened.

## Not wanted

- Premium (private) videos, anything behind a subscription, or a way
  around a sign-up gate. Only entries the official catalog marks
  `"private": false` (and Spanish) are listed, and playback is only what
  Dreaming's guest or verified account is explicitly allowed to play.
- Passwords, stored email addresses or codes, or sharing sessions across
  native and web playback. Native sign-in uses an existing account's email
  and Dreaming's four-digit code.
- Guessed scores: a video with no difficulty is left out, never shown as 0.
- Several feeds, tabs, filters, search or recommendations. One feed.
- Touch as the way to drive it.

## Data

See `AGENTS.md`. The catalog is Dreaming Spanish's public snapshot; the
displayed difficulty is `round(clamp((difficultyScore - 200) / 24, 0, 100))`,
which matches the badges on the official Easy browse page. The feed is in
the site's Easy order (raw score, then id). The slim free-only catalog is
kept for a day in the app's no-backup files; offline, an older copy is used.

## Screens

### Feed

A 30dp header in the deep violet, saying the level (Superbeginner,
Beginner, Intermediate, Advanced) of the selected video, then the list.

- A row: the difficulty as a number in a rounded violet-wash chip on the
  left; the title (up to two lines, ending in "…"); under it, muted, the
  guides and the length ("Pablo · 9:44"). A video left part way shows
  "4:10 of 9:44"; a watched one (90% or played to the end) ends in a green
  "Watched".
- The selected row is the family focus card.
- While there is a page before what is loaded, a spinner row sits at the
  top; while there is a page after, one at the bottom. A failed page turns
  its row into "Couldn't load more" / "Couldn't load easier videos" with
  "Try again"; OK on it retries.
- Opening the app returns to the difficulty last selected.
- First load: a spinner; failure: "Couldn't load the videos", the reason,
  and a Try again button. No free videos at all: "No free videos".

Keys:

- Up / Down move between rows (the platform list). Coming within four rows
  of the end of what is loaded fetches the next page; Up on the top row (or
  landing on the top spinner) fetches the page before and keeps the
  selected row in place on screen.
- OK on a video opens the player.
- Menu or the left softkey (on release): Go to difficulty, Easiest first,
  Watch on Dreaming (the selected video's official page inside the app), Refresh
  (fetches a new snapshot and restarts at the selected difficulty).
- A digit opens Go to difficulty with that digit typed.

### Go to difficulty

A dialog with a centred number field (0 to 100, three digits), prefilled
with the selected video's difficulty and selected, and Go / Cancel. OK in
the field or Go starts the feed at the first video at or above that score
(values above 100 count as 100). Past the hardest free video, the feed
shows the hardest ones with the last selected.

### Player

Black, full screen, the screen kept on. The video fits the width. Over the
top, the difficulty chip (white on violet) and the title; over the foot, a
progress bar and "1:23 / 9:44", with "Paused" on the right while paused.
They show on start, on any key, and while paused, and hide 3 seconds after
the last key while playing. A spinner shows while the stream resolves or
buffers.

- OK (or play/pause) pauses and plays; Left / Right go back or forward 10
  seconds, 30 while held; Up / Down change the media volume with the
  system's bar; 1 to 9 go to that tenth, 0 to the start; Back leaves.
- It carries on where the video was left (unless within 15 s of the end),
  and remembers the place on leaving, pausing or the flip closing.
- If playback requires sign-in, show “Dreaming requires sign-in” with
  “Sign in with email” and the optional official watch page. Request a code
  only on user action, confirm it on Dreaming, and play natively only when
  both the account and lesson are authorized. Dialogs block screen capture;
  the verified session stays in app memory until the process stops. If the
  lesson or media is unavailable, do not imply sign-in will fix it.
- A failed stream or request: “Couldn't play it” / “Couldn't open it”,
  a Try again button and “Watch on Dreaming”.
- The official watch page opens inside the app, on request, using a
  compatible Android System WebView or Chrome provider. It starts with the
  same guest assignment and retains an existing web sign-in. Use Dreaming's
  email sign-in on the page; controls/watch progress there are the site's
  own. Back leaves or navigates the page; Menu can return to the feed or
  open a browser if installed. With no suitable viewer, explain the limit
  and keep retry/Back available. Never switch to another guest to play.
- Signed stream URLs and credentials are never shown in app messages,
  written to app history, or shared. The site's session stays in its own
  WebView storage; app backup is disabled.
- Playback is foreground-only. A stream or watch page ready in the
  background waits before playing or opening.
- Prefer the lowest-bandwidth compatible variant at 240 lines or more, or
  the lowest-bandwidth compatible one when none reach 240. Use AVC when a
  master advertises codecs; skip variants whose audio would be lost by
  pinning a single playlist. Follow at most three manifest redirects, only
  to the established HTTPS media allowlist, without account credentials.
- A private trial can check the selected playlist for fragmented MP4 and
  show playback details on failure. Details include only HTTP statuses,
  redirect flags, variant counts, known codec families, sizes and format
  flags — never URLs, response bodies, or sign-in information.
