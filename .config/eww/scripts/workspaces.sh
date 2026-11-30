#!/bin/sh

# Emit the focused workspace at startup and whenever i3 changes workspaces.
# Reconnect after an i3 restart or a temporarily unavailable IPC socket.
focused_workspace() {
  i3-msg -t get_workspaces | jq -r '.[] | select(.focused) | .num'
}

while :; do
  focused_workspace
  i3-msg -t subscribe -m '["workspace"]' | while IFS= read -r event; do
    focused_workspace
  done
  sleep 1
done
