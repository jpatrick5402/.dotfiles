#!/bin/sh
makoctl history | awk '/^Notification/{if (NR!=1) print ""; printf "%s", $0; next} /App name:/{printf "\t%s", $0; next} /Urgency:/{printf "\t%s", $0} END {print ""}' | vicinae dmenu -n "Notification History" | wl-copy
