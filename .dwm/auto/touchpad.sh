#!/bin/bash

command -v xinput >/dev/null 2>&1 || exit 0
devices=$(xinput list --short 2>/dev/null) || exit 0
while IFS= read -r id; do
    xinput --set-prop "$id" 'Device Enabled' 0
done < <(awk 'tolower($0) ~ /touchpad/ && match($0, /id=[0-9]+/) {
    print substr($0, RSTART + 3, RLENGTH - 3)
}' <<< "$devices")
