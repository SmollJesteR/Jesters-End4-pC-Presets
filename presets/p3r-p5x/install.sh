#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
WALL_DIR="$HOME/Pictures/Wallpapers"
ASSET_DIR="$WALL_DIR/p3r_p5x"
PRESET_DIR="$HOME/.config/illogical-impulse/presets"
SCHEME_DIR="$HOME/.config/illogical-impulse/schemes"
ICON_DIR="$HOME/.local/share/icons"
QS_DIR="$HOME/.config/quickshell/end4-pC"

echo "=== [1/5] Copying Persona 3 Reload x P5X wallpapers & widget assets ==="
mkdir -p "$WALL_DIR" "$ASSET_DIR" "$PRESET_DIR" "$SCHEME_DIR" "$ICON_DIR"
cp -f "$SCRIPT_DIR/assets/persona-p5x-phantom-code.1920x1080.mp4" "$WALL_DIR/"
for f in "$SCRIPT_DIR"/assets/*.png "$SCRIPT_DIR"/assets/*.webp; do
    [[ -f "$f" ]] && cp -f "$f" "$ASSET_DIR/"
done

echo "=== [2/5] Installing p3r-reload named color scheme ==="
cp -f "$SCRIPT_DIR/p3r-reload.json" "$SCHEME_DIR/p3r-reload.json"

echo "=== [3/5] Installing P3R-DarkHour custom XCursor theme ==="
rm -rf "$ICON_DIR/P3R-DarkHour"
cp -a "$SCRIPT_DIR/cursor/P3R-DarkHour" "$ICON_DIR/"

echo "=== [4/5] Installing P3RxP5X preset JSON (expanding \$HOME) ==="
sed "s|\$HOME|$HOME|g" "$SCRIPT_DIR/P3RxP5X.json" > "$PRESET_DIR/P3RxP5X.json"

echo "=== [5/5] Checking Quickshell multi-sticker & per-preset sync patches ==="
if [[ -d "$QS_DIR" ]]; then
    WIDGETS_QML="$QS_DIR/modules/ii/background/WidgetsLoader.qml"
    if [[ -f "$WIDGETS_QML" ]] && ! grep -q "extraSticker" "$WIDGETS_QML"; then
        cp -a "$WIDGETS_QML" "${WIDGETS_QML}.bak"
        git -C "$QS_DIR" apply "$REPO_ROOT/shared/quickshell-patch/multi-sticker-animated.patch" 2>/dev/null \
            && echo "  -> Applied multi-sticker-animated.patch" \
            || echo "  -> Note: Check shared/quickshell-patch/WidgetsLoader.qml manually."
    else
        echo "  -> Multi-sticker & AnimatedImage support already active."
    fi

    if [[ -f "$QS_DIR/scripts/presets.sh" ]] && ! grep -q "cursorTheme" "$QS_DIR/scripts/presets.sh"; then
        git -C "$QS_DIR" apply "$REPO_ROOT/shared/quickshell-patch/persona-per-preset-sync.patch" 2>/dev/null \
            && echo "  -> Applied persona-per-preset-sync.patch (P3R Sea of Souls animations + cursor sync)" \
            || echo "  -> Note: Check shared/quickshell-patch/persona-per-preset-sync.patch manually."
    else
        echo "  -> Per-preset animation & cursor sync already active."
    fi
else
    echo "  -> end4-pC not found at $QS_DIR; skipping QML/script patches."
fi

echo ""
echo "Done! Apply the preset via end4-pC Settings -> Presets -> P3RxP5X, or run:"
echo "  ~/.config/quickshell/end4-pC/scripts/presets.sh --apply P3RxP5X"
echo ""
echo "Optional: Install the Persona 3 Reload x P5X UKI + Animated Plymouth boot splash:"
echo "  sudo $SCRIPT_DIR/bootsplash/install.sh"
