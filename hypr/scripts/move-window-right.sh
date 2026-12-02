#!/bin/bash

# Get the current workspace ID of the active window
current_ws=$(hyprctl activewindow -j | jq '.workspace.id')

# Increase the value by 1 if the current workspace is less than 6
if [ "$current_ws" -lt 6 ]; then
  next_ws=$((current_ws + 1))
  # Pass the proper Lua dispatcher object to hyprctl
  hyprctl dispatch "hl.dsp.window.move({ workspace = '$next_ws', silent = true })"
fi
