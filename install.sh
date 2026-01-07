#!/usr/bin/env bash
set -e

echo "== Niri Installer =="

# 1. Update system
sudo pacman -Syu --noconfirm

# 2. Core Wayland + Niri
sudo pacman -S --noconfirm \
    niri \
    wayland \
    wayland-protocols \
    xdg-desktop-portal \
    xdg-desktop-portal-gtk \
    wlroots \
    seatd \
    pipewire \
    pipewire-pulse \
    wireplumber

# 3. Tools wajib
sudo pacman -S --noconfirm \
    alacritty \
    foot \
    rofi-wayland \
    waybar \
    swaybg \
    grim \
    slurp \
    mako \
    polkit-kde-agent

# 4. Enable seatd
sudo systemctl enable seatd --now
sudo usermod -aG seat $USER

# 5. Config dasar Niri
mkdir -p ~/.config/niri

cat > ~/.config/niri/config.kdl <<'EOF'
input {
    keyboard {
        xkb {
            layout "us"
        }
    }
}

output {
    scale 1.0
}

layout {
    gaps 8
}

binds {
    Mod+Return spawn "alacritty"
    Mod+D spawn "rofi -show drun"
    Mod+Q close-window
    Mod+Shift+E quit
}
EOF

echo "✔ Niri installed"
echo "➡ Logout, lalu login via TTY dan jalankan: niri"
