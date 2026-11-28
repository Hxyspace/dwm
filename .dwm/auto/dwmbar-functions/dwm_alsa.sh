#!/bin/sh

# A dwm_bar function to show the volume of the default output.
# Joe Standring <git@joestandring.com>
# GNU GPLv3

# Dependencies: libpulse (pactl), falls back to alsa-utils

# Nerd font icons written as UTF-8 octal so editors cannot drop them:
# U+FCCC mute  U+F026 low  U+F027 medium  U+F028 high
ICON_MUTE=$(printf '\357\263\214')
ICON_LOW=$(printf '\357\200\246')
ICON_MED=$(printf '\357\200\247')
ICON_HIGH=$(printf '\357\200\250')

dwm_alsa () {
    if command -v pactl >/dev/null 2>&1; then
        VOL=$(pactl get-sink-volume @DEFAULT_SINK@ | grep -o '[0-9]*%' | head -n1 | tr -d %)
        MUTE=$(pactl get-sink-mute @DEFAULT_SINK@ | awk '{print $2}')
    else
        VOL=$(amixer get Master | tail -n1 | sed -r 's/.*\[(.*)%\].*/\1/')
        if amixer get Master | tail -n1 | grep -q '\[off\]'; then MUTE=yes; else MUTE=no; fi
    fi
    [ -n "$VOL" ] || VOL=0

    printf "%s" "$SEP1"
    if [ "$MUTE" = "yes" ]; then
        printf "%s %s%%" "$ICON_MUTE" "$VOL"
    elif [ "$VOL" -le 25 ]; then
        printf "%s %s%%" "$ICON_LOW" "$VOL"
    elif [ "$VOL" -le 50 ]; then
        printf "%s %s%%" "$ICON_MED" "$VOL"
    else
        printf "%s %s%%" "$ICON_HIGH" "$VOL"
    fi
    printf "%s\n" "$SEP2"
}
