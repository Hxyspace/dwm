#!/bin/bash

# Use pipewire/pulse (default sink, analog or HDMI); fall back to alsa when pactl is missing
if command -v pactl >/dev/null 2>&1; then
    pactl set-sink-mute @DEFAULT_SINK@ toggle
else
    amixer -q set Master toggle
fi
