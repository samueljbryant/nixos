#!/usr/bin/env bash

# waybar -c ~/.config/waybar/config.jsonc -s ~/.config/waybar/style.css >/dev/null 2>&1 &
wbg ~/.config/mango/backgrounds/dark/ito_town.png 2>&1 &
# wbg -s ~/.config/mango/backgrounds/light/green.jpg 2>&1 &
mangobar -c ~/.config/mangobar/config.jsonc -s ~/.config/mangobar/style.css 2>&1 &
# swaybg -c 272b2e 2>&1 & 
# swaybg -i ~/.config/mango/backgrounds/ito_town.png 2>&1 &
# Help resolve race conditions with monitors
(sleep 2 && mmsg dispatch reload_config) &
