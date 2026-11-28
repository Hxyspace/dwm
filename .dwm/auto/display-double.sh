#!/bin/bash
#多屏幕设置 并设置壁纸(副屏为竖屏)
#xrandr --auto --output eDP1 --pos 0x0 --primary --output HDMI1 --right-of eDP1 --rotate right
xrandr --output HDMI1 --auto --scale 0.75 --right-of eDP1 --rotate right
tdir=${DWM_WALLPAPER_DIR:-"$HOME/picture/background"}
vdir="$HOME/picture/bg_ver"
twallpaper=$(ls -- "$tdir" | shuf -n 1)
vwallpaper=$(ls -- "$vdir" | shuf -n 1)
feh --no-fehbg --bg-fill "$tdir/$twallpaper" "$vdir/$vwallpaper"
