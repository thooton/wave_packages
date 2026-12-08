#!/usr/bin/env bash
source "$(dirname "$0")/lib/env.sh"
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
apktool d -q -r "$(stock_apk "$APP")" -o "$T/stock"
GALLERY_STOCK_SMALI="$T/stock" python3 -m unittest discover -s "$ROOT/tools" -p 'test_*.py' \
    --verbose
