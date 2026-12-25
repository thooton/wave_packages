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
  the official guest flow allows.
- An in-app login or any handling of the user's credentials: when the site
  wants a sign-in, the official watch page is opened instead.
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
  Open on the website (the selected video's official page), Refresh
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
- When the catalog gives no stream (sign-in gate, no supported stream) the
  official watch page opens in whatever opens web pages, and the player
  closes; with nothing to open it: "Only on the website" and why.
- A failed stream or request: "Couldn't play it" / "Couldn't open it",
  the reason, a Try again button and an "Open on the website" link.
- The stream URL is short-lived and is never logged, stored or shared.
- Playback is foreground-only: nothing plays, and the watch page doesn't
  open, while the player isn't in front. A stream that gets ready, or a
  hand-over that comes back, in the meantime waits until it is in front again.
- The stream is the lowest-bandwidth variant the server lists at 240 lines or
  more, so the player never switches variants or decodes 1080p.
