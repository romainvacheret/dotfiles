#!/bin/sh

# Read the active XKB group, then listen for changes (including layout variants).
# setxkbmap -query alone lists configured layouts, not the active group.
while :; do
  xkb-switch -p
  xkb-switch -W
  sleep 1
done | jq --unbuffered -Rc 'select(length > 0) | {label: (split("(")[0] | ascii_upcase), name: .}'
