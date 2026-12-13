#!/bin/bash

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title External Display as Main
# @raycast.mode silent

# Optional parameters:
# @raycast.icon 🖥️
# @raycast.packageName Display
# @raycast.description Make the external monitor the main display and mirror the MacBook screen to it

DISPLAYPLACER=/opt/homebrew/bin/displayplacer
PREFERRED_RES="3440x1440"

if [ ! -x "$DISPLAYPLACER" ]; then
  echo "displayplacer not found (brew install displayplacer)"
  exit 1
fi

list=$("$DISPLAYPLACER" list)

screen_id() {
  # $1 = "builtin" or "external"
  echo "$list" | awk -v want="$1" '
    /^Persistent screen id:/ { id = $4 }
    /^Type:/ {
      builtin = ($0 ~ /built in/)
      if ((want == "builtin" && builtin) || (want == "external" && !builtin)) { print id; exit }
    }'
}

builtin_id=$(screen_id builtin)
external_id=$(screen_id external)

if [ -z "$external_id" ]; then
  echo "No external display connected"
  exit 1
fi

external_block=$(echo "$list" | awk -v id="$external_id" '
  /^Persistent screen id:/ { show = ($4 == id) }
  show')

mode=$(echo "$external_block" | grep -m1 -oE "res:${PREFERRED_RES} hz:60 color_depth:[0-9]+( scaling:(on|off))?")
if [ -z "$mode" ]; then
  mode=$(echo "$external_block" | grep -m1 -- "<-- current mode" | sed -E 's/^ *mode [0-9]+: //; s/ *<-- current mode//')
fi
case "$mode" in *scaling:*) ;; *) mode="$mode scaling:off" ;; esac

ids="$external_id"
[ -n "$builtin_id" ] && ids="$external_id+$builtin_id"

if output=$("$DISPLAYPLACER" "id:$ids $mode enabled:true origin:(0,0) degree:0" 2>&1); then
  echo "External display is now main"
else
  echo "displayplacer failed: $output"
  exit 1
fi
