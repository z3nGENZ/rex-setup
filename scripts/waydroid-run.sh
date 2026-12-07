#!/bin/bash
# Full clean Waydroid restart v2: weston -> CONTAINER (fresh binds) -> session -> UI.
export XDG_RUNTIME_DIR=/run/user/1000
export DISPLAY=:0
export DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/1000/bus
LOG=~/muse-home/logs/waydroid-restart.log
echo "=== restart v2 $(date) ===" >> "$LOG"
sudo -n waydroid session stop >> "$LOG" 2>&1
sudo -n systemctl stop waydroid-container >> "$LOG" 2>&1
sleep 2
pkill -f "weston --backen[d]" 2>/dev/null
sleep 1
rm -f /run/user/1000/wayland-1 /run/user/1000/wayland-1.lock
nohup weston --backend=x11-backend.so --socket=wayland-1 --width=1280 --height=800 --no-config >> ~/muse-home/logs/weston.log 2>&1 &
for i in $(seq 1 15); do [ -S /run/user/1000/wayland-1 ] && break; sleep 1; done
echo "weston socket ok" >> "$LOG"
sudo -n systemctl start waydroid-container >> "$LOG" 2>&1
sleep 2
WAYLAND_DISPLAY=wayland-1 nohup waydroid session start >> ~/muse-home/logs/waydroid-session.log 2>&1 &
bc=""
for i in $(seq 1 40); do
  bc=$(sudo -n waydroid shell getprop sys.boot_completed 2>/dev/null | tr -d "\r")
  [ "$bc" = "1" ] && break
  sleep 2
done
echo "boot_completed=$bc" >> "$LOG"
WAYLAND_DISPLAY=wayland-1 waydroid show-full-ui >> "$LOG" 2>&1
echo "=== done $(date) ===" >> "$LOG"
