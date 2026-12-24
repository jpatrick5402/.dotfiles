#!/bin/sh
# Freeze-frame screenshot: hyprpicker freezes the displays, slurp selects
# on the frozen frame, grim captures it. Fast content can't escape.
hyprpicker -r -z -q &
picker=$!
sleep 0.2
geom=$(slurp)
if [ -z "$geom" ]; then
    kill "$picker" 2>/dev/null
    exit 1
fi
if [ "$1" = "edit" ]; then
    grim -g "$geom" - | magick - -shave 1x1 PNG:- | swappy -f -
else
    grim -g "$geom" - | magick - -shave 1x1 PNG:- | wl-copy --type image/png
fi
kill "$picker" 2>/dev/null
