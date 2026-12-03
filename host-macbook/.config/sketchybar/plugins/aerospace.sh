#!/opt/homebrew/bin/bash

FOCUSED=$(aerospace list-workspaces --focused)

sketchybar --set workspace_num label="$FOCUSED"

mapfile -t APP_ARRAY < <(aerospace list-windows --workspace "$FOCUSED" --format '%{app-name}' 2>/dev/null | sort -u)

COUNT=${#APP_ARRAY[@]}
if [ "$COUNT" -eq 0 ]; then
    APPS=""
elif [ "$COUNT" -eq 1 ]; then
    APPS="${APP_ARRAY[0]}"
elif [ "$COUNT" -eq 2 ]; then
    APPS="${APP_ARRAY[0]} and ${APP_ARRAY[1]}"
else
    LAST="${APP_ARRAY[$((COUNT-1))]}"
    REST=("${APP_ARRAY[@]:0:$((COUNT-1))}")
    APPS=$(printf '%s, ' "${REST[@]}")
    APPS="${APPS%, }, and ${LAST}"
fi

sketchybar --set workspace_apps label="$APPS"
