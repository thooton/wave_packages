# Dreaming Spanish, for the Sonim XP3

An endless feed of Dreaming Spanish's free videos for the XP3's 240x320
screen, d-pad and keypad: easiest first, each row led by its 0 to 100
difficulty, with a jump to any difficulty and full-screen playback. Only
videos Dreaming Spanish marks free are listed; nothing premium.

## Build and test

```bash
JAVA_HOME=/usr/lib/jvm/java-21-openjdk ./gradlew :dreamingspanish:core:selfTest :dreamingspanish:app:assembleRelease
adb install -r dreamingspanish/android/app/build/outputs/apk/release/app-release.apk
# Made-up videos, no network (stream: they play a public HLS sample; page: they open the watch page; offline: every load fails)
adb shell am start -S -n com.dreamingspanish.xp3/.MainActivity --es fixture stream
```

## Controls

| Where | Key | Action |
| --- | --- | --- |
| Feed | Up / Down | Move between videos; either end loads the next page |
| Feed | OK | Play the video |
| Feed | Menu or left softkey | Go to difficulty, Easiest first, Open on the website, Refresh |
| Feed | 0 to 9 | Start typing a difficulty to go to |
| Player | OK | Pause or play |
| Player | Left / Right | Back or forward 10 seconds (30 while held) |
| Player | Up / Down | Volume |
| Player | 1 to 9, 0 | Go to that tenth of the video, or its start |
| Player | Back | Back to the feed, remembering where it stopped |
