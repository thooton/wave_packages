# Wi-Fi ADB

A one-button APK for the Magisk-rooted XP3800. See [SPEC.md](SPEC.md) for behavior.
Build with `.github/build-apks.sh wifi-adb` from the repository root. Run the
root-script and hotspot fallback checks with `python3 -m unittest discover -s wifi-adb/tests`.
Set `WIFI_ADB_TEST_SH` to an `mksh` executable to exercise the Android shell's
native timeout handling.
Do not change ADB host authorization or persist a TCP debugging property.
