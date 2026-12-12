#!/usr/bin/env bash
# Test the production Spam Java on a disposable API-27 AVD. Never installs BMms.
set -euo pipefail
ROOT=$(cd "$(dirname "$0")/../.." && pwd)
source "$ROOT/tools/lib/env.sh"
ADB=("$SDK/platform-tools/adb" -e)
[[ $("${ADB[@]}" shell getprop ro.build.version.sdk | tr -d '\r') == 27 ]]
WORK=$(mktemp -d)
trap 'rm -rf "$WORK"' EXIT
mkdir "$WORK/classes" "$WORK/dex"
TEST="$ROOT/tools/testing"
JAVA="$ROOT/apps/BMms/java/com/android/mms"
javac -nowarn -source 8 -target 8 -cp "$ANDROID_JAR" -d "$WORK/classes" \
    "$JAVA/transaction/WaveSpam.java" "$JAVA/ui/WaveSpamUi.java" "$TEST/SmsInject.java" "$TEST/spam/"*.java
"$BT/d8" --min-api 27 --lib "$ANDROID_JAR" --output "$WORK/dex" $(find "$WORK/classes" -name '*.class')
"$BT/aapt" package -f -M "$TEST/spam/AndroidManifest.xml" -I "$ANDROID_JAR" -F "$WORK/unsigned.apk"
(cd "$WORK/dex" && zip -q "$WORK/unsigned.apk" classes.dex)
"$BT/zipalign" -f 4 "$WORK/unsigned.apk" "$WORK/aligned.apk"
"$BT/apksigner" sign --ks "$ROOT/../../signing/debug.keystore" --ks-pass pass:android --key-pass pass:android \
    --out "$WORK/fixture.apk" "$WORK/aligned.apk"
"${ADB[@]}" install -r "$WORK/fixture.apk"
"${ADB[@]}" shell pm clear com.wave.spamtest
result=$("${ADB[@]}" shell am instrument -w -r -e mode "${1:-regression}" \
    com.wave.spamtest/com.android.mms.transaction.SpamCheck)
printf '%s\n' "$result"
grep -qx 'INSTRUMENTATION_CODE: -1' <<<"$result"
