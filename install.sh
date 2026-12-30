#!/usr/bin/env bash
# 🌸 Sakura Midnight Terminal — installer
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

backup() {
    local src="$1"
    if [[ -f "$src" && ! -L "$src" ]]; then
        cp -p "$src" "${src}.bak"
        echo "  backed up $src -> ${src}.bak"
    fi
}

install_file() {
    local src="$1" dst="$2"
    mkdir -p "$(dirname "$dst")"
    backup "$dst"
    cp "$src" "$dst"
    echo "  installed $dst"
}

echo "🌸 Installing Sakura Midnight Terminal from $ROOT"

install_file "$ROOT/kitty/kitty.conf"               "$HOME/.config/kitty/kitty.conf"
install_file "$ROOT/kitty/anime-girl1-glass.png"    "$HOME/.config/kitty/anime-girl1-glass.png"
install_file "$ROOT/starship/starship.toml"         "$HOME/.config/starship.toml"
install_file "$ROOT/fastfetch/config.jsonc"         "$HOME/.config/fastfetch/config.jsonc"
install_file "$ROOT/zsh/.zshrc"                     "$HOME/.zshrc"

echo
echo "Done. Reload Kitty with Ctrl+Shift+F5, then run: exec zsh"
