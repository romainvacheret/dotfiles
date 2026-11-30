#!/bin/sh

export LC_ALL=C

# Query the default devices so switching headphones or microphones is reflected.
volume=$(pactl get-sink-volume @DEFAULT_SINK@) || exit 1
muted=$(pactl get-sink-mute @DEFAULT_SINK@) || exit 1
mic=$(pactl get-source-volume @DEFAULT_SOURCE@) || exit 1
mic_muted=$(pactl get-source-mute @DEFAULT_SOURCE@) || exit 1

jq -cn --arg volume "$volume" --arg muted "$muted" \
  --arg mic "$mic" --arg mic_muted "$mic_muted" '
  def percent: capture("(?<value>[0-9]+)%").value | tonumber;
  {volume: ($volume | percent), muted: ($muted | endswith("yes")),
   mic: ($mic | percent), mic_muted: ($mic_muted | endswith("yes"))}
'
