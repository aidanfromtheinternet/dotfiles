```shell
sudo pacman -S --needed \
devtools \
bat \
blueman \
breeze \
breeze-cursors \
brightnessctl \
gnome-keyring \
hyprland \
hyprcursor \
hypridle \
hyprlauncher \
hyprlock \
hyprpaper \
hyprpicker \
hyprpolkitagent \
hyprshutdown \
hyprsunset \
ironbar \
kcolorscheme \
kitty \
materia-gtk-theme \
materia-kde \
micro \
network-manager-applet \
playerctl \
pop-icon-theme \
pop-sound-theme \
qt5-wayland \
qt6-wayland \
swaync \
swayosd \
ttf-firacode-nerd \
ttf-fira-sans \
ttf-material-symbols-variable \
udiskie \
xdg-desktop-portal-hyprland \
yazi
```
```shell
paru -S --needed \
hyprqt6engine \
hyprscreenshot
```
```shell
mkdir -p $HOME/{.cache/{aur,yazi},.config/{gtk-2.0,gtk-3.0,gtk-4.0,hypr/{modules,shaders},kitty},.local/{bin,share/applications}}
```
```bash
bash -c 'f=$(xplr /usr/share/applications) && [ -n "$f" ] && d="$HOME/.local${f#/usr}" && mkdir -p "${d%/*}" && { [ -e "$d" ] || cp "$f" "$d"; } && micro -colorscheme simple "$d"'
```
Choose desktop entry from `/usr/share/applications` and edit a copy of it in `~/.local/share/applications`.  
**Warning:** exit `micro` with Ctrl+Q.  
Needs `bash`, `micro`, and `xplr`.