#!/usr/bin/env bash
set -euo pipefail

if [[ "${EUID}" -ne 0 ]]; then
    echo "Menjalankan ulang dengan sudo..."
    exec sudo "$0" "$@"
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="/etc/p3r-p5x-bootsplash-backup"
BMP_SRC="$SCRIPT_DIR/splash-p3r-p5x.bmp"
BMP_DST="/usr/share/systemd/bootctl/splash-p3r-p5x.bmp"
PLY_SRC="$SCRIPT_DIR/plymouth-theme/p3r-p5x-reload"
PLY_DST="/usr/share/plymouth/themes/p3r-p5x-reload"
PRESET_FILE="/etc/mkinitcpio.d/linux.preset"
CMDLINE_FILE="/etc/kernel/cmdline"
PLY_CONF="/etc/plymouth/plymouthd.conf"

echo "=== [1/5] Backup konfigurasi sebelumnya ke $BACKUP_DIR ==="
mkdir -p "$BACKUP_DIR"
for f in "$PRESET_FILE" "$CMDLINE_FILE" "$PLY_CONF"; do
    base="$(basename "$f")"
    if [[ -f "$f" && ! -f "$BACKUP_DIR/$base" ]]; then
        cp -a "$f" "$BACKUP_DIR/$base"
        echo "  -> Backup tersimpan: $BACKUP_DIR/$base"
    fi
done

echo "=== [2/5] Memasang UKI Boot Splash BMP (Persona 3 Reload x P5X) ==="
install -Dm644 "$BMP_SRC" "$BMP_DST"
if grep -q -- '--splash ' "$PRESET_FILE"; then
    sed -i -E "s|--splash [^\" ]+|--splash $BMP_DST|g" "$PRESET_FILE"
else
    sed -i -E "s|^default_options=\"(.*)\"|default_options=\"--splash $BMP_DST \1\"|" "$PRESET_FILE"
fi
echo "  -> $PRESET_FILE diperbarui:"
grep -E 'default_options' "$PRESET_FILE"

echo "=== [3/5] Memasang tema Plymouth animasi (p3r-p5x-reload) ==="
rm -rf "$PLY_DST"
cp -a "$PLY_SRC" "$PLY_DST"
chown -R root:root "$PLY_DST"
plymouth-set-default-theme p3r-p5x-reload
echo "  -> Tema Plymouth aktif: $(plymouth-set-default-theme)"

echo "=== [4/5] Memastikan parameter quiet splash di $CMDLINE_FILE ==="
current_cmdline="$(tr '\n' ' ' < "$CMDLINE_FILE" | sed -E 's/[[:space:]]+/ /g; s/^ | $//g')"
for flag in quiet splash loglevel=3 rd.udev.log_level=3 vt.global_cursor_default=0; do
    if ! grep -qw "$flag" <<< "$current_cmdline"; then
        current_cmdline="$current_cmdline $flag"
    fi
done
printf '%s\n' "$current_cmdline" > "$CMDLINE_FILE"
echo "  -> $CMDLINE_FILE:"
cat "$CMDLINE_FILE"

echo "=== [5/5] Rebuild Unified Kernel Image (mkinitcpio -P) ==="
mkinitcpio -P

echo ""
echo "Selesai! Tema UKI + Plymouth animasi Persona 3 Reload x P5X sudah terpasang."
echo "Silakan reboot untuk melihat hasilnya. Untuk kembali ke konfigurasi sebelumnya, jalankan:"
echo "  sudo $SCRIPT_DIR/uninstall.sh"
