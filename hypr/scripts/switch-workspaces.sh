#!/bin/bash
# Switch 2 monitors to a workspace group
# Group 1: DP-1=1, DP-2=2
# Group 2: DP-1=3, DP-2=4
# Group 3: DP-1=5, DP-2=6

INDEX=$1
case $INDEX in
1)
  LEFT=1
  RIGHT=2
  ;;
2)
  LEFT=3
  RIGHT=4
  ;;
3)
  LEFT=5
  RIGHT=6
  ;;
*) exit 1 ;;
esac

hyprctl dispatch focusmonitor DP-1 && hyprctl dispatch workspace $LEFT
hyprctl dispatch focusmonitor DP-2 && hyprctl dispatch workspace $RIGHT

# Signal Waybar to update
pkill -USR2 waybar
