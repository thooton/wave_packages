# LocalSend for Wave

An unofficial XP3800 adaptation of [LocalSend](https://github.com/localsend/localsend)
v1.19.0. The build fetches the exact Apache-2.0 upstream revision in
`toolchain.sh`, applies `xp3800.patch`, and uses the upstream FOSS build step.
The app, icon, discovery, encryption and transfer engine come from LocalSend.
The changed sources are in the patch and `overlay/`; the upstream license is
included here and in the app's Licenses screen. The APK uses Wave's public
signing key and a distinct Android application ID.

## Use with the keypad

- Run LocalSend on both devices on the same network. Leave encryption on in
  stock LocalSend. On the XP3800, use Up/Down to move the visible highlight,
  Center to select, and Back to go back or cancel a transfer.
- **Send files** opens Android's file picker at the SD card's top folder (the
  phone's Download folder when there is no card), because Android 8.1's picker
  can't reach its drawer or leave an empty Recent list with the D-pad. Move
  between items with the D-pad, Center opens a folder or picks a file, and
  Back goes up. Choose a file, then a nearby device, then **Send now**. Use **Scan again** if needed. **Enter IP address**
  opens an on-screen D-pad keypad for entering an IPv4 address and optional
  port for a peer that multicast did not find. The send screen shows waiting, progress, and the result.
- For receiving, choose **Allow SD card access** and accept Android's prompt.
  The app keeps the grant for that card. Leave LocalSend in the foreground.
  Each offer identifies its sender and displays file names; **Decline** is
  focused first. Move to **Accept files** to start the transfer.
- Files go to the removable card's `Download/LocalSend` directory, including
  folders sent by the peer. Android can number duplicate filenames rather
  than replacing a file. No card, a read-only card, or no SAF grant means no
  receive to disk. Neither phone storage nor the Gallery is a fallback.
  This port retains upstream's behavior of leaving partial files in place
  after a failed transfer. Short LocalSend text messages are displayed, not
  written to storage.
- The port is for foreground local transfers. Web shares, installed-app
  picking, and the upstream touch UI/settings are not exposed.

## Test checklist

1. Use a 240×320 API 27 device. D-pad only: open the picker, select a synthetic
   file, select a stock peer, send, and dismiss the result. Compare file hashes.
2. Send from stock LocalSend; check Decline and peer cancellation first. Grant
   the card, accept, and compare the saved bytes on the removable volume. Send
   another file with the same name and check the first file was not replaced.
3. With no card (or grant denied), check the warning, confirm Accept cannot
   write a file, and check that primary Download stays untouched.
4. Repeat discovery over a genuine shared Wi-Fi LAN. Manual addresses and
   ADB tunnels exercise the protocol but do not test Wi-Fi multicast.
