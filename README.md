# 🌸 Sakura Midnight Terminal

[![Kitty](https://img.shields.io/badge/Kitty-0.51%2B-45A2BC)](https://sw.kovidgoyal.net/kitty/)
[![Zsh](https://img.shields.io/badge/Shell-Zsh-7FD4E8)](https://www.zsh.org/)
[![Starship](https://img.shields.io/badge/Prompt-Starship-E5A5B1)](https://starship.rs/)
[![Fastfetch](https://img.shields.io/badge/Info-fastfetch-D99BC2)](https://github.com/fastfetch-cli/fastfetch)
[![License: MIT](https://img.shields.io/badge/License-MIT-FFF0F5?labelColor=533460)](LICENSE)

A frosted-glass **Kitty** terminal themed after `Anime-Girl1.png` — midnight navy, ocean cyan and sakura pink, with the anime artwork glowing softly behind a translucent, borderless window.

![Sakura Midnight Glass Terminal](screenshots/sakura-glass.png)

## ✨ Features

- **Borderless frosted glass** — no title bar, no tab bar, translucent + blurred background
- **Anime glass layer** — `Anime-Girl1.png` as a softly blurred, semi-transparent Kitty background
- **Palette sampled from the artwork** — 16 colors for a cohesive look across CLI tools
- **Starship prompt** — cyan path, 🌸 git branch, rose status, sakura `❯`
- **Themed fastfetch** — automatically greets you in interactive terminals
- **One-command installer** with automatic backups of your existing configs

## 📋 Requirements

- Linux (tested on KDE Wayland)
- [Kitty](https://sw.kovidgoyal.net/kitty/) `0.51+` (`background_blur`, `window_border_radius`)
- [Zsh](https://www.zsh.org/), [Starship](https://starship.rs/), [fastfetch](https://github.com/fastfetch-cli/fastfetch)
- [JetBrainsMono Nerd Font](https://www.nerdfonts.com/)
- A compositor for transparency (KDE/GNOME on Wayland, or Picom on X11)

## 🚀 Quick Install

```bash
git clone https://github.com/Akif123456789/terminal-backup.git
cd terminal-backup
./install.sh
```

The installer backs up existing configs to `*.bak`, then copies:

| Source | Destination |
|---|---|
| `kitty/kitty.conf` | `~/.config/kitty/kitty.conf` |
| `kitty/anime-girl1-glass.png` | `~/.config/kitty/anime-girl1-glass.png` |
| `starship/starship.toml` | `~/.config/starship.toml` |
| `fastfetch/config.jsonc` | `~/.config/fastfetch/config.jsonc` |
| `zsh/.zshrc` | `~/.zshrc` |

Reload Kitty with `Ctrl + Shift + F5`, then run `exec zsh`.

### Manual install

```bash
mkdir -p ~/.config/kitty ~/.config/fastfetch
cp kitty/kitty.conf ~/.config/kitty/
cp kitty/anime-girl1-glass.png ~/.config/kitty/
cp starship/starship.toml ~/.config/starship.toml
cp fastfetch/config.jsonc ~/.config/fastfetch/config.jsonc
cp zsh/.zshrc ~/.zshrc   # back up your existing .zshrc first
```

## 🎛 Customization

- **Transparency at runtime:** `Ctrl+Shift+A>m` (more opaque) / `Ctrl+Shift+A>l` (more transparent)
- **More/less glass:** edit `background_opacity` in `~/.config/kitty/kitty.conf` and the alpha of `anime-girl1-glass.png`
- **Regenerate the glass layer** with a different opacity (here `0.45`):

```bash
magick Anime-Girl1.png -resize 2560x -channel RGB -blur 0x5 +channel \
  -alpha set -channel A -evaluate multiply 0.45 +channel \
  kitty/anime-girl1-glass.png
```

- **Best glass effect:** also set `Anime-Girl1.png` as your desktop wallpaper so it shows through the terminal.
- **Show the bars again:** set `tab_bar_style powerline` and `hide_window_decorations no` in `kitty/kitty.conf`.

## 🎨 Palette

| Color | Hex | Used for |
|---|---|---|
| Midnight Navy | `#0E1431` | Background |
| Indigo Night | `#24305A` | color8 |
| Deep Ocean | `#20648D` | Blue |
| Ocean Cyan | `#45A2BC` | Borders, accents |
| Bright Cyan | `#7FD4E8` | Directory, fastfetch keys |
| Dusty Plum | `#533460` | Selection, active tab |
| Rose Red | `#C34D65` | Red, errors |
| Dusty Pink | `#A96B8D` | Separators, inactive tabs |
| Soft Sakura | `#E1A4B2` | color3 |
| Sakura Pink | `#E5A5B1` | Cursor, prompt, logo |
| Moonlit Sakura | `#F2D6E2` | Foreground |
| Sakura White | `#FFF0F5` | Bright white |

## 📸 Screenshots

- [Sakura Midnight glass terminal](screenshots/sakura-glass.png)
- Legacy Emerald theme: [compact](screenshots/legacy/emerald-terminal.png) · [full view](screenshots/legacy/terminal-full.png)

## 🙏 Credits

The anime artwork `Anime-Girl1.png` is included as the visual reference for this theme and remains the property of its original artist. Built with Kitty, Starship, fastfetch and Zsh.

## 📄 License

[MIT](LICENSE) © 2026 ali
