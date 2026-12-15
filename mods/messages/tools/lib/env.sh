ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
source "$ROOT/../tools/env.sh"
# Messages-specific stock inputs live under firmware/messages/ so adding an overlay APK
# does not invalidate every other mod's shared firmware fingerprint.
stock_apk() {
    local rel
    rel="$(system_path "$1")"
    if [ -f "$FIRMWARE/messages/$rel" ]; then
        printf '%s/%s\n' "$FIRMWARE/messages" "$rel"
    else
        printf '%s/%s\n' "$FIRMWARE" "$rel"
    fi
}
MODULE_ID=messages_improved
# Historical module id to remove during handover.
LEGACY_MODULE_IDS="messages_argon sms_orphan_fix xp3800_messaging"
