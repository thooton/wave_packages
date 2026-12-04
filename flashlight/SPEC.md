# Flashlight

- Flashlight is selectable in **Settings → System → Programmable key** for the
  XP3800's push-to-talk button. It works with the flip open and from the app
  launcher. With the flip closed the stock shortcut can say “open flip”
  instead of toggling the light; Flashlight does not override that policy.
- Each launch toggles the rear torch using its current Android state, whether
  the torch was set by Flashlight, Quick Settings, or another app. The app
  does not open the camera or ask for permissions.
- The activity finishes without a screen, lock-screen change, toast,
  notification, or Recents entry. It doesn't request to wake the screen.
- When the flash is unavailable (e.g. in use by Camera) or missing, launching
  does nothing visible and does not queue a toggle for later. Android may
  turn the torch off if the owning app's process is stopped.

## XP3800 smoke test

1. Open Flashlight twice from the launcher. The first launch turns on the
   light; the second turns it off. The launcher remains on screen both times.
2. Turn the light on from Quick Settings, then launch Flashlight. The light
   goes off. Launch again, turn the light off from Quick Settings, then launch
   again. The light goes on.
3. Assign the push-to-talk button to Flashlight. Hold it twice with the flip
   open. The rear light toggles once each time, with no Flashlight UI on either
   display. Repeat with the flip closed to check whether the firmware blocks
   the shortcut. If it says “open flip”, verify the open-flip shortcut still
   works after reopening.
4. With the Camera app using the rear camera, use the button with the flip open.
   The light stays off with no error UI. Close Camera; the light stays off
   until launched again.

See [closed-flip investigation](closed-flip.md) for the evidence, remaining
firmware checks, and the acceptance tests for a closed-flip implementation.
