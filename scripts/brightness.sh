#!/bin/bash
# Mijenja svjetlinu i prikazuje obavijest s trakom napretka (dunst)

case "$1" in
    up)   brightnessctl -q set +10% ;;
    down) brightnessctl -q set 10%- ;;
esac

cur=$(brightnessctl -m | cut -d, -f4 | tr -d '%')

notify-send -a "brightness" -u low \
    -h string:x-dunst-stack-tag:brightness \
    -h int:value:"$cur" \
    -i display-brightness-symbolic \
    "Svjetlina: ${cur}%"