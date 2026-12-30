#!/bin/sh
picom &
feh --bg-fill --randomize ~/.local/share/dwm-and-hypr/assets/wallpapers/*
/usr/libexec/polkit-mate-authentication-agent-1 &

xsettingsd -c ~/.config/X11/xsettingsd.conf &
gsettings reset org.gnome.desktop.interface text-scaling-factor
gsettings reset org.gnome.desktop.interface scaling-factor
gsettings set org.gnome.desktop.interface gtk-theme "NordicGTK"
gsettings set org.gnome.desktop.interface icon-theme "Papirus-Dark"
gsettings set org.gnome.desktop.interface cursor-theme "Bibata-Modern-Ice"
gsettings set org.gnome.desktop.interface cursor-size 32
gsettings set org.gnome.desktop.interface font-name "JetBrainsMono Nerd Font 10"
