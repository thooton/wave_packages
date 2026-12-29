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
  Dreaming allows the signed-in, verified account to play.
- A browser, WebView or web page anywhere, including as a fallback or in an
  error message's action.
- Passwords, or stored names, email addresses or codes. Signing in takes an
  account's email and Dreaming's four-digit code; creating an account takes a
  name and email, then the code.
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

Difficulty is the time of evening: 0 is morning gold, the forties are
sunset, 100 is deep night. The colour of each video is its difficulty's, and
the feed runs up under a clear status bar, with no header.

- The selected video is open: its picture across the screen with the length
  in its corner, then its difficulty in large figures, the title (two lines,
  or three a size smaller before it is cut), the level (Superbeginner,
  Beginner, Intermediate, Advanced) and the guides.
- The one before it is a line above; the next ones are rows below, each with
  its difficulty and title.
- A video left part way shows "4:10 of 9:44" and a bar along the foot of its
  picture, and a ring in its row; a watched one (90% or played to the end)
  shows a tick.
- Until a picture arrives, or when it can't be had, the sun or moon of that
  difficulty over hills stands in its place. Pictures load only for the video
  the selection rests on and its neighbours, and are kept in the cache.
- While there is a page before or after what is loaded, that end shows it is
  loading. A failed page turns into "Couldn't load more" / "Couldn't load
  easier" with "Try again"; OK on it retries.
- Opening the app returns to the difficulty last selected.
- First load: an arc around the sun or moon; failure: "Couldn't load the
  videos", the reason, and a Try again button. No free videos at all: "No
  free videos".

Keys:

- Up / Down move one video at a time, quickly while held. Coming within four
  videos of either end of what is loaded fetches the next page there, and the
  selected video stays where it is on screen.
- OK on a video opens the player.
- Menu or the left softkey (on release): Go to difficulty, Easiest first,
  Refresh (fetches a new snapshot and restarts at the selected difficulty),
  and Sign out while signed in.
- A digit opens Go to difficulty with that digit typed.

### Go to difficulty

A card showing the number (0 to 100) in large figures on that difficulty's
sky, over the whole scale and Go. It starts at the selected video's
difficulty. Digits type a number (one past 100 starts again), Left / Right
change it by one, Delete takes the last figure off, Back closes it. OK starts
the feed at the first video at or above that score. Past the hardest free
video, the feed shows the hardest ones with the last selected.

### Player

Black, full screen, the screen kept on. The video fits the width. Over the
top, in the difficulty's colour, the difficulty and the title; over the foot,
a progress bar, the time so far and the length, with "Paused" by the time
while paused. They show on start, on any key, and while paused, and hide 3
seconds after the last key while playing. A spinner shows while the stream
resolves or buffers.

- OK (or play/pause) pauses and plays; Left / Right go back or forward 10
  seconds, 30 while held; Up / Down change the media volume with the
  system's bar; 1 to 9 go to that tenth, 0 to the start; Back leaves.
- It carries on where the video was left (unless within 15 s of the end),
  and remembers the place on leaving, pausing or the flip closing.
- Without a sign-in, show “Dreaming requires sign-in” with “Sign in with
  email” and “Create a free account”. Request a code only on user action and
  play only when Dreaming confirms both the account and the lesson. “Have a
  code” enters one already emailed. Enter submits; Back cancels. The dialogs
  block screen capture and have two buttons, which is all that fits.
- The verified session is kept across restarts, and forgotten on Sign out or
  when Dreaming refuses it.
- Say in plain words which refusal it was: no account, already an account,
  address or name not accepted, wrong or expired code, codes paused, daily
  email limit, too many tries, CAPTCHA wanted, or no answer. Each has a retry
  or the next useful step. A CAPTCHA can't be shown and is never got around.
- If the lesson or media is unavailable, do not imply sign-in will fix it.
- A failed stream or request, or one that takes over 45 seconds to start:
  “Couldn't play it” / “Couldn't open it” and a Try again button.
- Signed stream URLs and credentials are never shown in app messages,
  written to app history or by the app to the system log, or shared. App
  backup is disabled.
- Playback is foreground-only. A stream or sign-in result ready in the
  background waits for the player to be shown.
- Prefer the lowest-bandwidth compatible variant at 240 lines or more, or
  the lowest-bandwidth compatible one when none reach 240. Use AVC when a
  master advertises codecs; skip variants whose audio would be lost by
  pinning a single playlist. Follow at most three manifest redirects, only
  to the established HTTPS media allowlist, without account credentials.
- A private trial can check the selected playlist for fragmented MP4 and
  show playback details on failure. Details include only HTTP statuses,
  redirect flags, variant counts, known codec families, sizes and format
  flags — never URLs, response bodies, or sign-in information.
