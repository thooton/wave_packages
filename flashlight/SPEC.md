# Flashlight

- Flashlight is selectable as an app for the XP3800's push-to-talk button. It
  also works from the app launcher.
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
3. Assign the push-to-talk button to Flashlight. Hold the button twice with
   the phone open, then twice with it closed. The rear light toggles each
   time, with no Flashlight UI on either display.
4. With the Camera app using the rear camera, use the button. The light stays
   off with no error UI. Close Camera; the light stays off until launched
   again.
