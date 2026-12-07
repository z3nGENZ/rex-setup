#!/bin/bash
# Touchpad tap-to-click ON (1-finger=left, 2-finger=right, 3-finger=middle)
sleep 2
xinput set-prop "ASUF1203:00 2808:0217 Touchpad" "libinput Tapping Enabled" 1 2>/dev/null
