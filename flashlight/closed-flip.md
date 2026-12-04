# XP3800 closed-flip shortcut

Flashlight 1.0.0 (`40e683ab`) works from the assigned programmable key with the
flip open. With it closed, the reported behavior is “open flip” on the outer
LCD and no toggle. The APK has only a `Theme.NoDisplay` launcher activity:
`ToggleActivity.onCreate()` asks `CameraManager` for the rear torch and
finishes. It does not read the flip or keyguard state, handle a PTT key event,
or write to the outer display. The pinned `SonimLauncher` has Quick Settings
and checks whether the carrier PTT app is enabled for tray layout; it does not
dispatch the programmable app shortcut.

This points to Sonim's programmable-key launch policy, outside the Flashlight
APK. The exact class that blocks the launch and the branch that requests
“open flip” are not in the pinned Wave firmware inputs. Two useful leads:

- The [Bell XP3 user guide](https://sonimtech.com/hubfs/sonim%20support%20guides/XP3_BELL_UG_EN_130619.pdf)
  documents assigning an application in **Settings → System → Programmable
  key** (p. 29) and names **Sonim AppKey Policy** for Bell PTT (p. 40).
- The [Sonim build of Zello](https://support.zello.com/zw/setting-up-the-sonim-xp3-xp3plus-xp5s-and-xp5plus-devices)
  declares a receiver for `com.sonim.intent.action.PTT_KEY_DOWN` and
  `com.sonim.intent.action.PTT_KEY_UP` and includes `app_key_ptt_*` application
  metadata. That is evidence of a separate PTT integration, not evidence that
  an ordinary assigned app receives either broadcast when closed. Do not copy
  another app's policy metadata or add a receiver for unverified broadcasts.

## Verify the dispatcher on matching stock firmware

Use a reserved XP3800 with USB debugging authorized. Record the firmware
fingerprint (`adb -s SERIAL shell getprop ro.build.fingerprint`). With Flashlight
assigned, watch the stock launch trace during a single long press open, then
closed. Repeat with a harmless ordinary app as the assignment and restore
Flashlight. Compare whether Android receives a launch for the selected component
in each case; first confirm that the open control produces a trace. The
following starts a live, package-filtered log for Flashlight:

```sh
adb -s SERIAL logcat -T 1 -v brief -b main -b system -b events \
  ActivityManager:I am_create_activity:I am_new_intent:I Flashlight:V '*:S' \
  | grep --line-buffered -F 'com.flashlight.xp3'
```

If the open press launches the activity and the closed one does not, inspect
matching stock programmable-key/AppKey, Settings, SystemUI or framework code
for the assignment lookup and the branch requesting the outer-LCD prompt.
Use APKs/JARs and their matching OAT/VDEX files if the dex is preoptimized.
Keep copies and logs local; share only relevant redacted excerpts, not a
whole phone backup. If both presses launch, trace torch availability after
entry instead of patching the dispatcher.

## Acceptance criteria for a firmware-side fix

- Prefer a supported, sender-authorized vendor dispatch path if one exists
  for ordinary assigned apps. Otherwise, any Wave systemless change must
  target the verified firmware build and the existing closed-flip PTT branch.
  Match only the selected `com.flashlight.xp3/.ToggleActivity` assignment and
  toggle the rear torch without starting an activity from the closed path.
  Don't change the general activity-launch gate or the open path.
- On hardware, press/hold and release the key twice closed, including after
  the outer display has timed out. Verify one toggle per intended gesture,
  no “open flip” prompt, no activity or notification, and no display wake
  requested by Flashlight. With a PIN configured, reopening must still require
  unlock. Verify normal behavior with the flip open and the Camera-busy case.
- Reassign the same key to another app and verify its stock closed and open
  behavior. Check other shortcut keys are unaffected. Remove any test module
  and reboot to confirm stock behavior returns.
