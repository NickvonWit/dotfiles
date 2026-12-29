#!/bin/bash
# Links the configs into place. Safe to run again, never overwrites real files.
set -eu
cd "$(dirname "$0")"

link() {
    if [ -e "$HOME/$2" ] && [ ! -L "$HOME/$2" ]; then
        echo "skipped ~/$2, a real file is in the way"
        return
    fi
    mkdir -p "$(dirname "$HOME/$2")"
    ln -sfn "$PWD/$1" "$HOME/$2"
}

link nvim      .config/nvim
link tmux      .config/tmux
link git       .config/git
link vim/vimrc .vimrc
link clang/clang-format .clang-format

if [ "$(uname)" = Darwin ]; then
    git submodule update --init
    link zsh/zshrc          .zshrc
    link zsh/p10k.zsh       .p10k.zsh
    link ghostty            .config/ghostty
    link clang/clang-tidy   .clang-tidy
else
    git submodule update --init tmux/plugins
    link bash/bashrc       .bashrc
    link bash/bash_profile .bash_profile
fi
