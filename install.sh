#!/bin/sh
set -e

if [ "$EUID" -ne 0 ]
  then echo "Please run this script as root
	  EX: sudo ./install.sh"
  exit
fi


clear

# variables
sddm_theme_path="/usr/share/sddm/themes"
repo="$HOME/.local/share/dwm-and-hypr"
url_nerd="https://github.com/ryanoasis/nerd-fonts/releases/download"
jetbrains="v3.5.1/JetBrainsMono.zip"
font_path="/usr/local/share/fonts"
share="/usr/share"
echo "
##########################
# dwm-and-hypr installer #
# by bryan tech 	 #
##########################
[CTRL + C to cancel]"
sleep 1

echo "
NOTE: files and folder will be delete with same name. 
Im guessing that the repo is at ~/.local/share/dwm-and-hypr/
please dont run if its not on this path."

sleep 0.75

echo "
this installer only is for fedora,
do you want to proceed [BLANK = exit]"

read -p "(y/n): " install

case $install in
[yY]* ) Install="hehe its true"  ;;
[nN]* ) Install="false" ;;
     *) exit ;;
esac

if [ "$Install" = "false" ]; then
	echo "exiting..."
	sleep 0.6
	exit
else
	continue
fi

echo "
Installing Deps..."
dnf install \
	@base-x plymouth plymouth-theme-spinner nmtui git make gcc libX11-devel libXft-devel libXinerama-devel \
	alacritty dunst thunar file-roller firefox picom rofi xsettingsd feh mate-polkit swaybg \
	qt6-qtsvg qt6-qtvirtualkeyboard qt6-qtmultimedia qt6-qtimageformats
echo "
Need to enable hyprland copr repo
please accept what it ask"
dnf copr enable lionheartp/Hyprland 

echo "
Installing Hyprland..."
dnf install \
	--exclude='kitty','wofi' \
	hyprland
echo "
installing dwm"
cd ${repo} && sudo make clean install
echo "
Downloading Font (JetBrainsMono Nerd Font)..."
wget ${url_nerd}/${jetbrains} >/dev/null
sleep 1

echo "
Installing Font..."
sleep 0.2
rm -rf ${font_path}/ttf/JetBrainsMono-Nerd
mkdir -p ${font_path}/ttf/JetBrainsMono-Nerd
sleep 0.2
mv JetBrainsMono.zip ${font_path}/ttf/JetBrainsMono-Nerd
sleep 0.2
unzip ${font_path}/ttf/JetBrainsMono-Nerd/JetBrainsMono.zip
sleep 0.2
rm -rf ${font_path}/ttf/JetBrainsMono-Nerd/JetBrainsMono.zip

echo "
Coping Files (config, assets)..."
sleep 0.2
mkdir -p ${share}/themes ${share}/icons
sleep 0.2
cp -rf ${repo}/assets/NordicGTK ${share}/themes
sleep 0.2
cp -rf ${repo}/assets/Bibata-Modern-Ice ${share}/icons
sleep 0.2
mkdir -p $HOME/.config
sleep 0.2
cp -rf ${repo}/config/* $HOME/.config

echo "
Adding bgrt plymouth theme..."
sleep 1
echo "[Daemon]
Theme=bgrt" > /etc/plymouth/plymouthd.conf
sleep 1

echo "
Dracut Regenerating..."
dracut -vf --regenerate-all

echo "
Installation Done!"
sleep 0.5

echo "
Install Firefox?"
read -p "(y/n): " firefox

case $firefox in
[yY]* ) firefox="hehe its true"  ;;
[nN]* ) firefox="false" ;;
     *) exit ;;
esac

if [ "$firefox" = "false" ]; then
	echo "exiting..."
	sleep 0.6
	exit
else
	continue
fi

dnf install firefox


echo "
Install My configuration of X11?"
read -p "(y/n): " xorg

case $xorg in
[yY]* ) xorg="hehe its true"  ;;
[nN]* ) xorg="false" ;;
     *) exit ;;
esac

if [ "$xorg" = "false" ]; then
	echo "exiting..."
	sleep 0.6
	exit
else
	continue
fi
mkdir -p /etc/X11/xorg.conf.d/
cp -rf ${repo}/config/X11/xorg.conf.d/* /etc/X11/xorg.conf.d/
