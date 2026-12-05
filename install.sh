#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

mkdir -p ~/.config/helix/themes ~/.config/zed/themes

# 1. Link generated theme files
for file in "$REPO_DIR"/dist/helix/*.toml; do
    ln -sf "$file" ~/.config/helix/themes/"$(basename "$file")"
done

for file in "$REPO_DIR"/dist/zed/*.json; do
    ln -sf "$file" ~/.config/zed/themes/"$(basename "$file")"
done

# 2. Backup and link active app configs
link_config() {
    local src="$1"
    local dest="$2"
    if [[ -e "$dest" && ! -L "$dest" ]]; then
        mv "$dest" "${dest}.bak"
        echo "[txakurra-themes] Backed up existing $(basename "$dest") to ${dest}.bak"
    fi
    ln -sf "$src" "$dest"
}

link_config "$REPO_DIR/configs/helix/config.toml" ~/.config/helix/config.toml
link_config "$REPO_DIR/configs/zed/settings.json" ~/.config/zed/settings.json

echo "[txakurra-themes] Installed themes and linked Helix/Zed configs."
echo "To import iTerm2 color presets, run:"
echo "  open \"$REPO_DIR\"/dist/iterm2/*.itermcolors"
