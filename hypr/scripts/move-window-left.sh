#!/bin/bash

# Get the current workspace ID of the active window
current_ws=$(hyprctl activewindow -j | jq '.workspace.id')

# Decrease the value by 1 if the current workspace is greater than 1
if [ "$current_ws" -gt 1 ]; then
  prev_ws=$((current_ws - 1))
  # Pass the proper Lua dispatcher object to hyprctl
  hyprctl dispatch "hl.dsp.window.move({ workspace = '$prev_ws', silent = true })"
fi
