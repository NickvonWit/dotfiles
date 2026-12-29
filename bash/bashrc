[ -f /etc/bashrc ] && . /etc/bashrc

# Leave scripts and batch jobs alone
[[ $- != *i* ]] && return

# ---- History ----
HISTSIZE=50000
HISTFILESIZE=50000
HISTCONTROL=ignoreboth
shopt -s histappend checkwinsize
shopt -s autocd 2>/dev/null # needs bash 4

# ---- Prompt: user@host dir (branch) $ ----
__git_branch() {
    local branch
    branch=$(git symbolic-ref --short HEAD 2>/dev/null) && printf ' (%s)' "$branch"
}
PS1='\[\e[32m\]\u@\h\[\e[0m\] \[\e[34m\]\w\[\e[33m\]$(__git_branch)\[\e[0m\] \$ '

# ---- Completion and keys ----
bind 'set completion-ignore-case on'
bind '"\e[A": history-search-backward'
bind '"\e[B": history-search-forward'
command -v fzf >/dev/null 2>&1 && eval "$(fzf --bash 2>/dev/null)"

. "${DOTFILES:-$HOME/.dotfiles}/shell/common.sh"
