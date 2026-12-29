# Dreaming Spanish, for the Sonim XP3

An endless feed of Dreaming Spanish's free videos for the XP3's 240x320
screen, d-pad and keypad: one vertical stream, easiest first, with a
thumbnail, title and 0 to 100 difficulty on every video. Jump to any
difficulty or open a video for full-screen playback, and close the flip to
go on listening. When a lesson ends, the next one starts. Only videos Dreaming
Spanish marks free are listed; nothing premium.

## Build and test

```bash
JAVA_HOME=/usr/lib/jvm/java-21-openjdk ./gradlew :dreamingspanish:core:selfTest :dreamingspanish:app:assembleRelease
adb install -r dreamingspanish/android/app/build/outputs/apk/release/app-release.apk
# Made-up videos: stream (public HLS sample), signin (email code 1234), unavailable, offline
adb shell am start -S -n com.dreamingspanish.xp3/.MainActivity --es fixture stream
```

## Controls

| Where | Key | Action |
| --- | --- | --- |
| Feed | Up / Down | Move between videos; either end loads the next page |
| Feed | OK | Play the video |
| Feed | Menu or left softkey | Go to difficulty, Easiest first, Refresh, Sign out |
| Feed | 0 to 9 | Start typing a difficulty to go to |
| Go to difficulty | Left / Right | One easier or harder |
| Player | OK | Pause or play |
| Player | Left / Right | Back or forward 10 seconds (30 while held) |
| Player | Up / Down | Volume |
| Player | 1 to 9, 0 | Go to that tenth of the video, or its start |
| Player | Back | Stop and go back to the feed, remembering where it stopped |
| Player | Close the flip, End key | Carry on as audio; the notification pauses or stops it |
| Headset or car | Play, pause, previous, next | Pause or play; back or forward 30 seconds |

A lesson is downloaded whole when it opens, which lets the phone's radio sleep
while it plays. Leaving early can therefore use more data than was watched. The copy
is temporary, on the SD card if there is one, and only the last lesson is kept.

Dreaming needs a free account to watch. Choose **Sign in with email**, or
**Create a free account** with a name and email, then enter the four-digit
code Dreaming sends. The app stays signed in until **Sign out** or until
Dreaming ends the session. Everything is native: no browser or WebView is
used or needed.
