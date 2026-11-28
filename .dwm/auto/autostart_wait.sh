#!/bin/bash

sleep 10

if command -v oneko >/dev/null 2>&1; then
    oneko &
fi

if [ "${DWM_DISABLE_TOUCHPAD:-0}" = 1 ]; then
    "$(dirname -- "$0")/touchpad.sh"
fi
