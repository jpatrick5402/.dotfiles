#!/bin/sh
# Toggle region screen recording with wf-recorder.
# First press: select a region with slurp and start recording.
# Second press: stop, save MP4, copy its path to the clipboard.
state_dir="${XDG_RUNTIME_DIR:-/tmp}"
pid_file="$state_dir/ember-screenrecord.pid"
path_file="$state_dir/ember-screenrecord.path"
out_dir="$HOME/Videos/screenrecordings"

if [ -f "$pid_file" ]; then
    pid=$(cat "$pid_file" 2>/dev/null)
    if [ -n "$pid" ] && kill -0 "$pid" 2>/dev/null; then
        kill -INT "$pid" 2>/dev/null
        # Give wf-recorder a moment to finalize the MP4.
        i=0
        while kill -0 "$pid" 2>/dev/null && [ "$i" -lt 50 ]; do
            sleep 0.1
            i=$((i + 1))
        done
        out=$(cat "$path_file" 2>/dev/null)
        rm -f "$pid_file" "$path_file"
        if [ -n "$out" ]; then
            printf '%s' "$out" | wl-copy
            notify-send "Screen recording saved" "$out"
        else
            notify-send "Screen recording stopped" "Saved in $out_dir"
        fi
        exit 0
    fi
    rm -f "$pid_file" "$path_file"
fi

mkdir -p "$out_dir"
geom=$(slurp) || exit 1
[ -n "$geom" ] || exit 1
out="$out_dir/screenrecord-$(date +%Y%m%d-%H%M%S).mp4"
printf '%s' "$out" > "$path_file"
wf-recorder -g "$geom" -f "$out" >/tmp/ember-screenrecord.log 2>&1 &
pid=$!
printf '%s' "$pid" > "$pid_file"
sleep 0.3
if ! kill -0 "$pid" 2>/dev/null; then
    rm -f "$pid_file" "$path_file"
    notify-send "Screen recording failed" "See /tmp/ember-screenrecord.log"
    exit 1
fi
notify-send "Screen recording started" "Shift+PrintScreen again to stop"
