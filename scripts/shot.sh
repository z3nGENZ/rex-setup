#!/bin/bash
# Capture rex desktop (X11) to a PNG
export DISPLAY=:0
scrot -o ~/muse-home/screen.png
echo ~/muse-home/screen.png
