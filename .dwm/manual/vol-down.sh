#!/bin/bash

# Use pipewire/pulse (default sink, analog or HDMI); fall back to alsa when pactl is missing
if command -v pactl >/dev/null 2>&1; then
    pactl set-sink-volume @DEFAULT_SINK@ -5%
    pactl set-sink-mute @DEFAULT_SINK@ 0
else
    amixer -qM set Master 5%- unmute
fi
