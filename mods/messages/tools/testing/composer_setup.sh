#!/usr/bin/env bash
# tools/testing/composer_setup.sh seed <address> <messages> <draftChars> | clean <address>
# Test data for composer_typing.py (docs/fixes/performance/composer-typing.md): a synthetic conversation of
# <messages> SMS with an SMS draft of <draftChars> characters (0 = no draft); prints THREAD <id>.
# clean deletes that conversation (and its draft). Needs push.sh first and root. Synthetic text only.
set -euo pipefail
cmd=${1:?usage: composer_setup.sh seed ADDR N DRAFT | clean ADDR}; addr=${2:?address}
[[ $addr =~ ^\+1555[0-9]+$ ]] || { echo "use a +1555 test number" >&2; exit 2; }
root() {  # run a device shell script as root
    local f; f=$(mktemp); cat > "$f"; adb push "$f" /data/local/tmp/composer_setup.sh >/dev/null; rm -f "$f"
    adb shell su -c "'sh /data/local/tmp/composer_setup.sh; rm -f /data/local/tmp/composer_setup.sh'" | tr -d '\r'
}
thread() {
    # sort -u, not head: head closing the pipe early fails it under pipefail (large threads)
    { root <<EOF | sed -n 's/.*thread_id=\([0-9]*\).*/\1/p' | sort -u
content query --uri content://sms --projection thread_id --where "address='$addr'"
EOF
    } || true
}
case $cmd in
seed)
    n=${3:?messages}; draft=${4:-0}
    adb shell appops set com.android.shell WRITE_SMS allow
    adb shell "CLASSPATH=/data/local/tmp/smsinject.dex app_process /system/bin ComposerSeed $addr $n" | tr -d '\r'
    t=$(thread)
    if (( draft > 0 )); then
        body=$(python3 -c 'import sys
w="draft words for typing tests on the keypad phone".split()
s=""; i=0
while len(s) < int(sys.argv[1]): s += w[i % len(w)] + " "; i += 1
print(s[:int(sys.argv[1])])' "$draft")
        adb shell "content insert --uri content://sms/draft --bind thread_id:l:$t --bind address:s:$addr --bind body:s:'$body' --bind type:i:3"
    fi
    adb shell appops set com.android.shell WRITE_SMS default
    echo "THREAD $t" ;;
clean)
    # as shell with WRITE_SMS allowed: the provider silently ignores writes from root (app op)
    adb shell appops set com.android.shell WRITE_SMS allow
    for i in 1 2 3; do
        t=$(thread)
        [[ -n $t ]] || break
        adb shell content delete --uri content://mms-sms/conversations/$t
        echo "deleted thread $t"
    done
    adb shell appops set com.android.shell WRITE_SMS default
    [[ -z $(thread) ]] || { echo "thread still present" >&2; exit 1; } ;;
esac
