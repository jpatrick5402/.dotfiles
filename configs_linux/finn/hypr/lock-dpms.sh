#!/bin/sh
# Turn monitors off 10s after hyprlock engages (idle lock or manual Win+L),
# so the lock screen does not sit lit. Input wakes DPMS back to hyprlock.
while true; do
  if pidof hyprlock >/dev/null; then
    sleep 10
    if pidof hyprlock >/dev/null; then
      hyprctl eval "hl.dispatch(hl.dsp.dpms({action = [[off]]}))" >/dev/null 2>&1
      while pidof hyprlock >/dev/null; do sleep 2; done
      hyprctl eval "hl.dispatch(hl.dsp.dpms({action = [[on]]}))" >/dev/null 2>&1
    fi
  fi
  sleep 2
done
