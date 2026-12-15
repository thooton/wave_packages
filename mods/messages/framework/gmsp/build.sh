#!/usr/bin/env bash
# Build the privacy-preserving GmsCompatShim services.jar reproducibly from stock
# mods/firmware/messages/framework/services-stock.jar + framework/gmsp/java/GmsCompatShim.java.
set -euo pipefail
GMSP_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$GMSP_DIR/../../tools/lib/env.sh"

STOCK_JAR="$FIRMWARE/messages/framework/services-stock.jar"
SHA_FILE="$FIRMWARE/messages/framework-inputs.sha256"
OUT_DIR="$ROOT/build/framework"

[ -r "$STOCK_JAR" ] || { echo "Missing $STOCK_JAR" >&2; exit 1; }

# Verify pinned stock services-stock.jar digest.
(cd "$FIRMWARE/messages" && sha256sum -c "$SHA_FILE" >/dev/null)

rm -rf "$OUT_DIR"
mkdir -p "$OUT_DIR/stubs" "$OUT_DIR/classes" "$OUT_DIR/d8"

# 1. Compile GmsCompatShim.java -> dex -> smali (Java is the audited single source of truth).
javac -nowarn -source 8 -target 8 -cp "$ANDROID_JAR" -d "$OUT_DIR/stubs" \
    $(find "$GMSP_DIR/stubs" -name '*.java')
javac -nowarn -source 8 -target 8 -cp "$OUT_DIR/stubs:$ANDROID_JAR" -d "$OUT_DIR/classes" \
    $(find "$GMSP_DIR/java" -name '*.java')
"$BT/d8" --release --min-api "$MIN_API" --lib "$ANDROID_JAR" --classpath "$OUT_DIR/stubs" \
    --output "$OUT_DIR/d8" $(find "$OUT_DIR/classes" -name '*.class')
python3 - "$OUT_DIR/d8/classes.dex" "$OUT_DIR/shim_dex.jar" <<'PY'
import sys, zipfile
with zipfile.ZipFile(sys.argv[2], "w", compression=zipfile.ZIP_STORED) as z:
    z.write(sys.argv[1], "classes.dex")
PY
apktool d -r -f -q -o "$OUT_DIR/shim_apk" "$OUT_DIR/shim_dex.jar"

# 2. Disassemble stock services-stock.jar, inject GmsCompatShim, and apply anchor-checked hooks.
apktool d -r -f -q -o "$OUT_DIR/work" "$STOCK_JAR"
cp "$OUT_DIR/shim_apk/smali/com/android/server/pm/GmsCompatShim.smali" \
    "$OUT_DIR/work/smali/com/android/server/pm/GmsCompatShim.smali"
python3 "$GMSP_DIR/patch_services.py" "$OUT_DIR/work/smali"

# 3. Reassemble and pack services.jar preserving stock META-INF.
apktool b -q -o "$OUT_DIR/built.jar" "$OUT_DIR/work"
python3 - "$STOCK_JAR" "$OUT_DIR/built.jar" "$OUT_DIR/services.jar" <<'PY'
import sys, zipfile
stock_jar, built_jar, out_jar = sys.argv[1:4]
with zipfile.ZipFile(stock_jar, "r") as zstock, zipfile.ZipFile(built_jar, "r") as zbuilt, zipfile.ZipFile(out_jar, "w", compression=zipfile.ZIP_DEFLATED, compresslevel=9) as zout:
    for info in zstock.infolist():
        if info.filename.startswith("META-INF/"):
            zi = zipfile.ZipInfo(info.filename, date_time=(2009, 1, 1, 0, 0, 0))
            zi.compress_type = zipfile.ZIP_DEFLATED
            zout.writestr(zi, zstock.read(info.filename))
    zi = zipfile.ZipInfo("classes.dex", date_time=(2009, 1, 1, 0, 0, 0))
    zi.compress_type = zipfile.ZIP_DEFLATED
    zout.writestr(zi, zbuilt.read("classes.dex"))
PY

echo "GmsCompatShim: built $OUT_DIR/services.jar ($(wc -c < "$OUT_DIR/services.jar") bytes)"
