#!/bin/sh

# Discover the laptop battery without assuming its name is BAT0 or BAT1.
# Ignore peripheral batteries, such as wireless mice.
root=${1:-/sys/class/power_supply}
for device in "$root"/*; do
  [ -r "$device/type" ] && [ -r "$device/capacity" ] || continue
  [ "$(cat "$device/type")" = Battery ] || continue
  if [ -r "$device/scope" ] && [ "$(cat "$device/scope")" = Device ]; then
    continue
  fi
  if [ -r "$device/present" ] && [ "$(cat "$device/present")" = 0 ]; then
    continue
  fi
  capacity=$(cat "$device/capacity") || continue
  status=$(cat "$device/status" 2>/dev/null) || status=Unknown
  jq -cn --argjson capacity "$capacity" --arg status "$status" \
    '{present: true, capacity: ([([$capacity, 0] | max), 100] | min), status: $status}'
  exit
done

printf '%s\n' '{"present":false,"capacity":0,"status":"Unknown"}'
