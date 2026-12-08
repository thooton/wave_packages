#!/usr/bin/env bash
# Rebuild only the Gallery dex. Never rebuild the signed manifest or resources.
source "$(dirname "$0")/lib/env.sh"
B="$ROOT/build/$APP"
rm -rf "$B"; mkdir -p "$B/dex"
(
    cd "$FIRMWARE/gallery"
    sha256sum -c stock.sha256
)
stock=$(stock_apk "$APP")
apktool d -q -r "$stock" -o "$B/decoded"
python3 "$ROOT/tools/patch_surface.py" "$B/decoded"
apktool b -q "$B/decoded" -o "$B/rebuilt.apk"
unzip -q "$B/rebuilt.apk" 'classes*.dex' -d "$B/dex"
python3 "$SHARED/splice_apk.py" "$stock" "$B/dex" "$B/spliced.apk"
"$BT/zipalign" -f -p 4 "$B/spliced.apk" "$B/$APP.apk"
python3 "$SHARED/verify_splice.py" "$stock" "$B/dex" "$B/$APP.apk"
"$BT/zipalign" -c -p 4 "$B/$APP.apk"
