#!/bin/sh
# Rofi script mode: open typed URL/domain, else web search.
echo "$(date) retv=$ROFI_RETV arg=$1 input=$ROFI_INPUT" >> /tmp/rofi-web.log
input="$1"
[ -z "$input" ] && input="$ROFI_INPUT"
case "$input" in
  *"Open in browser"*) input="$ROFI_INPUT" ;;
esac
if [ -z "$input" ]; then
  printf "Open in browser: type a URL or search, then Ctrl+Enter\0icon\x1fweb-browser\n"
  exit 0
fi
case "$input" in
  http://*|https://*) url="$input" ;;
  *" "*) url="https://duckduckgo.com/?q=$(printf %s "$input" | sed 's/ /+/g')" ;;
  *.*) url="https://$input" ;;
  *) url="https://duckduckgo.com/?q=$(printf %s "$input" | sed 's/ /+/g')" ;;
esac
setsid zen-browser "$url" >/dev/null 2>&1 &
