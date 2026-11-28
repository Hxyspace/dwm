#!/bin/bash

# Use pipewire/pulse (default sink, analog or HDMI); fall back to alsa when pactl is missing
if command -v pactl >/dev/null 2>&1; then
    # Cap at 100%: anything above is software amplification and distorts
    vol=$(pactl get-sink-volume @DEFAULT_SINK@ | grep -o '[0-9]*%' | head -n1 | tr -d %)
    [ -n "$vol" ] || vol=100
    vol=$((vol + 5)); [ "$vol" -gt 100 ] && vol=100
    pactl set-sink-volume @DEFAULT_SINK@ "${vol}%"
    pactl set-sink-mute @DEFAULT_SINK@ 0
else
    amixer -qM set Master 5%+ unmute
fi
