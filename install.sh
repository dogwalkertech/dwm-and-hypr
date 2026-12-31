#!/usr/bin/env bash
set -e

if [ "$EUID" -ne 0 ] 
then
	continue
else
	echo "do not run as root/sudo"
	exit
fi


clear

# variables
sddm_theme="/usr/share/sddm/themes"
user="$(whoami)"
repo="/home/${user}/.local/share/dwm-and-hypr"
jbv="v3.5.1"
jetbrains="https://github.com/ryanoasis/nerd-fonts/releases/download/${jbv}/JetBrainsMono.zip"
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
variables testing:
sddm_theme=${sddm_theme}
user=${user}
repo=${repo}
jbv=${jbv}
jetbrains=${jetbrains}
font_path=${font_path}
share=${share}"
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
	echo "ok"
fi

echo "
Installing Deps..."
sleep 1
sudo dnf install -y \
	@base-x plymouth plymouth-theme-spinner nmtui git make gcc libX11-devel libXft-devel libXinerama-devel \
	alacritty dunst thunar file-roller picom rofi xsettingsd feh mate-polkit swaybg neovim \
	qt6-qtsvg qt6-qtvirtualkeyboard qt6-qtmultimedia qt6-qtimageformats wget curl sddm-x11

echo "
Need to enable hyprland copr repo
please accept what it ask"
sudo dnf copr enable lionheartp/Hyprland 
sleep 1

echo "
Installing Hyprland..."
sudo dnf install -y \
	--exclude='kitty','wofi' \
	hyprland hyprland-guiutils
sleep 1

echo "
installing dwm"
cd ${repo}; sudo make clean install
sleep 1

echo "
Downloading Font (JetBrainsMono Nerd Font)..."
wget ${jetbrains} >/dev/null
sleep 1

echo "
Installing Font..."
sudo rm -rf ${font_path}/ttf/JetBrainsMono-Nerd
sudo mkdir -p ${font_path}/ttf/JetBrainsMono-Nerd
sudo mv ${repo}/JetBrainsMono.zip ${font_path}/ttf/JetBrainsMono-Nerd
sudo unzip ${font_path}/ttf/JetBrainsMono-Nerd/JetBrainsMono.zip -d ${font_path}/ttf/JetBrainsMono-Nerd/  
sudo rm -rf ${font_path}/ttf/JetBrainsMono-Nerd/JetBrainsMono.zip 
sleep 1

echo "
Coping Files (config, sddm)..."
sudo mkdir -p ${share}/themes ${share}/icons
sudo cp -rf ${repo}/assets/NordicGTK ${share}/themes
sudo cp -rf ${repo}/assets/Bibata-Modern-Ice ${share}/icons
sudo mkdir -p /home/${user}/.config
sudo cp -rf ${repo}/config/* /home/${user}/.config
sudo mkdir -p ${sddm_theme}
sudo cp -rf ${repo}/sddm/themes/* ${sddm_theme}
sudo cp -rf ${repo}/sddm/sddm.conf /etc/sddm.conf
sleep 1

echo "
Changing Permissions"
sudo chown -R ${user}:${user} /home/${user}/.config/*
sleep 1

echo "
Systemd stuff"
sudo systemctl enable sddm
sudo systemctl set-default graphical.target
sleep 1

echo "
Adding bgrt plymouth theme..."
echo "[Daemon]
Theme=bgrt" | sudo tee -a /etc/plymouth/plymouthd.conf
sleep 1

echo "
Dracut Regenerating..."
sudo dracut -vf --regenerate-all

echo "
Installation Done!"
sleep 1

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
	sudo dnf install -y firefox
fi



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
	sudo mkdir -p /etc/X11/xorg.conf.d/
	sudo cp -rf ${repo}/config/X11/xorg.conf.d/* /etc/X11/xorg.conf.d/
fi


echo "
Install Virt-Manager"
read -p "(y/n): " virt

case $virt in
[yY]* ) virt="hehe its true"  ;;
[nN]* ) virt="false" ;;
     *) exit ;;
esac

if [ "$virt" = "false" ]; then
	echo "exiting..."
	sleep 0.6
	exit
else	
	sudo dnf install @virtualization
fi
