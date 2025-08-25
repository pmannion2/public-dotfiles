# ------------ Oh My Zsh bootstrap ------------
# Use your existing install location if different:
[ -z "$ZSH" ] && export ZSH="$HOME/.oh-my-zsh"

# (Theme is ignored once Starship initializes, but harmless to keep)
ZSH_THEME="robbyrussell"

# Auto-update frequency (days)
# zstyle ':omz:update' frequency 13

# If pasting URLs gets mangled:
# DISABLE_MAGIC_FUNCTIONS="true"

# Disable colors in ls (handled by eza)
# DISABLE_LS_COLORS="true"

# Disable auto-setting terminal title
# DISABLE_AUTO_TITLE="true"

# ---- Command auto-correction ----
# We’re turning this OFF per your preference:
# ENABLE_CORRECTION="true"

# Show dots while waiting for completion
# COMPLETION_WAITING_DOTS="true"

# Speed up big repos by not checking untracked files as dirty
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# History timestamp format
# HIST_STAMPS="yyyy-mm-dd"

# Custom folder for OMZ (optional)
# ZSH_CUSTOM=/path/to/new-custom-folder

# ------------ Plugins ------------
plugins=(
  git
  fzf
#  fzf-tab  # Sourced manually below
  dotenv
  macos
  zoxide
  extract
#  zsh-autosuggestions  # Sourced manually below
#  zsh-syntax-highlighting  # Sourced manually below
)

source $ZSH/oh-my-zsh.sh

# ------------ User configuration ------------

# Language / locale
export LANG=en_US.UTF-8

# Preferred editor (used by the 'v' keybinding below)
export EDITOR="${EDITOR:-nvim}"  # change to 'vim' if you prefer

# Aliases
alias gs='git status'
alias gp='git pull'
alias gpsh='git push'
alias gpshf='git push -f'
alias gd='git diff'
alias gc='git commit -m'
alias ga='git add -A'
alias gcv='git commit -v'
gstash(){ local msg="${*:-WIP}"; git stash push -u -m "$msg" 2>/dev/null || git stash save -u "$msg"; }
gapply(){ git stash apply "${1:-stash@{0}}"; }
alias se='source_env'
alias dvlt_pull='npx dotenv-vault@latest pull'
alias dvltp_pull='npx dotenv-vault@latest pull production .env'
alias dvlt_push='npx dotenv-vault@latest push'
alias dvltp_push='npx dotenv-vault@latest push production .env'
gtadopt(){ local b="$1"; [ -z "$b" ] && { echo "usage: gtadopt <branch|pr#>"; return 1; }; if [[ "$b" =~ ^[0-9]+$ ]]; then gh pr checkout "$b" || return 1; b="$(git rev-parse --abbrev-ref HEAD)"; else git fetch origin && (git checkout -B "$b" "origin/$b" || git checkout "$b") || return 1; fi; (gt branch track "$b" --parent main || gt track main || true); (gt move --onto main || gt upstack onto main || true); gt restack || true; }

# Fast directory switching (zoxide)
eval "$(zoxide init zsh)"

# ------------ History settings ------------
HISTSIZE=10000
SAVEHIST=10000
HISTFILE=~/.zsh_history
setopt inc_append_history   # write each command as entered
setopt share_history        # share across terminals
# nicer history behavior
setopt HIST_IGNORE_ALL_DUPS HIST_FIND_NO_DUPS HIST_REDUCE_BLANKS HIST_VERIFY EXTENDED_HISTORY

# ------------ Completion tweaks ------------
# Faster, selectable menu
zstyle ':completion:*' menu select=2
# Case-insensitive & partial/dotted matches
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}' 'r:|[._-]=* r:|=*'

# ------------ Prompt (Starship) ------------
eval "$(starship init zsh)"

# ------------ PATH & tools ------------
# pipx (Python package installer)
if [[ -d "$HOME/.local/bin" ]]; then
    export PATH="$PATH:$HOME/.local/bin"
fi

# Fabric bootstrap (if present)
if [[ -f "$HOME/.config/fabric/fabric-bootstrap.inc" ]]; then
    source "$HOME/.config/fabric/fabric-bootstrap.inc"
fi
# Java (Homebrew OpenJDK)
if [[ -d "/opt/homebrew/opt/openjdk@17/bin" ]]; then
    export PATH="/opt/homebrew/opt/openjdk@17/bin:$PATH"
fi

# GitKraken CLI
if command -v gitkraken-cli &> /dev/null; then
    unalias gk 2>/dev/null
    alias gk='gitkraken-cli'
fi

# LM Studio CLI (if installed)
if [[ -d "$HOME/.lmstudio/bin" ]]; then
    export PATH="$PATH:$HOME/.lmstudio/bin"
fi

# Windsurf Editor (if installed)
if [[ -d "$HOME/.codeium/windsurf/bin" ]]; then
    export PATH="$HOME/.codeium/windsurf/bin:$PATH"
fi

# Task Master aliases (if you use task-master)
# alias tm='task-master'
# alias taskmaster='task-master'

# xxh (SSH with your shell) - example alias
# alias xxh-vm='xxh your-vm ++copy-method scp'

# ------------ Completions & extras ------------
# gt (yargs) completions
# compdef gt
###-begin-gt-completions-###
_gt_yargs_completions() {
  local reply
  local si=$IFS
  IFS=$'\n' reply=($(COMP_CWORD="$((CURRENT-1))" COMP_LINE="$BUFFER" COMP_POINT="$CURSOR" gt --get-yargs-completions "${words[@]}"))
  IFS=$si
  _describe 'values' reply
}
compdef _gt_yargs_completions gt
###-end-gt-completions-###

# AsyncAPI CLI Autocomplete (if installed)
if [[ -f "$HOME/Library/Caches/@asyncapi/cli/autocomplete/zsh_setup" ]]; then
    source "$HOME/Library/Caches/@asyncapi/cli/autocomplete/zsh_setup"
fi

# fzf shell integration (if installed by its installer)
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

# Safer delete
alias rm='trash'

# Ripgrep + fzf file finder with preview (bat)
fff() {
  rg --line-number "$1" \
    | sort -t':' -k1,1 -k2,2n \
    | fzf --ansi \
          --delimiter ':' \
          --tiebreak=index \
          --preview 'bat --style=numbers --color=always {1} --highlight-line {2}'
}

# ------------ eza (ls) aliases - consistent ------------
# ensure we don't carry over old definitions
unalias ls ll la 2>/dev/null
alias ls='eza --icons=auto --group-directories-first'
alias ll='eza -lh --icons=auto --group-directories-first'
alias la='eza -lha --icons=auto --group-directories-first'

# ------------ Vi mode in the shell ------------
bindkey -v                                   # enable vi keybindings

# 'jk' to leave insert mode (like <Esc>)
bindkey -M viins 'jk' vi-cmd-mode

# Make 'jk' feel instant (units = hundredths of a second)
KEYTIMEOUT=15

# Cursor shape: block (normal/vicmd) vs bar (insert)
function zle-keymap-select {
  if [[ $KEYMAP == vicmd ]]; then printf '\e[2 q'; else printf '\e[6 q'; fi
}
zle -N zle-keymap-select
function zle-line-init { zle -K viins; zle-keymap-select }
zle -N zle-line-init

# Do NOT clobber other preexec hooks (Starship, etc.)
autoload -Uz add-zsh-hook
cursor_preexec() { printf '\e[6 q' }    # ensure bar cursor when a command starts
add-zsh-hook preexec cursor_preexec
# If you use tmux, use this instead:
# cursor_preexec() { printf '\ePtmux;\e\e[6 q\e\\' }; add-zsh-hook preexec cursor_preexec

# Edit current command in $EDITOR with 'v' (in normal mode)
autoload -Uz edit-command-line
zle -N edit-command-line
# --- Completion system (init BEFORE fzf-tab, AFTER any zstyle/fpath tweaks) ---
autoload -Uz compinit
compinit
bindkey -M vicmd 'v' edit-command-line

# fzf widgets available in both vi maps
bindkey -M viins '^R' fzf-history-widget
bindkey -M vicmd '^R' fzf-history-widget
bindkey -M viins '^T' fzf-file-widget
bindkey -M vicmd '^T' fzf-file-widget

# zsh-autosuggestions: accept with Ctrl-F (insert mode)
bindkey -M viins '^F' autosuggest-accept

# ------------ Manual Plugin Loading for NixOS ------------
# Load plugins manually since they're installed system-wide by NixOS
# These paths are auto-generated by NixOS, so we use pattern matching

# ZSH Autosuggestions
for f in /nix/store/*-zsh-autosuggestions-*/share/zsh-autosuggestions/zsh-autosuggestions.zsh; do
    [[ -f "$f" ]] && source "$f" && break
done

# ZSH Syntax Highlighting (load last)
for f in /nix/store/*-zsh-syntax-highlighting-*/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh; do
    [[ -f "$f" ]] && source "$f" && break
done

# FZF Tab
for f in /nix/store/*-zsh-fzf-tab-*/share/fzf-tab/fzf-tab.plugin.zsh; do
    [[ -f "$f" ]] && source "$f" && break
done

test -e "${HOME}/.iterm2_shell_integration.zsh" && source "${HOME}/.iterm2_shell_integration.zsh" || true
