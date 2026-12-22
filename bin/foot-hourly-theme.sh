#!/usr/bin/env bash
idx=$(( $(date +%-H) % 4 ))
cp "$HOME/.config/foot/themes/$idx.ini" "$HOME/.config/foot/current-theme.ini"
pkill -USR1 foot 2>/dev/null || true
