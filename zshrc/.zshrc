#!/bin/zsh
# ===
# zsh personal config for tito
# ===

# ===
# ENV
# ===


# base paths (shared by every machine)
export XDG_CONFIG_HOME="$HOME/.config"
export DOTFILES="$HOME/dotfiles"
export ZSH="$DOTFILES/zshrc"
export PATH="$HOME/.local/bin:$PATH"
export GOPATH=$HOME/go
export PATH=$PATH:$GOROOT/bin:$GOPATH/bin
export IPYTHONDIR="$XDG_CONFIG_HOME/ipython"

# OS specific config: zshrc.mac or zshrc.linux (env, PATH, EDITOR, plugin dir, OS aliases)
case "$OSTYPE" in
  darwin*) ZSH_OS="mac" ;;
  linux*)  ZSH_OS="linux" ;;
esac
[[ -r "$ZSH/zshrc.$ZSH_OS" ]] && source "$ZSH/zshrc.$ZSH_OS"

# rust and scripts (after the OS file so they keep priority)
export PATH="$HOME/.cargo/bin:$PATH"
export PATH="$XDG_CONFIG_HOME/scripts:$PATH"

# use bat as the pager for man and help pages
if command -v bat >/dev/null; then
export MANPAGER="sh -c 'awk '\''{ gsub(/\x1B\[[0-9;]*m/, \"\", \$0); gsub(/.\x08/, \"\", \$0); print }'\'' | bat -p -lman'"
alias -g -- -h='-h 2>&1 | bat --language=help --style=plain'
alias -g -- --help='--help 2>&1 | bat --language=help --style=plain'
fi

export FUNCNEST=100000
# colors in tmux
export TERM="xterm-256color"




# ===
# ALIASES:
# ===

# Dotfiles
alias zshconfig="nvim $ZSH/.zshrc"
alias zshsource="source $ZSH/.zshrc"
alias tmuxconfig="nvim $DOTFILES/tmux/tmux.conf"

# Git
alias gc="git commit -m"
alias gca="git commit -a -m"
alias gp="git push origin HEAD"
alias gpu="git pull origin"
alias gst="git status"
alias glog="git log --graph --topo-order --pretty='%w(100,0,6)%C(yellow)%h%C(bold)%C(black)%d %C(cyan)%ar %C(green)%an%n%C(bold)%C(white)%s %N' --abbrev-commit"
alias gdiff="git diff"
alias gco="git checkout"
alias gb='git branch'
alias gba='git branch -a'
alias gadd='git add'
alias ga='git add -p'
alias gcoall='git checkout -- .'
alias gr='git remote'
alias gre='git reset'

# Dirs. Two for parent. One extra for each extra level. 
alias ..="cd .."
alias ...="cd ../.."
alias ....="cd ../../.."
alias .....="cd ../../../.."
alias ......="cd ../../../../.."

# bat
command -v bat >/dev/null && alias cat="bat"

# remote
alias guernika="ssh -p 22 a0495775@guernika.lab.inf.uc3m.es"

# nmap
alias nm="nmap -sC -sV -oN nmap"

# general
alias cl='clear'
alias t="tmux"
alias f="fzf"
alias nv="nvim"
if command -v lsd >/dev/null; then
  alias ls="lsd" ll="lsd -l" lsa="lsd -la" lst="lsd -t"
fi
alias py="python3"

# OS specific aliases live in zshrc.mac / zshrc.linux


# ===
# PACKAGES:
# ===

# zsh completion system
# NOTE: must run before any tool init below (fzf/zoxide/tv) that registers its own completions via compdef
autoload -Uz compinit
compinit

# fzf
# moonfly (upstream extras/moonfly-fzf.sh), bg left to the terminal, red for matches and pointer
# previous: hl:cyan,info:blue,prompt:green,pointer:magenta,marker:yellow,spinner:cyan,header:blue,border:cyan
export FZF_DEFAULT_OPTS="--color=fg:#b2b2b2,bg:-1,fg+:#e4e4e4,bg+:#262626,gutter:-1,hl:#ff5454,hl+:#ff5454,info:#cfcfb0,prompt:#80a0ff,pointer:#ff5454,marker:#8cc85f,spinner:#36c692,header:#80a0ff,border:#2e2e2e,label:#808080"
command -v fzf >/dev/null && eval "$(fzf --zsh)"

# zoxide
command -v zoxide >/dev/null && { eval "$(zoxide init zsh)"; alias cd="z"; }

# starship
#   change the default config dir
export STARSHIP_CONFIG="$XDG_CONFIG_HOME/starship/starship.toml"
command -v starship >/dev/null && eval "$(starship init zsh)"

# tv
command -v tv >/dev/null && eval "$(tv init zsh)"

# ===
# PLUGINS:
# - without a package manager
# - using carapace for smarter completions
# - fzf-tab for a boxed/colorized completion menu
# - format the completions manually (:completion*)
# ===

# fzf-tab
# NOTE: must load after compinit, but before plugins that wrap zle widgets (autosuggestions, syntax-highlighting)
# ZSH_PLUGIN_DIR is set in the OS file; each plugin lives in $ZSH_PLUGIN_DIR/<name>/<name>.zsh
[[ -r "$ZSH_PLUGIN_DIR/fzf-tab/fzf-tab.zsh" ]] && source "$ZSH_PLUGIN_DIR/fzf-tab/fzf-tab.zsh"

# autosuggestions
[[ -r "$ZSH_PLUGIN_DIR/zsh-autosuggestions/zsh-autosuggestions.zsh" ]] && source "$ZSH_PLUGIN_DIR/zsh-autosuggestions/zsh-autosuggestions.zsh"
# key bindings for autosuggest
bindkey '^w' autosuggest-execute
bindkey '^e' autosuggest-accept
bindkey '^u' autosuggest-toggle
bindkey '^L' vi-forward-word
bindkey '^k' up-line-or-search
bindkey '^j' down-line-or-search

# syntax highlighting
[[ -r "$ZSH_PLUGIN_DIR/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" ]] && source "$ZSH_PLUGIN_DIR/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"

# smarter completions
# NOTE: must be loaded AFTER compinit
export CARAPACE_BRIDGES='zsh'
zstyle ':completion:*' menu select=2
zstyle ':completion:*:descriptions' format '%F{white}[%d]%f'
# moonfly via the terminal ANSI palette: bold blue dirs, turquoise links, green executables. Previous: di=34
export LS_COLORS="di=1;34:fi=15:ln=36:pi=33:so=35:do=33:bd=33:cd=33:ex=1;32"
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}
command -v carapace >/dev/null && source <(carapace _carapace)

# fzf-tab display: boxed popup, bordered, capped to terminal height
zstyle ':fzf-tab:*' fzf-flags '--border' '--height=40%' '--layout=reverse'
# preview pane for file/dir completions, using the same tools already used elsewhere (lsd, bat)
zstyle ':fzf-tab:complete:*:*' fzf-preview 'if [[ -d $realpath ]]; then lsd --color=always $realpath; elif [[ -f $realpath ]]; then bat --color=always --style=numbers --line-range=:200 $realpath; fi'


# ===
# OTHER:
# ===
# fixing the vi mode
bindkey -v
export KEYTIMEOUT=1
bindkey -M viins '^?' backward-delete-char
bindkey -M viins '^H' backward-delete-char
# delete whole line with cmd + backspace
bindkey '^U' backward-kill-line  
