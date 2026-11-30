# Wi-Fi ADB

A one-button APK for the Magisk-rooted XP3800. See [SPEC.md](SPEC.md) for behavior.
Build with `.github/build-apks.sh wifi-adb` from the repository root. Run the
hotspot discovery and root-script checks with `python3 -m unittest discover -s wifi-adb/tests`.
Do not change ADB host authorization or persist a TCP debugging property.
