# Wi-Fi ADB

- The single screen starts **Off**. Press **Turn on** to open port 5555 for the
  current Wi-Fi IPv4 subnet. The phone must be rooted with Magisk, have USB
  debugging enabled, and be connected to Wi-Fi with an IPv4 address.
- If Magisk asks, grant access for this app. When on, the screen shows
  `adb connect <phone-ip>:5555`. Run that command from a computer on the same
  Wi-Fi. Android still asks for approval of unfamiliar ADB keys. Legacy ADB
  doesn't encrypt traffic; use it only on trusted Wi-Fi.
- While on, a foreground notification shows the endpoint and offers **Turn off**.
  A session can also be stopped from the app, including while starting it.
  Leaving the app screen does not stop the session.
- Losing the original Wi-Fi connection, changing its IPv4 address or prefix,
  or turning off USB debugging ends the session. Force-stopping the app or
  rebooting also ends it. Nothing starts automatically on boot or reconnect.
- Traffic from other interfaces or routed from outside the attached subnet is
  dropped, as is IPv6 traffic to the port. The app refuses to start if ADB
  authentication is disabled, `adb root` is active, another TCP debugging port
  is configured, or it cannot install both firewall guards.
- Toggling restarts `adbd`, briefly interrupting any USB ADB connection. After
  stopping, USB ADB works as before, if it is still enabled in Developer options.

## Handset checks

On a test XP3800 with Magisk, enable USB debugging and connect to trusted Wi-Fi.
Turn on, verify a new computer needs authorization, accept it, and connect. Turn
off using the notification and verify the Wi-Fi session and listener close while
USB still works. Repeat and disconnect or change the Wi-Fi; reconnect and verify
the listener stays off. Repeat and force-stop the app. Denying Magisk or starting
without Wi-Fi must give a message and not open the port.
