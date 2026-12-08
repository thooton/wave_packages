ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
source "$ROOT/../tools/env.sh"
APP=BorqsGallery
MODULE_ID=gallery_improved
all_apps() { printf '%s\n' "$APP"; }
stock_apk() { printf '%s/gallery/%s.apk\n' "$FIRMWARE" "$1"; }
