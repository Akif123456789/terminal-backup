# 🌸 Sakura Midnight — minimal Zsh configuration

export TERM="xterm-256color"

# History
HISTFILE="$HOME/.zsh_history"
HISTSIZE=10000
SAVEHIST=10000
setopt HIST_IGNORE_DUPS
setopt SHARE_HISTORY

# Emacs-style keybindings
bindkey -e

# Completions
autoload -Uz compinit
compinit

# Starship prompt
eval "$(starship init zsh)"

# Sakura Midnight welcome (interactive TTY only)
if [[ -o interactive && -t 1 ]] && command -v fastfetch >/dev/null; then
  fastfetch
fi

# Aliases
alias ll='ls -lah'
alias gs='git status'
alias gl='git log --oneline --graph --decorate'
