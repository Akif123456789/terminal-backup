# 🌿 Emerald Terminal

A custom Emerald Frosted Glass terminal configuration for Linux.

## Features

- Emerald green terminal color palette
- Transparent Kitty terminal
- JetBrainsMono Nerd Font
- Custom Starship prompt
- Git branch and status indicators
- Minimal Zsh configuration
- Dark forest-inspired appearance

## Requirements

- Linux
- Kitty Terminal
- Zsh
- Starship
- JetBrainsMono Nerd Font
- A compositor (e.g. Picom) for terminal transparency

## Installation

### 1. Clone repository

```bash
git clone YOUR_REPOSITORY_URL
cd kitty_glass_terminal
```

### 2. Install Kitty configuration

```bash
mkdir -p ~/.config/kitty
cp kitty/kitty.conf ~/.config/kitty/
```

### 3. Install Starship configuration

```bash
mkdir -p ~/.config
cp starship/starship.toml ~/.config/starship.toml
```

### 4. Install Zsh configuration

Review `zsh/.zshrc` before copying it. Back up your existing file first:

```bash
cp ~/.zshrc ~/.zshrc.bak
cp zsh/.zshrc ~/.zshrc
```

### 5. Reload

Reload Kitty with `Ctrl + Shift + F5`.

Restart Zsh:

```bash
exec zsh
```

## Theme Colors

| Color | Hex |
|---|---|
| Forest Shadow | `#0E2B10` |
| Deep Forest | `#1A2C19` |
| Moss Green | `#274C19` |
| Leaf Green | `#557936` |
| Emerald | `#79A24C` |
| Lime Glow | `#AFD483` |

## Author

ali

## License

MIT License
# terminal-backup
