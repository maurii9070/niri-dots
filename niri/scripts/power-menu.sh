#!/bin/bash

# Power menu using Rofi
# Options: Lock, Log out, Reboot, Power off

options="  Bloquear\n  Cerrar sesión\n  Reiniciar\n  Apagar"

chosen=$(echo -e "$options" | rofi -dmenu -p "Sistema" -theme ~/.config/rofi/power-menu.rasi)

case "$chosen" in
    "  Bloquear") bash /home/mauricio/.config/niri/scripts/lock-screen.sh ;;
    "  Cerrar sesión") niri msg action quit ;;
    "  Reiniciar") systemctl reboot ;;
    "  Apagar") systemctl poweroff ;;
esac
