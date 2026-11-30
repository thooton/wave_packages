# Run by Magisk with a validated iface, IPv4 address, prefix and port.
# Legacy adbd binds a wildcard socket. Guard both IP families BEFORE starting it.
chain=WAVE_WIFI_ADB
hex_port=$(printf '%04X' "$port")
made4=0 made6=0 attached4=0 attached6=0 changed=0

v4() { /system/bin/iptables -w 2 "$@"; }
v6() { /system/bin/ip6tables -w 2 "$@"; }
fail() { echo "WIFI_ADB:error:$*"; exit 1; }

listening() {
    for table in /proc/net/tcp /proc/net/tcp6; do
        [ -r "$table" ] || return 2
        while read -r slot local remote state rest; do
            if [ "${local##*:}" = "$hex_port" ] && [ "$state" = 0A ]; then return 0; fi
        done < "$table" || return 2
    done
    return 1
}
not_listening() { listening; [ "$?" = 1 ]; }
usb_ready() {
    [ "$(settings get global adb_enabled)" = 1 ] && [ -e /dev/usb-ffs/adb/ep0 ] || return 1
    case ",$(getprop sys.usb.config)," in *,adb,*) return 0 ;; *) return 1 ;; esac
}
stopped() { [ "$(getprop init.svc.adbd)" = stopped ]; }
stop_adbd() { setprop ctl.stop adbd && wait_for stopped; }
wait_for() {
    n=0
    until "$@"; do
        [ "$n" -lt 20 ] || return 1
        n=$((n + 1))
        sleep 0.2
    done
}

cleanup() {
    result=$?
    trap - EXIT
    trap '' HUP INT TERM
    if [ "$changed" = 1 ]; then
        # Deny new packets while adbd and its existing connections are stopped.
        v4 -I "$chain" 1 -j DROP
        setprop service.adb.tcp.port "$original" && stop_adbd && wait_for not_listening || {
            echo 'WIFI_ADB:error:Could not close adbd. Reboot the phone before using ADB again.'
            exit 1  # Leave the firewall guards installed.
        }
        if usb_ready; then setprop ctl.start adbd; fi
    fi
    dirty=0
    if [ "$attached4" = 1 ]; then v4 -D INPUT -p tcp --dport "$port" -j "$chain" || dirty=1; fi
    if [ "$attached6" = 1 ]; then v6 -D INPUT -p tcp --dport "$port" -j "$chain" || dirty=1; fi
    if [ "$made4" = 1 ]; then v4 -F "$chain" && v4 -X "$chain" || dirty=1; fi
    if [ "$made6" = 1 ]; then v6 -F "$chain" && v6 -X "$chain" || dirty=1; fi
    if [ "$dirty" = 1 ]; then
        echo 'WIFI_ADB:error:Could not remove the firewall guard. Reboot before trying again.'
        result=1
    fi
    exit "$result"
}

[ "$(id -u)" = 0 ] || fail 'Magisk root access is required.'
# App death also closes stdout. A broken status pipe must not interrupt cleanup.
trap '' PIPE
echo WIFI_ADB:wait
read -r action && [ "$action" = enable ] || exit 0
[ "$(getprop ro.adb.secure)" = 1 ] || fail 'ADB computer authorization is not enabled.'
[ "$(getprop service.adb.root)" != 1 ] || fail 'Switch ADB back to non-root mode first.'
usb_ready && [ "$(getprop init.svc.adbd)" = running ] || fail 'Enable USB debugging in Developer options first.'
original=$(getprop service.adb.tcp.port)
case "$original:$(getprop persist.adb.tcp.port)" in
    :|:0|:-1|0:|0:0|0:-1|-1:|-1:0|-1:-1) ;;
    *) fail 'Turn off existing TCP debugging first.' ;;
esac
not_listening || fail 'Port 5555 is already in use or could not be checked.'
trap cleanup EXIT
trap 'exit 1' HUP INT TERM

v4 -N "$chain" || fail 'Could not create the IPv4 firewall guard. Try rebooting.'
made4=1
v6 -N "$chain" || fail 'Could not create the IPv6 firewall guard. Try rebooting.'
made6=1
v4 -A "$chain" -i "$iface" -s "$ip/$prefix" -d "$ip" -j RETURN &&
    v4 -A "$chain" -j DROP && v6 -A "$chain" -j DROP || fail 'Could not restrict ADB to Wi-Fi.'
v6 -I INPUT 1 -p tcp --dport "$port" -j "$chain" || fail 'Could not activate the IPv6 firewall guard.'
attached6=1
v4 -I INPUT 1 -p tcp --dport "$port" -j "$chain" || fail 'Could not activate the IPv4 firewall guard.'
attached4=1

changed=1
stop_adbd && setprop service.adb.tcp.port "$port" && setprop ctl.start adbd && wait_for listening ||
    fail 'Could not start adbd on port 5555.'
echo WIFI_ADB:ready
# Keep the command pipe open for the whole session. Turn off on EOF, including app death.
read -r ignored || :
