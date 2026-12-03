#!/bin/bash

PERCENTAGE=$(pmset -g batt | grep -o '[0-9]*%' | tr -d '%')
CHARGING=$(pmset -g batt | grep -c 'AC Power')

if [ "$CHARGING" -gt 0 ]; then
    ICON="󰂄"
elif [ "$PERCENTAGE" -ge 80 ]; then
    ICON="󰁹"
elif [ "$PERCENTAGE" -ge 60 ]; then
    ICON="󰂁"
elif [ "$PERCENTAGE" -ge 40 ]; then
    ICON="󰁿"
elif [ "$PERCENTAGE" -ge 20 ]; then
    ICON="󰁼"
else
    ICON="󰁺"
fi

sketchybar --set "$NAME" icon="$ICON" label="${PERCENTAGE}"
