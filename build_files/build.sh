#!/bin/bash
set -ouex pipefail

### Install packages

# Packages can be installed from any enabled yum repo on the image.
# RPMfusion repos are available by default in ublue main images
# List of rpmfusion packages can be found here:
# https://mirrors.rpmfusion.org/mirrorlist?path=free/fedora/updates/39/x86_64/repoview/index.html&protocol=https&redirect=1

# this installs a package from fedora repos
# dnf5 install -y tmux 

# Use a COPR Example:
#
# dnf5 -y copr enable ublue-os/staging
# dnf5 -y install package
# Disable COPRs so they don't end up enabled on the final image:
# dnf5 -y copr disable ublue-os/staging
# Enable COPR Repositories
COPR_REPOS=(
  solopasha/hyprland
  erikreider/SwayNotificationCenter
  errornointernet/packages
  tofik/nwg-shell 
  ldivizio/sway-desktop
)
for repo in "${COPR_REPOS[@]}"; do
  sudo dnf copr enable -y "$repo" 2>&1 || { printf "%s - Failed to enable necessary copr repos\n" "${ERROR}"; exit 1; }
done

#### Example for enabling a System Unit File

# systemctl enable podman.socket

mkdir /nix
curl -sLo - https://github.com/Bambi/lix-installer/releases/download/2025-10-09/lix-installer.tgz | tar xzvf - -C /usr/bin

packages=(
  "inotify-tools"
  # Hyprland
  "hyprland"
  "hyprpaper"
  "hyprlock"
  "hypridle"
  "hyprpicker"
  "xdg-desktop-portal-hyprland"
  # Tools
  "fish"
  "chezmoi"
  "xdg-user-dirs"    
  "xdg-desktop-portal-gtk"    
  "figlet"
  "fastfetch"
  "htop"
  "xclip"
  "zsh"
  "fzf"
  "brightnessctl"
  "tumbler"
  "slurp"
  "cliphist"
  "gvfs"
  "grim"
  "breeze"
  "libnotify"
  "qt5-qtwayland"
  "qt6-qtwayland"
  "uwsm"
  "python-pip"
  "python3-gobject"
  "nm-connection-editor"
  "network-manager-applet"
  "fuse"
  "ImageMagick"
  "NetworkManager-tui"
  # Apps
  "waypaper"
  "SwayNotificationCenter"
  "kitty"
  "wlogout"
  "vlc"
  "nwg-dock-hyprland"
  "waybar"
  "rofi-wayland"
  "nwg-look"
  "pavucontrol"
  "neovim"
  "blueman"
  "qt6ct"
  "nautilus"
  # Fonts
  "fontawesome-fonts"
  # Other
  "gum"
  "matugen"
  "mako"
  "walker"
  "elephant"
)

dnf install --assumeyes --skip-unavailable "${packages[@]}"
