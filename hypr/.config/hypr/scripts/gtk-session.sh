#!/bin/sh
# Runs at Hyprland start: switch GTK from Plasma's look to our theme.
# Plasma restores its own files/settings when it starts, so no cleanup needed.

THEME="$HOME/.config/themes/current"

# 1. User CSS: a regular file that imports the active theme (never a symlink!)
for v in 3.0 4.0; do
    printf '@import url("file://%s/gtk-%s.css");\n' "$THEME" "$v" > "$HOME/.config/gtk-$v/gtk.css"
done

# 2. Settings GTK reads on Wayland (shared with Plasma; Plasma resets them at its login)
gsettings set org.gnome.desktop.interface gtk-theme    'adw-gtk3-dark'
gsettings set org.gnome.desktop.interface icon-theme   'Papirus-Dark'
gsettings set org.gnome.desktop.interface font-name    'Inter 10'
gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'
