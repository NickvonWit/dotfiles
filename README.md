# dotfiles

zsh on the Mac, bash on clusters. Both load `shell/common.sh`.
Neovim uses the same config and plugin versions everywhere.

## Setup

```sh
git clone https://github.com/NickvonWit/dotfiles.git ~/.dotfiles
~/.dotfiles/install.sh
```

On the Mac, install the tools too:

```sh
brew bundle --no-upgrade --file ~/.dotfiles/Brewfile
```

`install.sh` links configs and downloads the pinned tmux plugins, and on the Mac also the zsh plugins.
Run it again after `git pull` if plugin versions changed.
It skips real files. Move what you need from them to `~/.shell.local`, rename them and run it again.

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

Saving formats new files completely, and only your changed lines in files tracked by git.
For Python on clusters, install `ruff` yourself, e.g. `pip install --user ruff`.
For Bash on clusters, run `:MasonInstall shfmt shellcheck bash-language-server` (the last one needs `npm`).

Without the tree-sitter CLI, languages that Neovim has no parser for use regex highlighting.
