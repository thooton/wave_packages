#!/usr/bin/env bash
source "$(dirname "$0")/lib/env.sh"
source "$SHARED/admit.sh"
admit
Z="$ROOT/build/zip"; rm -rf "$Z"; mkdir -p "$Z/META-INF/com/google/android"
install -m 0755 "$SHARED/magisk/update-binary" "$Z/META-INF/com/google/android/"
cp "$SHARED/magisk/updater-script" "$Z/META-INF/com/google/android/"
cp -r "$ROOT/out/system" "$Z/"
cp "$ROOT/module/"{module.prop,service.sh} "$Z/"
# Use the same single firmware allowlist for the Wave catalog and manual
# installs, before Magisk mounts an APK from a different firmware build.
python3 "$ROOT/tools/customize.py" "$ROOT/wave/package.json" > "$Z/customize.sh"
ver=$(sed -n 's/^version=//p' "$Z/module.prop")
[[ $ver =~ ^[0-9]+\.[0-9]+\.[0-9]+$ && $(sed -n 's/^id=//p' "$Z/module.prop") == "$MODULE_ID" ]]
out="$ROOT/out/${MODULE_ID//_/-}-$ver.zip"; rm -f "$out"
(cd "$Z" && zip -qr -X "$out" .)
printf 'Packaged %s\n' "$out"
