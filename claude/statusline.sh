#!/bin/bash
# Minimal one-line Claude Code statusLine: folder · model · mode · context bar · 5h usage %
input=$(cat)
cwd=$(echo "$input" | jq -r '.workspace.current_dir // .cwd')
model=$(echo "$input" | jq -r '.model.display_name // empty')
tp=$(echo "$input" | jq -r '.transcript_path // empty')
ctx=$(echo "$input" | jq -r '.context_window.used_percentage // empty')
five=$(echo "$input" | jq -r '.rate_limits.five_hour.used_percentage // empty')

# directory: just the current folder
p="${cwd##*/}"; [ -z "$p" ] && p="/"

# permission mode: last one recorded in the transcript (default mode is hidden)
mode=""
if [ -n "$tp" ] && [ -f "$tp" ]; then
  mode=$(tail -c 200000 "$tp" | grep -o '"permissionMode":"[A-Za-z]*"' | tail -1 | cut -d'"' -f4)
fi
case "$mode" in
  auto) mode="⏵⏵" ;;
  plan) mode="⏸" ;;
  acceptEdits) mode="✎" ;;
  bypassPermissions) mode="!" ;;
  *) mode="" ;;
esac

DIM=$'\e[2m'; RST=$'\e[0m'

color() {
  if [ "$1" -ge 80 ]; then printf '\e[31m'; elif [ "$1" -ge 50 ]; then printf '\e[33m'; else printf '\e[32m'; fi
}
# 8-cell bar: filled part colored, rest dim
bar() {
  local v=$1 w=8 f i on="" off=""
  f=$(( (v * w + 50) / 100 )); [ "$f" -gt "$w" ] && f=$w
  for ((i=0;i<f;i++)); do on+="━"; done
  for ((i=f;i<w;i++)); do off+="─"; done
  printf '%s%s%s%s%s' "$(color "$v")" "$on" $'\e[2m' "$off" "$RST"
}

sep=" ${DIM}·${RST} "
out="${p}"
[ -n "$model" ] && out+="${sep}${model}"
[ -n "$mode" ] && out+="${sep}${mode}"
if [ -n "$ctx" ]; then c=$(printf '%.0f' "$ctx"); out+="${sep}c $(bar "$c") $(color "$c")${c}%${RST}"; fi
if [ -n "$five" ]; then u=$(printf '%.0f' "$five"); out+="${sep}$(bar "$u") $(color "$u")${u}%${RST}"; fi
printf '%s' "$out"
