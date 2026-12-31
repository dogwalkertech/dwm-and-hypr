#!/usr/bin/env bash
set -e

if [ "$EUID" -ne 0 ] 
then
	continue
else
	clear
	echo "do not run as root/sudo"
	sleep 2
	echo "exiting..."
	sleep 3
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
	@base-x xorg-x11-server-devel plymouth plymouth-theme-spinner nmtui git make gcc libX11-devel libXft-devel libXinerama-devel \
	alacritty dunst thunar file-roller picom rofi xsettingsd feh mate-polkit swaybg neovim fastfetch cmatrix xorg-x11-xtrans-devel xorg-x11-xauth \
	qt6-qtsvg zsh qt6-qtvirtualkeyboard qt6-qtmultimedia qt6-qtimageformats wget curl sddm-x11 flatpak xorg-x11-xinit xorg-x11-server-common 

echo "
Adding flathub repo to flatpak..."
sudo flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
sleep 1

echo "
Installing hyprland copr repo..."
sudo dnf copr enable lionheartp/Hyprland -y 
sleep 1

echo "
Installing Hyprland..."
sudo dnf install -y \
	--exclude='kitty','wofi','uwsm','hyprland-uwsm' \
	hyprland hyprland-guiutils
sleep 1

echo "
installing dwm..."
cd ${repo}; sudo make clean install > /dev/null
sleep 1

echo "
Downloading Font (JetBrainsMono Nerd Font)..."
wget ${jetbrains} > /dev/null
sleep 1

echo "
Installing Font..."
sudo rm -rf ${font_path}/ttf/JetBrainsMono-Nerd
sudo mkdir -p ${font_path}/ttf/JetBrainsMono-Nerd
sudo mv ${repo}/JetBrainsMono.zip ${font_path}/ttf/JetBrainsMono-Nerd
sudo unzip ${font_path}/ttf/JetBrainsMono-Nerd/JetBrainsMono.zip -d ${font_path}/ttf/JetBrainsMono-Nerd/  
sudo rm -rf ${font_path}/ttf/JetBrainsMono-Nerd/JetBrainsMono.zip 
sudo mkdir -p /etc/X11/xorg.conf.d/
sudo cp -rf ${repo}/xorg.conf.d/* /etc/X11/xorg.conf.d/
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
Changing Permissions..."
sudo chown -R ${user}:${user} /home/${user}/.config/*
sleep 1

echo "
Systemd stuff..."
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
Im gonna ask you to some optional packages or repo to install [BLANK = exit installer]"
sleep 1

echo "
Install Firefox?"
read -p "(y/n): " firefox

case $firefox in
[yY]* ) sudo dnf install -y firefox ;;
[nN]* ) echo "ok" ;;
     *) exit ;;
esac

echo "
Install Virt-Manager"
read -p "(y/n): " virt

case $virt in
[yY]* ) sudo dnf install @virtualization  ;;
[nN]* ) echo "ok" ;;
     *) exit ;;
esac

echo "
Install Flatseal from Flathub?"
read -p "(y/n): " seal

case $seal in
[yY]* ) flatpak install flathub com.github.tchx84.Flatseal ;;
[nN]* ) echo "ok" ;;
     *) exit ;;
esac


echo "
Install Prism Launcher from Flathub?"
read -p "(y/n): " prism

case $prism in
[yY]* ) flatpak install flathub org.prismlauncher.PrismLauncher  ;;
[nN]* ) echo "ok" ;;
     *) exit ;;
esac


echo "
Install RPM Fusion?"
read -p "(y/n): " fusion

case $fusion in
[yY]* )  
	echo "
	Installing free and nonfree repos from rpm fusion..."
	sudo dnf install -y https://mirrors.rpmfusion.org/free/fedora/rpmfusion-free-release-$(rpm -E %fedora).noarch.rpm https://mirrors.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-$(rpm -E %fedora).noarch.rpm
	sleep 1

	echo "
	Installing Core group package"
	sudo dnf update -y @core 
	
	echo "
	Switch to full ffmpeg? (intel only)"
	read -p "(y/n): " ffmpeg

	case $ffmpeg in
	[yY]* ) 
		echo "
		Switching to full ffmpeg..."
		sudo dnf swap -y ffmpeg-free ffmpeg --allowerasing
		sleep 1

		echo "
		Installing Additional Codec..."
		sudo dnf install -y @multimedia --setopt="install_weak_deps=False" --exclude=PackageKit-gstreamer-plugin 
		sudo dnf install -y intel-media-driver  ;;

	[nN]* ) echo "ok" ;;
	     *) exit ;;
	esac


	echo "
	Install Steam?"
	read -p "(y/n): " steam

	case $steam in
	[yY]* ) 
		echo "
		Installing Steam..."
		sudo dnf install -y steam
		sleep 1 ;;

	[nN]* ) echo "ok" ;;
	     *) exit ;;
	esac	
	

	;;

[nN]* ) echo "ok" ;;
     *) exit ;;
esac

echo "
Switch to zsh? user: ${user}"
read -p "(y/n): " zsh

case $zsh in
[yY]* ) 
	sudo chsh -s /bin/zsh ${user}
	echo "
	Switch to my configuration?"
	read -p "(y/n): " conf
	case $conf in
	[yY]* ) echo "
		installing starship..."
		sudo dnf copr enable atim/starship -y 
		sudo dnf install starship 
		sleep 1

		echo "
		install oh my zsh..."
		sh -c "$(wget -O- https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
		sleep 1

		echo "
		install zsh-autocomplete"
		cd /home/${user}/.oh-my-zsh/themes
		git clone https://github.com/marlonrichert/zsh-autocomplete.git

		echo "
		Coping my configuration of .zshrc" 
		cp -rf ${repo}/zsh/zshrc /home/${user}/.zshrc 

		;;
	[nN]* ) echo "ok" ;;
	*) exit ;;
esac ;;

[nN]* ) echo "ok" ;;
     *) exit ;;
esac



echo "DONE!!!"


echo "
would you like to reboot/restart"
read -p "(y/n): " final

case $final in
[yY]* ) sudo reboot now  ;;
[nN]* ) echo "ok have a good day ${user}" ;;
     *) exit ;;
esac


