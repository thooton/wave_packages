#!/bin/bash
# tools/testing/scroll_fixture.sh create|check|delete [address] [count] [seed]
# The synthetic long conversation for tools/testing/scroll_bench.py (ScrollFixture.java):
# create pushes the helpers, allows shell SMS writes, creates <count> (default 400) messages with
# <address> (default +15558886006; every 9th a text MMS, every 40th a photo MMS), and resets the app op; delete removes the
# thread only when every message in it is a fixture message. Prints the thread id.
set -euo pipefail
cd "$(dirname "$0")/../.."
cmd=${1:?usage: scroll_fixture.sh create|check|delete [address] [count] [seed]}
addr=${2:-+15558886006}
count=${3:-400}
seed=${4:-6}
# As root: the shell uid has no READ_SMS on this phone. App ops check uid 0 as package "root",
# whose WRITE_SMS is ignored by default, so allow it for the run and reset it on exit.
run() { adb shell su -c "'CLASSPATH=/data/local/tmp/smsinject.dex app_process /system/bin ScrollFixture $*'"; }
adb shell appops set root WRITE_SMS allow
trap 'adb shell appops set root WRITE_SMS default; adb shell rm -f /data/local/tmp/scroll_photo.jpg' EXIT
case $cmd in
  create)
    tools/testing/push.sh
    jpeg=build/testing/scroll_photo.jpg
    python3 - "$jpeg" <<'EOF'
import sys
from PIL import Image, ImageDraw
im = Image.new('RGB', (640, 480), (40, 90, 160))
d = ImageDraw.Draw(im)
for i in range(0, 640, 40): d.rectangle([i, (i * 3) % 480, i + 30, (i * 3) % 480 + 60], fill=(200, 120 + i % 100, 40))
im.save(sys.argv[1], quality=85)
EOF
    adb push "$jpeg" /data/local/tmp/scroll_photo.jpg >/dev/null
    adb shell chmod 644 /data/local/tmp/scroll_photo.jpg
    run create "$addr" "$count" "$seed" /data/local/tmp/scroll_photo.jpg
    run check "$addr" ;;
  check) run check "$addr" ;;
  delete) run delete "$addr" ;;
  *) echo "unknown command $cmd"; exit 2 ;;
esac
