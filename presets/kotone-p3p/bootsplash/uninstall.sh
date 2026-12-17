#!/usr/bin/env bash
set -euo pipefail

if [[ "${EUID}" -ne 0 ]]; then
    echo "Menjalankan ulang dengan sudo..."
    exec sudo "$0" "$@"
fi

BACKUP_DIR="/etc/p3p-femc-bootsplash-backup"

echo "=== Mengembalikan konfigurasi boot asli Arch Linux ==="
[[ -f "$BACKUP_DIR/linux.preset" ]] && cp -a "$BACKUP_DIR/linux.preset" /etc/mkinitcpio.d/linux.preset
[[ -f "$BACKUP_DIR/cmdline" ]] && cp -a "$BACKUP_DIR/cmdline" /etc/kernel/cmdline
[[ -f "$BACKUP_DIR/plymouthd.conf" ]] && cp -a "$BACKUP_DIR/plymouthd.conf" /etc/plymouth/plymouthd.conf

rm -f /usr/share/systemd/bootctl/splash-p3p-femc.bmp
rm -rf /usr/share/plymouth/themes/p3p-femc-gekkoukan

echo "=== Rebuild Unified Kernel Image (mkinitcpio -P) ==="
mkinitcpio -P

echo "Konfigurasi boot asli berhasil dikembalikan."
