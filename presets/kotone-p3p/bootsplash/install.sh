#!/usr/bin/env bash
set -euo pipefail

if [[ "${EUID}" -ne 0 ]]; then
    echo "Menjalankan ulang dengan sudo..."
    exec sudo "$0" "$@"
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="/etc/p3p-femc-bootsplash-backup"
BMP_SRC="$SCRIPT_DIR/splash-p3p-femc.bmp"
BMP_DST="/usr/share/systemd/bootctl/splash-p3p-femc.bmp"
PLY_SRC="$SCRIPT_DIR/plymouth-theme/p3p-femc-gekkoukan"
PLY_DST="/usr/share/plymouth/themes/p3p-femc-gekkoukan"
PRESET_FILE="/etc/mkinitcpio.d/linux.preset"
CMDLINE_FILE="/etc/kernel/cmdline"
PLY_CONF="/etc/plymouth/plymouthd.conf"

echo "=== [1/5] Backup konfigurasi asli ke $BACKUP_DIR ==="
mkdir -p "$BACKUP_DIR"
for f in "$PRESET_FILE" "$CMDLINE_FILE" "$PLY_CONF"; do
    base="$(basename "$f")"
    if [[ -f "$f" && ! -f "$BACKUP_DIR/$base" ]]; then
        cp -a "$f" "$BACKUP_DIR/$base"
        echo "  -> Backup tersimpan: $BACKUP_DIR/$base"
    fi
done

echo "=== [2/5] Memasang UKI Boot Splash BMP (Gekkoukan P3P FeMC) ==="
install -Dm644 "$BMP_SRC" "$BMP_DST"
if grep -q -- '--splash ' "$PRESET_FILE"; then
    sed -i -E "s|--splash [^\" ]+|--splash $BMP_DST|g" "$PRESET_FILE"
else
    sed -i -E "s|^default_options=\"(.*)\"|default_options=\"--splash $BMP_DST \1\"|" "$PRESET_FILE"
fi
echo "  -> $PRESET_FILE diperbarui:"
grep -E 'default_options' "$PRESET_FILE"

echo "=== [3/5] Memasang tema Plymouth animasi (p3p-femc-gekkoukan) ==="
rm -rf "$PLY_DST"
cp -a "$PLY_SRC" "$PLY_DST"
chown -R root:root "$PLY_DST"
plymouth-set-default-theme p3p-femc-gekkoukan
echo "  -> Tema Plymouth aktif: $(plymouth-set-default-theme)"

echo "=== [4/5] Menambahkan parameter quiet splash ke $CMDLINE_FILE ==="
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
echo "Selesai! Logo boot Gekkoukan P3P FeMC (UKI + Plymouth animasi) sudah terpasang."
echo "Silakan reboot untuk melihat hasilnya. Jika ingin kembali ke default Arch, jalankan:"
echo "  sudo $SCRIPT_DIR/uninstall.sh"
