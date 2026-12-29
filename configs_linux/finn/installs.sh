sudo pacman -S mako qt5-wayland qt6-wayland waybar hyprpaper wl-clipboard wl-clip-persist imagemagick hyprlock hypridle btop fish wf-recorder ttf-firacode-nerd ttf-jetbrains-mono-nerd qt6ct firefox neovim eza

# Make sure if using Nvidia GPU, you install the below package (https://wiki.archlinux.org/title/NVIDIA)
# sudo pacman -S nvidia

# Install yay if not already installed
if pacman -Qs yay > /dev/null; then echo "\033[1;32mYay is already installed"
else
	sudo pacman -S --needed git base-devel
	cd && git clone https://aur.archlinux.org/yay.git && cd yay
	makepkg -si --noconfirm && cd
	echo "\033[1;32mYay is now installed"
	rm -rf ~/yay/
fi

yay -S --needed bibata-cursor-theme-bin

mkdir -p ~/.config/kitty/
mkdir -p ~/.config/waybar/
mkdir -p ~/.config/mako/
mkdir -p ~/.config/wofi/
mkdir -p ~/.config/hypr/
mkdir -p ~/.config/fish/
mkdir -p ~/.config/eza/
mkdir -p ~/.config/gtk-3.0/
mkdir -p ~/.config/gtk-4.0/
mkdir -p ~/.config/qt6ct/colors/
mkdir -p ~/.config/qt6ct/qss/
mkdir -p ~/.config/btop/themes/
mkdir -p ~/.local/share/color-schemes/
mkdir -p ~/.local/share/applications/

ln -sf ~/.dotfiles/nvim/ ~/.config/nvim/
ln -sf ~/.dotfiles/configs_linux/finn/kitty/kitty.conf ~/.config/kitty/kitty.conf
ln -sf ~/.dotfiles/configs_linux/finn/waybar/config.jsonc ~/.config/waybar/config.jsonc
ln -sf ~/.dotfiles/configs_linux/finn/waybar/style.css ~/.config/waybar/style.css
ln -sf ~/.dotfiles/configs_linux/finn/mako/config ~/.config/mako/config
ln -sf ~/.dotfiles/configs_linux/finn/wofi/config ~/.config/wofi/config
ln -sf ~/.dotfiles/configs_linux/finn/wofi/style.css ~/.config/wofi/style.css
ln -sf ~/.dotfiles/configs_linux/finn/hypr/hyprland.lua ~/.config/hypr/hyprland.lua
ln -sf ~/.dotfiles/configs_linux/finn/hypr/hypridle.conf ~/.config/hypr/hypridle.conf
ln -sf ~/.dotfiles/configs_linux/finn/hypr/hyprpaper.conf ~/.config/hypr/hyprpaper.conf
ln -sf ~/.dotfiles/configs_linux/finn/hypr/hyprlock.conf ~/.config/hypr/hyprlock.conf
ln -sf ~/.dotfiles/configs_linux/finn/fish/config.fish ~/.config/fish/config.fish
ln -sf ~/.dotfiles/configs_linux/finn/eza/theme.yml ~/.config/eza/theme.yml
ln -sf ~/.dotfiles/configs_linux/finn/swappy/ ~/.config/
ln -sf ~/.dotfiles/configs_linux/finn/gtk/gtk.css ~/.config/gtk-3.0/gtk.css
ln -sf ~/.dotfiles/configs_linux/finn/gtk/gtk.css ~/.config/gtk-4.0/gtk.css
ln -sf ~/.dotfiles/configs_linux/finn/gtk/settings.ini ~/.config/gtk-3.0/settings.ini
ln -sf ~/.dotfiles/configs_linux/finn/gtk/settings.ini ~/.config/gtk-4.0/settings.ini
ln -sf ~/.dotfiles/configs_linux/finn/qt6ct/patrick-forge.conf ~/.config/qt6ct/colors/patrick-forge.conf
ln -sf ~/.dotfiles/configs_linux/finn/qt6ct/patrick-forge.qss ~/.config/qt6ct/qss/patrick-forge.qss
ln -sf ~/.dotfiles/configs_linux/finn/btop/patrick-forge.theme ~/.config/btop/themes/patrick-forge.theme
# btop theme selection (btop.conf itself is machine-local)
grep -q '^color_theme' ~/.config/btop/btop.conf 2>/dev/null && sed -i 's|^color_theme = .*|color_theme = "patrick-forge"|' ~/.config/btop/btop.conf
# qt6ct color scheme selection (qt6ct.conf itself is machine-local)
grep -q '^color_scheme_path' ~/.config/qt6ct/qt6ct.conf 2>/dev/null && sed -i "s|^color_scheme_path=.*|color_scheme_path=$HOME/.config/qt6ct/colors/patrick-forge.conf|" ~/.config/qt6ct/qt6ct.conf
grep -q '^icon_theme' ~/.config/qt6ct/qt6ct.conf 2>/dev/null && sed -i 's|^icon_theme=.*|icon_theme=breeze-dark|' ~/.config/qt6ct/qt6ct.conf
grep -q '^stylesheets' ~/.config/qt6ct/qt6ct.conf 2>/dev/null && sed -i "s|^stylesheets=.*|stylesheets=$HOME/.config/qt6ct/qss/patrick-forge.qss|" ~/.config/qt6ct/qt6ct.conf
ln -sf ~/.dotfiles/configs_linux/finn/kde/PatrickForge.colors ~/.local/share/color-schemes/PatrickForge.colors
kwriteconfig6 --file kdeglobals --group General --key ColorScheme PatrickForge
ln -sf ~/.dotfiles/configs_linux/finn/applications/btop.desktop ~/.local/share/applications/btop.desktop
ln -sf ~/.dotfiles/configs_linux/finn/applications/reading-light.desktop ~/.local/share/applications/reading-light.desktop
ln -sf ~/.dotfiles/configs_linux/finn/applications/ember.desktop ~/.local/share/applications/ember.desktop
mkdir -p ~/.local/share/icons/hicolor/scalable/apps && ln -sf ~/.dotfiles/pictures/reading-light.svg ~/.local/share/icons/hicolor/scalable/apps/reading-light.svg
# SDDM theme (needs sudo, run manually):
# sudo sh ~/.dotfiles/configs_linux/finn/sddm/install.sh

chsh -s /usr/bin/fish
#
# install printer drivers
read -p "Do you want to install printer drivers for your black printer? (y/n) " response
if [[ "$response" == "y" || "$response" == "Y" ]]; then
  cd
  git clone https://aur.archlinux.org/cnijfilter2.git
  cd cnijfilter2/
  makepkg -si --noconfirm
fi

# Dolphin right-click Print (CUPS lp)
mkdir -p ~/.local/share/kio/servicemenus
ln -sf ~/.dotfiles/configs_linux/finn/kio/servicemenus/print.desktop ~/.local/share/kio/servicemenus/print.desktop

# Rofi command palette (Win+R)
mkdir -p ~/.config/rofi
ln -sf ~/.dotfiles/configs_linux/finn/rofi/config.rasi ~/.config/rofi/config.rasi
ln -sf ~/.dotfiles/configs_linux/finn/rofi/patrick-forge.rasi ~/.config/rofi/patrick-forge.rasi
ln -sf ~/.dotfiles/configs_linux/finn/rofi/web.sh ~/.config/rofi/web.sh

# Vicinae launcher (trial alongside rofi)
yay -S --needed vicinae-bin
mkdir -p ~/.config/vicinae ~/.local/share/vicinae/themes
ln -sf ~/.dotfiles/configs_linux/finn/vicinae/settings.json ~/.config/vicinae/settings.json
ln -sf ~/.dotfiles/configs_linux/finn/vicinae/themes/patrick-forge.toml ~/.local/share/vicinae/themes/patrick-forge.toml
systemctl --user enable vicinae.service
ln -sf ~/.dotfiles/configs_linux/finn/Xresources ~/.Xresources
mkdir -p ~/.icons/default ~/.config/environment.d && ln -sf ~/.dotfiles/configs_linux/finn/cursor/index.theme ~/.icons/default/index.theme && ln -sf ~/.dotfiles/configs_linux/finn/cursor/cursor.conf ~/.config/environment.d/cursor.conf
