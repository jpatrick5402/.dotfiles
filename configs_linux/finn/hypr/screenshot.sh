#!/bin/sh
# Region screenshot without hyprpicker freeze: the freeze layer was
# SIGBUS-crashing hyprpicker and taking Hyprland down with it
# (2026-12-28). slurp + grim alone is stable.
tmp=$(mktemp /tmp/shot-XXXXXX.png)
trap 'rm -f "$tmp"' EXIT
geom=$(slurp) || exit 1
[ -n "$geom" ] || exit 1
grim -g "$geom" "$tmp" || exit 1
if [ "$1" = "edit" ]; then
    swappy -f "$tmp"
else
    wl-copy --type image/png < "$tmp"
fi
