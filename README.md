# dotfiles

zsh on the Mac, bash on clusters. Both load `shell/common.sh`.
Neovim uses the same config and plugin versions everywhere.

## Setup

Move existing files out of the way first, `ln` will not overwrite them.

Everywhere:

```sh
git clone https://github.com/NickvonWit/dotfiles.git ~/.dotfiles
mkdir -p ~/.config
ln -s ~/.dotfiles/nvim/.config/nvim ~/.config/nvim
ln -s ~/.dotfiles/tmux/.config/tmux ~/.config/tmux
ln -s ~/.dotfiles/git/.config/git ~/.config/git
ln -s ~/.dotfiles/vim/.vimrc ~/.vimrc
```

Clusters:

```sh
ln -s ~/.dotfiles/bash/.bashrc ~/.bashrc
ln -s ~/.dotfiles/bash/.bash_profile ~/.bash_profile
```

Mac:

```sh
git -C ~/.dotfiles submodule update --init
brew install tree-sitter-cli
ln -s ~/.dotfiles/zsh/.zshrc ~/.zshrc
ln -s ~/.dotfiles/zsh/.p10k.zsh ~/.p10k.zsh
ln -s ~/.dotfiles/ghostty/.config/ghostty ~/.config/ghostty
ln -s ~/.dotfiles/clang/.clang-format ~/.clang-format
```

## Machine specific settings

Put modules, scratch paths and private aliases in `~/.shell.local`. It is not tracked.

If x86 and ARM nodes share a home directory, add this so plugins and parsers stay separate:

```sh
alias nvim='XDG_DATA_HOME="$HOME/.local/share/$(uname -m)" nvim'
```

## Neovim plugins

Versions are pinned in `lazy-lock.json`.

* New machine: start `nvim` on a node with internet access.
* After `git pull`: run `:Lazy restore`.
* To update: run `:Lazy update` on the Mac, test it, then commit `lazy-lock.json`.

Without the tree-sitter CLI, languages that Neovim has no parser for use regex highlighting.
