#!/bin/sh
# Настройка и запуск порталов для Hyprland (dinit)

# Конфиг hyprland-портала (с превью через пикер)
cat > ~/.config/hypr/xdph.conf << 'EOC'
screencopy {
    max_fps = 60
    allow_token_by_default = true
    custom_picker_binary = hyprland-preview-share-picker
}
EOC

# Какой бэкенд за что отвечает
mkdir -p ~/.config/xdg-desktop-portal
cat > ~/.config/xdg-desktop-portal/hyprland-portals.conf << 'EOC'
[preferred]
default=hyprland;gtk
org.freedesktop.impl.portal.ScreenCast=hyprland
org.freedesktop.impl.portal.Screenshot=hyprland
org.freedesktop.impl.portal.FileChooser=gtk
EOC

sleep 1

# Останавливаем старые экземпляры
killall -e xdg-desktop-portal-hyprland 2>/dev/null
killall -e xdg-desktop-portal-gnome 2>/dev/null
killall -e xdg-desktop-portal-gtk 2>/dev/null
killall xdg-desktop-portal 2>/dev/null

# Переменные сессии для D-Bus
export XDG_CURRENT_DESKTOP=Hyprland
export XDG_SESSION_TYPE=wayland
export XDG_SESSION_DESKTOP=Hyprland
dbus-update-activation-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP XDG_SESSION_TYPE XDG_SESSION_DESKTOP

# Порталы
/usr/lib/xdg-desktop-portal-hyprland &
sleep 2
/usr/lib/xdg-desktop-portal &
