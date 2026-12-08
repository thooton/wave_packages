# XP3800 closed-flip shortcut

Flashlight 1.0.0 (`40e683ab`) works from the assigned programmable key with the
flip open. With it closed, the reported behavior is “open flip” on the outer
LCD and no toggle. The APK has only a `Theme.NoDisplay` launcher activity:
`ToggleActivity.onCreate()` asks `CameraManager` for the rear torch and
finishes. It does not read the flip or keyguard state, handle a PTT key event,
or write to the outer display. The pinned `SonimLauncher` has Quick Settings
and checks whether the carrier PTT app is enabled for tray layout; it does not
dispatch the programmable app shortcut.

The blocker is in Sonim's programmable-key launch policy, outside the
Flashlight APK. The matching framework is not one of Wave's pinned firmware
inputs. Two leads from vendor integrations:

- The [Bell XP3 user guide](https://sonimtech.com/hubfs/sonim%20support%20guides/XP3_BELL_UG_EN_130619.pdf)
  documents assigning an application in **Settings → System → Programmable
  key** (p. 29) and names **Sonim AppKey Policy** for Bell PTT (p. 40).
- The [Sonim build of Zello](https://support.zello.com/zw/setting-up-the-sonim-xp3-xp3plus-xp5s-and-xp5plus-devices)
  declares a receiver for `com.sonim.intent.action.PTT_KEY_DOWN` and
  `com.sonim.intent.action.PTT_KEY_UP` and includes `app_key_ptt_*` application
  metadata. That is evidence of a separate PTT integration, not evidence that
  an ordinary assigned app receives either broadcast when closed. Do not copy
  another app's policy metadata or add a receiver for unverified broadcasts.

## Findings on 11.20.00

Test firmware: `Sonim/XP3832/XP3800:8.1.0/3A.0.1-02-8.1.0-11.20.00/22:user/release-keys`.
The stock `services.jar` is a stub: its code is in
`/system/framework/oat/arm/services.vdex` (SHA-256
`e45c9edbe5be475beaee00c0688b18762a829d8e477b4c4a936f2c394b45ae12`).
`com.android.server.policy.PhoneWindowManager.interceptKeyBeforeDispatching`
handles PTT (key code 286), looks up the assigned app via `SonimSdkPolicy`,
and has separate paths for broadcasts, activity launch and the outer LCD:

- With the published Flashlight 1.0.1 assigned, `adb shell input keyevent
  --longpress 286` sent package-targeted Sonim `PTT_KEY_DOWN` and `PTT_KEY_UP`
  broadcasts and launched `.ToggleActivity` on the test phone with the flip
  open. The same injected input from a confirmed inner-display-off state woke
  the screen and launched the activity. That is a policy trace, not a
  physical button or visible torch test. The firmware logs these broadcasts
  as **not protected**; a future receiver must authenticate its sender, not
  rely on the action string or package targeting alone.
- The activity-launch branch requires the screen on and keyguard not
  restricting input, among other conditions. Separately, the closed-lid
  long-press branch calls `ExternalDisplay.notifyClient(0x15, null)` for
  ordinary assigned apps when the other stock conditions are met. A receiver
  alone would not suppress that prompt, and handling both the broadcasts and
  the normal launch could toggle twice from one press.

## Verify the physical key on matching firmware

Reserve the enrolled XP3800 with `oak adb connect`; arrange for an operator to
observe the rear light and both displays. With Flashlight assigned, compare one
physical hold-and-release with the flip open and display on, with the flip open
and display timed out, and with the flip closed and the outer display timed out.
Repeat with a harmless ordinary app assigned, then restore the original
assignment. For each press check the broadcast and the activity launch; verify
that the open control produces a trace before interpreting a missing line. The
following starts a live, package-filtered log for Flashlight:

```sh
adb -s SERIAL logcat -T 1 -v brief -b main -b system -b events \
  WindowManager:D ActivityManager:I am_create_activity:I am_new_intent:I Flashlight:V '*:S' \
  | grep --line-buffered -F 'com.flashlight.xp3'
```

If the open press launches the activity and the closed one does not, compare
whether the closed press still sends the package-targeted broadcasts. If both
presses launch, trace torch availability after entry instead of patching the
dispatcher. Keep device binaries and full logs local; share only relevant
redacted excerpts, not a whole phone backup.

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
