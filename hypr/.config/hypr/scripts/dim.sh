#!/usr/bin/env bash

ACTION="$1"

COUNT=$(hyprctl monitors | awk "/^Monitor / {print $2}" | grep -cv "eDP")

if [ "$ACTION" = "dim" ]; then
    if [ "$COUNT" -eq 0 ]; then
        brightnessctl -s set 1
        brightnessctl -sd rgb:kbd_backlight set 0
    else
        hyprctl hyprsunset gamma 30
    fi
elif [ "$ACTION" = "restore" ]; then
    if [ "$COUNT" -eq 0 ]; then
        brightnessctl -r
        brightnessctl -rd rgb:kbd_backlight
    else
        hyprctl hyprsunset reset
    fi
fi
