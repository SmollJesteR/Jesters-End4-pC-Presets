#!/usr/bin/env bash
set -euo pipefail

if [[ "${EUID}" -ne 0 ]]; then
    echo "Menjalankan ulang dengan sudo..."
    exec sudo "$0" "$@"
fi

BACKUP_DIR="/etc/p3r-p5x-bootsplash-backup"

echo "=== Mengembalikan konfigurasi boot sebelum pemasangan P3R x P5X ==="
[[ -f "$BACKUP_DIR/linux.preset" ]] && cp -a "$BACKUP_DIR/linux.preset" /etc/mkinitcpio.d/linux.preset
[[ -f "$BACKUP_DIR/cmdline" ]] && cp -a "$BACKUP_DIR/cmdline" /etc/kernel/cmdline
[[ -f "$BACKUP_DIR/plymouthd.conf" ]] && cp -a "$BACKUP_DIR/plymouthd.conf" /etc/plymouth/plymouthd.conf

rm -f /usr/share/systemd/bootctl/splash-p3r-p5x.bmp
rm -rf /usr/share/plymouth/themes/p3r-p5x-reload

echo "=== Rebuild Unified Kernel Image (mkinitcpio -P) ==="
mkinitcpio -P

echo "Konfigurasi boot sebelumnya berhasil dikembalikan."
