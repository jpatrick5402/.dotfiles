#!/bin/sh
# Rofi script mode: type an expression, Enter shows result, Enter again copies it.
if [ -z "$1" ]; then
    printf '\0prompt\x1fcalc\n'
    exit 0
fi
case "$1" in
    *" = "*)
        printf '%s' "${1##* = }" | wl-copy
        exit 0
        ;;
esac
result=$(qalc -t "$1" 2>/dev/null)
if [ -n "$result" ]; then
    printf '\0prompt\x1fcalc\n'
    printf '%s = %s\n' "$1" "$result"
fi
