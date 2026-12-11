#!/usr/bin/env bash
# Build the upstream application from source; no stock binaries are repackaged.
set -euo pipefail
here=$(cd -- "$(dirname -- "$0")" && pwd)
repo=$(dirname "$here")
source "$here/toolchain.sh"
output=$(realpath -m "${1:-$repo/apks/localsend.apk}")
work=$(mktemp -d)
trap 'rm -rf -- "$work"' EXIT

actual_flutter=$(flutter --version --machine | python3 -c 'import json,sys; print(json.load(sys.stdin)["frameworkVersion"])')
[[ "$actual_flutter" == "$FLUTTER_VERSION" ]] || { echo "LocalSend needs Flutter $FLUTTER_VERSION, got $actual_flutter" >&2; exit 1; }
git -C "$work" init -q
git -C "$work" fetch --quiet --depth 1 https://github.com/localsend/localsend.git "$UPSTREAM_COMMIT"
git -C "$work" -c advice.detachedHead=false checkout --quiet --detach "$UPSTREAM_COMMIT"
cd "$work"
git apply "$here/xp3800.patch" "$here/foss-lock.patch"
sh support/scripts/remove_proprietary_dependencies.sh
# Installed-app APK picking is not part of the Wave UI.
rm app/lib/pages/apk_picker_page.dart app/lib/provider/apk_provider.dart

cp "$here/wave-build.gradle" app/android/app/
cp -R "$repo/signing" app/android/
main=app/android/app/src/main
mkdir -p "$main/java/com/xp3/common/ui"
cp "$repo/common/ui/src/main/java/com/xp3/common/ui/"{Card,CardGrant}.java "$main/java/com/xp3/common/ui/"
cp "$here/overlay/XpStorage.kt" "$main/kotlin/org/localsend/localsend_app/"
cp "$here/overlay/wave_keypad.dart" app/lib/pages/
cp "$here/tests/wave_keypad_test.dart" app/test/
cp LICENSE app/assets/LocalSend-LICENSE.txt

cd app
flutter pub get --enforce-lockfile
flutter analyze --no-pub lib/pages/wave_keypad.dart lib/main.dart \
    lib/provider/network/{send_provider.dart,server/controller/receive_controller.dart} test/wave_keypad_test.dart
flutter test --no-pub test/wave_keypad_test.dart
flutter build apk --release --no-pub --target-platform android-arm,android-arm64,android-x64
mkdir -p "$(dirname -- "$output")"
cp build/app/outputs/flutter-apk/app-release.apk "$output"
