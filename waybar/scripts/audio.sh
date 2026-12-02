#!/usr/bin/env bash
raw=$(pactl get-sink-volume @DEFAULT_SINK@ | head -1)
vol=$(echo "$raw" | grep -oP '\d+(?=%)' | head -1)
mute_raw=$(pactl get-sink-mute @DEFAULT_SINK@)
mute=$(echo "$mute_raw" | grep -q "yes" && echo 1 || echo 0)
level=$((vol / 20))
[ "$level" -gt 5 ] && level=5
frames=("▁▂▃▄▅" "▂▃▄▅▆" "▃▄▅▆▇" "▄▅▆▇█")
frame=${frames[$((RANDOM % ${#frames[@]}))]}
bars=""
for i in {1..5}; do
  if [ "$i" -le "$level" ]; then
    bars+="${frame:$((i - 1)):1}"
  else
    bars+="▯"
  fi
done
icon="󰕾"
[ "$mute" -eq 1 ] && icon="󰖁"
active_dev=$(pactl list sinks | grep -A1 "Name: $(pactl get-default-sink)" | grep "Description" | cut -d= -f2 | tr -d '"' | xargs)
printf '{"text":"%s %d%% %s","class":"vol-%d","tooltip":"%s"}\n' \
  "$icon" "$vol" "$bars" "$level" "$active_dev"
