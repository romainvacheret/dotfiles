#!/bin/sh

# Explicit actions only; never evaluate a command supplied by the widget.
case "${1:-}" in
  lock) loginctl lock-session ;;
  suspend) systemctl suspend ;;
  logout) i3-msg exit ;;
  restart) systemctl reboot ;;
  shutdown) systemctl poweroff ;;
  *) printf '%s\n' 'Unknown power action' >&2; exit 1 ;;
esac
