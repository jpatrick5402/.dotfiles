#!/bin/sh
choice=$(printf "Shutdown\nRestart\nLock\nLogout\nSleep" | vicinae dmenu -n "Power Options")
case "$choice" in
    Shutdown) vicinae cmd launch power:power-off ;;
    Restart) vicinae cmd launch power:reboot ;;
    Lock) vicinae cmd launch power:lock ;;
    Logout) vicinae cmd launch power:logout ;;
    Sleep) vicinae cmd launch power:sleep ;;
esac
