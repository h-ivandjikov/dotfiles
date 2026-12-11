# Homebrew first: /etc/paths puts /opt/homebrew/bin last, so `#!/usr/bin/env bash`
# would pick macOS's bash 3.2 instead of the Homebrew bash 5.x.
export PATH="/opt/homebrew/bin:/opt/homebrew/sbin:$PATH"

# Load autocompletions
autoload -Uz compinit
compinit -u

# Set Neovim as default editor
export EDITOR="nvim"

# Better autocompletions syntax
zstyle ':completion:*' matcher-list \
  'm:{a-zA-Z}={A-Za-z}' \
  'r:|[._-]=* r:|=*'
zstyle ':completion:*' menu select
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"

# Enable vim mode in shell
bindkey -v

# Adds CTRL + / keybind to send "fg" command
send-fg() {
    BUFFER="fg"
    zle accept-line
}
zle -N send-fg

bindkey -M viins '^_' send-fg
bindkey -M vicmd '^_' send-fg

# Neovim alias
alias n="nvim"

# Reload shell alias
alias reload="source ~/.zshrc"

# Options
setopt AUTOCD
setopt SHARE_HISTORY
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_FIND_NO_DUPS
setopt INTERACTIVE_COMMENTS
setopt EXTENDED_GLOB

# Better ls
alias ls="eza"

# Better cd
eval "$(zoxide init --cmd cd zsh)"

# Load prompt config
if [ "$TERM_PROGRAM" != "Apple_Terminal" ]; then
  eval "$(oh-my-posh init zsh --config ~/.dotfiles/oh-my-posh/.config/oh-my-posh/mytheme.omp.toml)"
fi

### Added by Zinit's installer
if [[ ! -f $HOME/.local/share/zinit/zinit.git/zinit.zsh ]]; then
    print -P "%F{33} %F{220}Installing %F{33}ZDHARMA-CONTINUUM%F{220} Initiative Plugin Manager (%F{33}zdharma-continuum/zinit%F{220})…%f"
    command mkdir -p "$HOME/.local/share/zinit" && command chmod g-rwX "$HOME/.local/share/zinit"
    command git clone https://github.com/zdharma-continuum/zinit "$HOME/.local/share/zinit/zinit.git" && \
        print -P "%F{33} %F{34}Installation successful.%f%b" || \
        print -P "%F{160} The clone has failed.%f%b"
fi

source "$HOME/.local/share/zinit/zinit.git/zinit.zsh"
autoload -Uz _zinit
(( ${+_comps} )) && _comps[zinit]=_zinit

# Load a few important annexes, without Turbo
# (this is currently required for annexes)
zinit light-mode for \
    zdharma-continuum/zinit-annex-as-monitor \
    zdharma-continuum/zinit-annex-bin-gem-node \
    zdharma-continuum/zinit-annex-patch-dl \
    zdharma-continuum/zinit-annex-rust \
    zdharma-continuum/fast-syntax-highlighting \
    zsh-users/zsh-autosuggestions

### End of Zinit's installer chunk

# Generated for envman. Do not edit.
[ -s "$HOME/.config/envman/load.sh" ] && source "$HOME/.config/envman/load.sh"
export PATH="$HOME/.go/bin:$PATH"
