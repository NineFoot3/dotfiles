#!/bin/bash

VOLUME=$(osascript -e 'output volume of (get volume settings)')
MUTED=$(osascript -e 'output muted of (get volume settings)')

if [ "$MUTED" = "true" ] || [ "$VOLUME" -eq 0 ]; then
    ICON="󰝟"
    sketchybar --set "$NAME" icon="$ICON" label.drawing=off
elif [ "$VOLUME" -ge 70 ]; then
    ICON="󰕾"
    sketchybar --set "$NAME" icon="$ICON" label.drawing=on label="${VOLUME}%"
elif [ "$VOLUME" -ge 30 ]; then
    ICON="󰖀"
    sketchybar --set "$NAME" icon="$ICON" label.drawing=on label="${VOLUME}%"
else
    ICON="󰕿"
    sketchybar --set "$NAME" icon="$ICON" label.drawing=on label="${VOLUME}%"
fi
