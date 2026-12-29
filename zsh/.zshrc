# Must stay at the top, prints the prompt before the rest has loaded
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
    source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

DOTFILES="${DOTFILES:-$HOME/.dotfiles}"

# ---- History ----
HISTFILE="$HOME/.zsh_history"
HISTSIZE=50000
SAVEHIST=50000
setopt extended_history hist_ignore_dups hist_ignore_space hist_verify share_history

# ---- Navigation ----
setopt auto_cd auto_pushd pushd_ignore_dups interactive_comments

# ---- Completion ----
autoload -Uz compinit && compinit
zstyle ':completion:*' menu select
# Ignore case, and treat - and _ as the same
zstyle ':completion:*' matcher-list 'm:{a-zA-Z-_}={A-Za-z_-}' 'r:|=*' 'l:|=* r:|=*'

# ---- Keys ----
bindkey -e
autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
for key in '^[[A' '^[OA'; do bindkey "$key" up-line-or-beginning-search; done
for key in '^[[B' '^[OB'; do bindkey "$key" down-line-or-beginning-search; done
unset key
bindkey '^[[H' beginning-of-line
bindkey '^[[F' end-of-line
bindkey '^[[3~' delete-char
bindkey '^[[1;5C' forward-word
bindkey '^[[1;5D' backward-word
(( $+commands[fzf] )) && source <(fzf --zsh 2>/dev/null)

source "$DOTFILES/shell/common.sh"

# ---- Prompt and plugins (git submodules) ----
if [[ -r "$DOTFILES/zsh/plugins/powerlevel10k/powerlevel10k.zsh-theme" ]]; then
    source "$DOTFILES/zsh/plugins/powerlevel10k/powerlevel10k.zsh-theme"
    source "$DOTFILES/zsh/.p10k.zsh"
    source "$DOTFILES/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh"
    bindkey '^ ' autosuggest-accept
    # Has to be loaded last
    source "$DOTFILES/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
else
    PROMPT='%F{green}%n@%m%f %F{blue}%~%f %# '
fi
