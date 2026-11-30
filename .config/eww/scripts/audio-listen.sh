#!/bin/sh

export LC_ALL=C
cd "$(dirname "$0")" || exit 1

# Refresh immediately on device, volume, mute, and default-device changes.
# Retry the subscription if the audio server restarts.
while :; do
  sh ./audio.sh
  pactl subscribe | while IFS= read -r event; do
    case "$event" in
      *" on sink "*|*" on source "*|*" on server "*)
        sh ./audio.sh
        ;;
    esac
  done
  sleep 1
done
