#!/bin/bash

MONTH=$(date '+%B')
DAY=$(date '+%d' | sed 's/^0//')
HOUR=$(date '+%I' | sed 's/^0//')
MINUTE=$(date '+%M')
AMPM=$(date '+%p' | tr '[:upper:]' '[:lower:]')

case $DAY in
  1|21|31) SUFFIX="st" ;;
  2|22)    SUFFIX="nd" ;;
  3|23)    SUFFIX="rd" ;;
  *)       SUFFIX="th" ;;
esac

sketchybar --set "$NAME" label="${MONTH} ${DAY}${SUFFIX}  ${HOUR}:${MINUTE}${AMPM}"
