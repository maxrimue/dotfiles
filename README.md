# dotfiles

Personal macOS dotfiles for zsh, Starship, and Homebrew.

## Setup

Requires zsh. Verify with `echo $SHELL` — it should show a zsh path. If not, install zsh and set it as your default shell before continuing.

Add this repo's `.zshrc` to your shell:

```sh
echo "source $(pwd)/.zshrc" >> ~/.zshrc
```

This configures: Starship prompt, zsh-autosuggestions, zsh-syntax-highlighting, mise, GPG, bat theme, Homebrew bundle settings, and common git aliases.

Then install packages:

```sh
load-homebrew
```

## Homebrew

The `Brewfile` is used as the global bundle file. Two shell functions manage it:

- `persist-homebrew` — dump current Homebrew state to `Brewfile`
- `load-homebrew` — install all packages from `Brewfile`
