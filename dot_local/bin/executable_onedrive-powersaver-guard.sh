#!/bin/sh
# Pause onedrive.service while the system power profile is "power-saver",
# resume it when the profile changes back. Run as a systemd user service.

set -u

DEST=net.hadess.PowerProfiles
OBJ=/org/freedesktop/UPower/PowerProfiles
IFACE=org.freedesktop.UPower.PowerProfiles

profile() {
    busctl get-property --system "$DEST" "$OBJ" "$IFACE" ActiveProfile 2>/dev/null \
        | awk '{print $2}' | tr -d '"'
}

onedrive_enabled() {
    systemctl --user is-enabled --quiet onedrive.service
}

apply() {
    p="$(profile)"
    [ -n "$p" ] || return 0
    if [ "$p" = "power-saver" ]; then
        systemctl --user stop onedrive.service
    elif onedrive_enabled; then
        systemctl --user start onedrive.service
    fi
}

# React to the current profile, then follow live changes.
apply

dbus-monitor --system \
    "type='signal',path='$OBJ',interface='org.freedesktop.DBus.Properties',member='PropertiesChanged'" \
    | grep --line-buffered 'ActiveProfile' \
    | while read -r _; do apply; done
