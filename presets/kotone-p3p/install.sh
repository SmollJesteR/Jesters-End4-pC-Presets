#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
WALL_DIR="$HOME/Pictures/Wallpapers"
ASSET_DIR="$WALL_DIR/kotone_p3p"
PRESET_DIR="$HOME/.config/illogical-impulse/presets"
SCHEME_DIR="$HOME/.config/illogical-impulse/schemes"
QS_DIR="$HOME/.config/quickshell/end4-pC"

echo "=== [1/4] Copying Kotone P3P wallpapers & widget assets ==="
mkdir -p "$WALL_DIR" "$ASSET_DIR" "$PRESET_DIR" "$SCHEME_DIR"
cp -f "$SCRIPT_DIR/assets/kotone-shiomi-persona-3.1920x1080.mp4" "$WALL_DIR/"
for f in "$SCRIPT_DIR"/assets/*.png "$SCRIPT_DIR"/assets/*.webp; do
    [[ -f "$f" ]] && cp -f "$f" "$ASSET_DIR/"
done

echo "=== [2/4] Installing p3p-femc named color scheme ==="
cp -f "$SCRIPT_DIR/p3p-femc.json" "$SCHEME_DIR/p3p-femc.json"

echo "=== [3/4] Installing P3P preset JSON (expanding \$HOME) ==="
sed "s|\$HOME|$HOME|g" "$SCRIPT_DIR/P3P.json" > "$PRESET_DIR/P3P.json"

echo "=== [4/4] Checking Quickshell multi-sticker + AnimatedImage support ==="
WIDGETS_QML="$QS_DIR/modules/ii/background/WidgetsLoader.qml"
if [[ -f "$WIDGETS_QML" ]]; then
    if grep -q "extraSticker" "$WIDGETS_QML"; then
        echo "  -> Multi-sticker & AnimatedImage support already present in WidgetsLoader.qml"
    else
        cp -a "$WIDGETS_QML" "${WIDGETS_QML}.bak"
        if git -C "$QS_DIR" apply --check "$REPO_ROOT/shared/quickshell-patch/multi-sticker-animated.patch" 2>/dev/null; then
            git -C "$QS_DIR" apply "$REPO_ROOT/shared/quickshell-patch/multi-sticker-animated.patch"
            echo "  -> Applied multi-sticker-animated.patch cleanly (backup at WidgetsLoader.qml.bak)"
        else
            echo "  -> Note: Could not auto-apply git patch; check shared/quickshell-patch/WidgetsLoader.qml manually."
        fi
    fi
else
    echo "  -> end4-pC not found at $QS_DIR; skipping QML patch."
fi

echo ""
echo "Done! Apply the preset via end4-pC Settings -> Presets -> P3P, or run:"
echo "  ~/.config/quickshell/end4-pC/scripts/presets.sh --apply P3P"
