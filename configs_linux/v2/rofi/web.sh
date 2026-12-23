#!/bin/sh
# Rofi script mode: open typed URL/domain, else web search.
input=""
if [ -z "" ]; then
  printf "Open in browser: type a URL or search, then Ctrl+Enter\0icon\x1fweb-browser\n"
  exit 0
fi
case "" in
  *"Open in browser"*) input="$ROFI_INPUT"; [ -z "$input" ] && exit 0; exec "$0" "$input" ;;
  http://*|https://*) url="" ;;
  *.*)
    case "" in
      *" "*) url="https://duckduckgo.com/?q=" ;;
      *) url="https://" ;;
    esac ;;
  *) url="https://duckduckgo.com/?q=" ;;
esac
setsid zen-browser "" >/dev/null 2>&1 &
