#!/usr/bin/env bash
set -euo pipefail

if [[ "${EUID}" -ne 0 ]]; then
    echo "Menjalankan ulang dengan sudo..."
    exec sudo "$0" "$@"
fi

BACKUP_DIR="/etc/p3p-femc-gdm-backup"
GRESOURCE="/usr/share/gnome-shell/gnome-shell-theme.gresource"
TARGET_USER="${SUDO_USER:-smoll}"

echo "=== Mengembalikan tema GDM ke default GNOME ==="
if [[ -f "$BACKUP_DIR/gnome-shell-theme.gresource.orig" ]]; then
    install -Dm644 "$BACKUP_DIR/gnome-shell-theme.gresource.orig" "$GRESOURCE"
    echo "  -> gnome-shell-theme.gresource dikembalikan dari backup"
else
    echo "  -> Backup tidak ditemukan; jika perlu jalankan: sudo pacman -S gnome-shell"
fi

rm -f /etc/dconf/db/gdm.d/99-p3p-femc
rm -f /usr/share/pixmaps/p3p-femc-gdm-logo.png
dconf update

if [[ -f "$BACKUP_DIR/user-$TARGET_USER" ]]; then
    cp -a "$BACKUP_DIR/user-$TARGET_USER" "/var/lib/AccountsService/users/$TARGET_USER"
fi

echo "GDM berhasil dikembalikan ke bawaan default."
