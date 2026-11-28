#!/bin/bash

wallpaper_dir=${DWM_WALLPAPER_DIR:-"$HOME/picture/background"}
[ -d "$wallpaper_dir" ] && command -v feh >/dev/null 2>&1 || exit 0
feh --no-fehbg --bg-fill --randomize "$wallpaper_dir"
