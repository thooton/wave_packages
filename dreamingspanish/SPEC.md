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

There is no app header. All videos are stacked in one continuous feed with
Android system Roboto, a white surface, and a blue d-pad focus outline. The
outline has no effect on a card's contents or size.

- Each compact row has a fixed 80×45 dp thumbnail on the left with duration
  in the corner. On the right are up to two lines of title and a prominent
  score next to the word “Difficulty.” Titles, photos and scores are visible
  without selecting the video; no color encodes difficulty.
- A partially watched video shows its saved position below the thumbnail and
  a bar at the picture’s bottom edge. Completed videos (90% or played to the
  end) show “Watched.”
- Visible and nearby thumbnails are loaded and cached before focus reaches
  them where possible. A missing or pending picture uses a neutral play
  placeholder in the same space. Pictures do not expand or fade on focus.
- A page that is loading has a small end row. On failure it offers
  “Couldn't load more” / “Couldn't load easier” and “Try again”; OK retries.
- Opening the app returns to the difficulty last selected.
- The first load shows a spinner. Failure shows “Couldn't load the videos”,
  the reason, and Try again. An empty catalog shows “No free videos”.

Keys:

- Up / Down move one video at a time, quickly while held. Coming within four
  videos of either end of what is loaded fetches the next page there without
  moving the selected video on screen. The viewport scrolls to keep focus in view.
- OK on a video opens the player.
- Menu or the left softkey (on release): Go to difficulty, Easiest first,
  Refresh (fetches a new snapshot and restarts at the selected difficulty),
  and Sign out while signed in.
- A digit opens Go to difficulty with that digit typed.

### Go to difficulty

A plain numeric dialog over the feed shows the current difficulty (0 to
100) and Go. It starts at the selected video's difficulty. Digits type a
number (one past 100 starts again), Left / Right change it by one, Delete
takes the last digit off, and Back closes it. OK starts the feed at the
first video at or above that score. Past the hardest free video, the feed
shows the hardest ones with the last selected.

### Player

Black, full screen, the screen kept on while playing. The video fits the width. Over the
top, on a neutral dark panel, the title and difficulty; over the foot,
a progress bar, the time so far and the length, with "Paused" by the time
while paused. They show on start, on any key, and while paused, and hide 3
seconds after the last key while playing. A spinner shows while the stream
resolves or buffers.

- OK (or play/pause) pauses and plays; Left / Right go back or forward 10
  seconds, 30 while held; Up / Down change the media volume with the
  system's bar; 1 to 9 go to that tenth, 0 to the start; Back leaves.
- It carries on where the video was left (unless within 15 s of the end),
  and remembers the place on leaving and pausing, and every 30 seconds.
- Left while playing in any way but Back (the flip, the screen going off, the
  End key, another app), it carries on as audio, with a notification to
  skip lessons, pause, or stop it (Stop is in the expanded notification);
  OK on that, or opening the app, returns to it with the picture.
  Left while paused, it stays paused, keeps its place and shows no
  notification. Coming back never flashes 0:00.
- Previous and Next on the headset, car, or notification select the adjacent
  lesson in feed order, from its saved place if it has one. They keep the
  player playing or paused as it was. Previous on the first lesson and Next
  on the last do nothing. Dedicated seek controls, including the player's
  Left and Right keys, still seek within the current lesson.
- Unplugging pauses. A call pauses it and gives it back. Paused out of sight,
  it lets go of everything after 30 minutes.
- When a lesson ends, the next in the feed starts, on screen or as audio,
  from its saved place if it has one. After the last, it stops. One that
  Dreaming doesn't offer is passed over, five in a row at most; a needed
  sign-in stops it. Back in the feed, the last one played is selected.
- A stream that breaks midway, or won't open after another lesson, is tried
  again by itself after 2, 10, 30, 60 and 90 seconds, then shows the failure.
- Opening a lesson downloads all of it at once, as fast as the network goes,
  while it plays, so that the radio can sleep for the rest of it. It starts
  playing as soon as its first part is in; a jump ahead is fetched first.
  Leaving with Back stops the download.
- The download is a temporary file of the app, not something to manage: on the
  SD card if one with room is in, else on the phone if that leaves it at
  least 600 MB. Only the last lesson is kept, so that coming back to it
  doesn't fetch it again. It goes when it is finished, when another opens, on
  Sign out, and at the next start of the app after a day.
- With no room, or a stream that can't be kept, it is played straight from
  the network, without a message.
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
- A sign-in result ready in the background waits for the player to be shown.
- Prefer the lowest-bandwidth compatible variant at 240 lines or more, or
  the lowest-bandwidth compatible one when none reach 240. Use AVC when a
  master advertises codecs; skip variants whose audio would be lost by
  pinning a single playlist. Follow at most three manifest redirects, only
  to the established HTTPS media allowlist, without account credentials.
- A private trial can check the selected playlist for fragmented MP4 and
  show playback details on failure. Details include only HTTP statuses,
  redirect flags, variant counts, known codec families, sizes and format
  flags — never URLs, response bodies, or sign-in information.
