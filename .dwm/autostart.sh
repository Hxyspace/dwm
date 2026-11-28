#!/bin/bash

script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd) || exit 1

# Load machine settings before launching any child processes.
if [ -r "$script_dir/local.sh" ]; then
    . "$script_dir/local.sh"
fi
export DWM_WALLPAPER_DIR DWM_DISABLE_TOUCHPAD

"$script_dir/auto/changeBg.sh" &
"$script_dir/auto/dwm-status.sh" &

picom -b
fcitx &

"$script_dir/auto/autostart_wait.sh" &
