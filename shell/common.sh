# Shared by bash and zsh, so only use syntax that works in both.

# ---- PATH ----
case ":$PATH:" in
    *":$HOME/.local/bin:"*) ;;
    *) export PATH="$HOME/.local/bin:$PATH" ;;
esac

# ---- Editor ----
if command -v nvim >/dev/null 2>&1; then
    export EDITOR=nvim
else
    export EDITOR=vim
fi
export VISUAL="$EDITOR"

# ---- Files and navigation ----
if ls --color=auto -d . >/dev/null 2>&1; then
    alias ls='ls --color=auto'
else
    alias ls='ls -G'
fi
alias l='ls -lah'
alias ll='ls -lh'
alias la='ls -lAh'
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias -- -='cd -'
alias c='clear'
alias ct='clear; tree'
alias ta='tmux attach'

# ---- Git ----
alias ga='git add'
alias gaa='git add --all'
alias gb='git branch'
alias gba='git branch --all'
alias gbd='git branch --delete'
alias gc='git commit --verbose'
alias gcb='git checkout -b'
alias gcl='git clone --recurse-submodules'
alias gco='git checkout'
alias gm='git merge'
alias gp='git push'
alias gst='git status'

# ---- Functions ----
# Parallel make, 10 jobs by default: makep [jobs] [make args]
makep() {
    local jobs=10
    case "${1:-}" in
        [1-9]*) jobs=$1; shift ;;
    esac
    make -j"$jobs" "$@"
}

extract() {
    case "$1" in
        *.zip) unzip "$1" ;;
        *.tar | *.tar.* | *.tgz | *.tbz2 | *.txz) tar -xf "$1" ;;
        *.gz) gunzip -k "$1" ;;
        *) echo "extract: unknown archive: $1" >&2; return 1 ;;
    esac
}

# ---- Machine specific, not tracked ----
if [ -f "$HOME/.shell.local" ]; then
    . "$HOME/.shell.local"
fi
