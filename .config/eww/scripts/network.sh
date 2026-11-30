#!/bin/sh

export LC_ALL=C

disconnected() {
  printf '%s\n' '{"kind":"disconnected","name":"Disconnected","device":""}'
}

# Query only physical Wi-Fi/Ethernet connections; ignore Docker bridges and VPNs.
devices=$(nmcli --terse --fields DEVICE,TYPE,STATE device status) || {
  disconnected
  exit
}
connected=$(printf '%s\n' "$devices" | jq -Rsc '
  split("\n") | map(split(":")) |
  map(select(.[2] == "connected" and (.[1] == "wifi" or .[1] == "ethernet")))')

# Prefer the routed interface when both Wi-Fi and Ethernet are connected.
# route get performs a local routing lookup; it sends no network request.
route=$(ip -json route get 1.1.1.1 2>/dev/null | jq -r '.[0].dev // empty')
device=$(printf '%s\n' "$connected" | jq -r --arg route "$route" '
  (map(select(.[0] == $route)) + map(select(.[1] == "ethernet")) + .) |
  first | .[0] // empty')
if [ -z "$device" ]; then
  disconnected
  exit
fi

kind=$(printf '%s\n' "$connected" | jq -r --arg device "$device" \
  '.[] | select(.[0] == $device) | .[1]')
name=$(nmcli --terse --escape no --get-values GENERAL.CONNECTION device show "$device") || name="$device"
jq -cn --arg kind "$kind" --arg name "$name" --arg device "$device" \
  '{kind: $kind, name: $name, device: $device}'
