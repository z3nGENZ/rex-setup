# rex-setup — Debian 13 Workstation Setup

Scripts and configs from the "rex" workstation build (ASUS TUF Gaming A15,
Debian 13, XFCE/X11, RTX 3050 with NVIDIA 550 driver).

- `scripts/waydroid-restart.sh` — full clean Waydroid restart (weston -> container
  -> session -> UI). Also installed as the menu launcher `waydroid-run.sh`.
- `scripts/touchpad-fix.sh` — enables tap-to-click + 2-finger right-click.
- `scripts/shot.sh` — desktop screenshot helper.
- `config/picom.conf` — picom compositor (rounded corners, shadows, zoom
  animations; xrender backend, blur off).
- `autostart/` — picom, Plank dock, touchpad fix at login.

Desktop looks: WhiteSur macOS theme (daily) + Orchis "hype" look, switchable
from Appearance settings. Power rule: on AC the screen never blanks, locks or sleeps.
