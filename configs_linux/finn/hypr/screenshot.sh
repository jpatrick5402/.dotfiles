#!/bin/sh
# Freeze-frame screenshot: hyprpicker freezes the displays, slurp selects
# on the frozen frame, grim captures it. Fast content can't escape.
tmp=$(mktemp /tmp/shot-XXXXXX.png)
trap 'rm -f "$tmp"' EXIT
hyprpicker -r -z -q &
picker=$!
sleep 0.2
geom=$(slurp)
if [ -z "$geom" ]; then
    kill -9 "$picker" 2>/dev/null
    exit 1
fi
grim -g "$geom" "$tmp"
kill -9 "$picker" 2>/dev/null
wait "$picker" 2>/dev/null
if [ "$1" = "edit" ]; then
    magick "$tmp" -shave 1x1 PNG:- | swappy -f -
else
    magick "$tmp" -shave 1x1 PNG:- | wl-copy --type image/png
fi
