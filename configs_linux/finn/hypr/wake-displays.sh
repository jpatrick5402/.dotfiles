#!/bin/sh
# Wake monitors before Sunshine capture; lock-dpms turns them off 10s after lock,
# and KMS capture fails with Error 503 on a powered-off display.
export XDG_RUNTIME_DIR=/run/user/1000
HYPRLAND_INSTANCE_SIGNATURE=11cbc6c577b84ffb1edf4df3fc5b6128c3ae6947_1798825765_1628215818
export HYPRLAND_INSTANCE_SIGNATURE
hyprctl eval "hl.dispatch(hl.dsp.dpms({action = [[on]]}))" >/dev/null 2>&1
sleep 1
