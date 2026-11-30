# Wi-Fi ADB

- The single screen starts **Off**. Press **Turn on** to open port 5555 for the
  local Wi-Fi IPv4 subnet. The phone must be rooted with Magisk, have USB
  debugging enabled, and either be connected to Wi-Fi or be hosting its own
  Wi-Fi personal hotspot. The hotspot works with LTE as its upstream; clients
  must join the hotspot Wi-Fi, not connect to the phone's LTE address. If
  Android reports no joined Wi-Fi network, the app checks for a single active
  wireless interface with IPv4 directly in the kernel. It never guesses from
  the LTE connection, a private address, or an interface name alone.
- If Magisk asks, grant access for this app. When on, the screen shows
  `adb connect <phone-ip>:5555`. Run that command from a computer on the same
  Wi-Fi. Android still asks for approval of unfamiliar ADB keys. Legacy ADB
  doesn't encrypt traffic; use it only on trusted Wi-Fi.
- While on, a foreground notification shows the endpoint and offers **Turn off**.
  A session can also be stopped from the app, including while starting it.
  Leaving the app screen does not stop the session.
- Losing the original Wi-Fi connection, stopping the phone's hotspot, changing
  the Wi-Fi IPv4 address or prefix, or turning off USB debugging ends the session.
  Force-stopping the app or rebooting also ends it. Nothing starts automatically
  on boot or reconnect.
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
without Wi-Fi or a hotspot must give a message and not open the port.

With LTE on and the phone's personal hotspot enabled, connect the computer to
that hotspot and try the displayed endpoint. Also verify that connecting to the
LTE IP does not work. Turn off the hotspot while ADB is on; the session should
end and stay off when the hotspot comes back. Test the regular Wi-Fi path while
LTE remains enabled as well.
