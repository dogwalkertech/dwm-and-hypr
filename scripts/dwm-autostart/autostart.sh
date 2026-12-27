#!/bin/sh
gnome="org.gnome.desktop.interface"

picom &
feh --bg-fill ~/.local/share/dwm-and-hypr/assets/default-bg

xsettingsd -c ~/.config/X11/xsettingsd.conf &
gsettings reset $"gnome" text-scaling-factor
gsettings reset $"gnome" scaling-factor
gsettings set $"gnome" gtk-theme "NordicGTK"
gsettings set $"gnome" icon-theme "Papirus-Dark"
gsettings set $"gnome" cursor-theme "Bibata-Modern-Ice"
gsettings set $"gnome" cursor-size 32
gsettings set $"gnome" font-name "JetBrainsMono Nerd Font 10"
