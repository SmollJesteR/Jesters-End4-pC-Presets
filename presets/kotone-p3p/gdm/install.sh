#!/usr/bin/env bash
set -euo pipefail

if [[ "${EUID}" -ne 0 ]]; then
    echo "Menjalankan ulang dengan sudo..."
    exec sudo "$0" "$@"
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="/etc/p3p-femc-gdm-backup"
GRESOURCE="/usr/share/gnome-shell/gnome-shell-theme.gresource"
STOCK_BACKUP="$BACKUP_DIR/gnome-shell-theme.gresource.orig"
DCONF_DST="/etc/dconf/db/gdm.d/99-p3p-femc"
LOGO_DST="/usr/share/pixmaps/p3p-femc-gdm-logo.png"
TARGET_USER="${SUDO_USER:-smoll}"

if ! command -v gresource >/dev/null 2>&1 || ! command -v glib-compile-resources >/dev/null 2>&1; then
    echo "Error: gresource / glib-compile-resources tidak ditemukan (install glib2-devel)." >&2
    exit 1
fi

echo "=== [1/5] Backup gnome-shell-theme.gresource & AccountsService ==="
mkdir -p "$BACKUP_DIR"
# Always preserve the pristine upstream resource before our first patch.
# If we're re-running on an already-patched gresource, use our backup as base unless gnome-shell was upgraded!
BASE_GRESOURCE="$GRESOURCE"
if gresource list "$GRESOURCE" | grep -q "p3p-femc-bg.jpg"; then
    if [[ -f "$STOCK_BACKUP" ]]; then
        BASE_GRESOURCE="$STOCK_BACKUP"
        echo "  -> Menggunakan backup upstream tersimpan: $STOCK_BACKUP"
    else
        echo "  -> Peringatan: gresource sudah dipatch sebelumnya, melanjutkan dari file saat ini."
    fi
else
    cp -a "$GRESOURCE" "$STOCK_BACKUP"
    echo "  -> Backup upstream tersimpan: $STOCK_BACKUP"
fi

echo "=== [2/5] Ekstrak & kompilasi ulang gnome-shell-theme.gresource (P3P FeMC) ==="
TMPDIR="$(mktemp -d)"
trap 'rm -rf "$TMPDIR"' EXIT
THEME_DIR="$TMPDIR/theme"
mkdir -p "$THEME_DIR"

# Extract every resource from current upstream gnome-shell-theme.gresource
mapfile -t RES_LIST < <(gresource list "$BASE_GRESOURCE")
XML_FILE="$TMPDIR/gnome-shell-theme.gresource.xml"
{
    echo '<?xml version="1.0" encoding="UTF-8"?>'
    echo '<gresources>'
    echo '  <gresource prefix="/org/gnome/shell/theme">'
} > "$XML_FILE"

for res in "${RES_LIST[@]}"; do
    rel="${res#/org/gnome/shell/theme/}"
    mkdir -p "$THEME_DIR/$(dirname "$rel")"
    gresource extract "$BASE_GRESOURCE" "$res" > "$THEME_DIR/$rel"
    echo "    <file>${rel}</file>" >> "$XML_FILE"
done

# Inject our P3P FeMC Dark Hour background image
cp -f "$SCRIPT_DIR/assets/p3p-femc-bg.jpg" "$THEME_DIR/p3p-femc-bg.jpg"
echo "    <file>p3p-femc-bg.jpg</file>" >> "$XML_FILE"

# Append P3P FeMC GDM CSS overrides to both dark & light stylesheets cleanly
for css in gnome-shell-dark.css gnome-shell-light.css; do
    if [[ -f "$THEME_DIR/$css" ]]; then
        printf '\n' >> "$THEME_DIR/$css"
        cat "$SCRIPT_DIR/p3p-femc-gdm.css" >> "$THEME_DIR/$css"
    fi
done

{
    echo '  </gresource>'
    echo '</gresources>'
} >> "$XML_FILE"

glib-compile-resources --sourcedir="$THEME_DIR" --target="$TMPDIR/gnome-shell-theme.gresource" "$XML_FILE"
install -Dm644 "$TMPDIR/gnome-shell-theme.gresource" "$GRESOURCE"
echo "  -> Berhasil mengompilasi & memasang $GRESOURCE"

echo "=== [3/5] Memasang logo Gekkoukan & konfigurasi dconf GDM ==="
install -Dm644 "$SCRIPT_DIR/assets/p3p-femc-gdm-logo.png" "$LOGO_DST"
install -Dm644 "$SCRIPT_DIR/99-p3p-femc" "$DCONF_DST"
dconf update
echo "  -> dconf GDM diperbarui (accent=pink, dark mode, logo Gekkoukan)"

echo "=== [4/5] Memasang avatar Kotone untuk akun $TARGET_USER di GDM ==="
ACC_ICON_DIR="/var/lib/AccountsService/icons"
ACC_USER_FILE="/var/lib/AccountsService/users/$TARGET_USER"
mkdir -p "$ACC_ICON_DIR" /var/lib/AccountsService/users
if [[ -f "$ACC_USER_FILE" && ! -f "$BACKUP_DIR/user-$TARGET_USER" ]]; then
    cp -a "$ACC_USER_FILE" "$BACKUP_DIR/user-$TARGET_USER"
fi
install -Dm644 "$SCRIPT_DIR/assets/kotone_avatar.png" "$ACC_ICON_DIR/$TARGET_USER"
if [[ -f "$ACC_USER_FILE" ]]; then
    if grep -q '^Icon=' "$ACC_USER_FILE"; then
        sed -i "s|^Icon=.*|Icon=$ACC_ICON_DIR/$TARGET_USER|" "$ACC_USER_FILE"
    else
        printf '\n[User]\nIcon=%s\n' "$ACC_ICON_DIR/$TARGET_USER" >> "$ACC_USER_FILE"
    fi
else
    cat > "$ACC_USER_FILE" <<EOF
[User]
Icon=$ACC_ICON_DIR/$TARGET_USER
SystemAccount=false
EOF
fi
echo "  -> Avatar Kotone terpasang untuk $TARGET_USER"

echo "=== [5/5] Verifikasi resource terpasang ==="
gresource list "$GRESOURCE" | grep -E 'p3p-femc-bg|gnome-shell-dark'

echo ""
echo "Selesai! Tema login GDM Persona 3 Portable (FeMC) sudah terpasang."
echo "Log out atau reboot untuk melihat tampilan login GDM barunya."
echo "Catatan: Jika nanti paket gnome-shell di-update via pacman, jalankan ulang skrip ini."
echo "Untuk mengembalikan GDM ke default GNOME, jalankan:"
echo "  sudo $SCRIPT_DIR/uninstall.sh"
