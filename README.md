# dotfiles

Personal macOS dotfiles for zsh, Starship, and Homebrew. The Brewfile tracks shell environment dependencies only.

## Setup

Requires zsh. Verify with `echo $SHELL` — it should show a zsh path. If not, install zsh and set it as your default shell before continuing.

Add this repo's `.zshrc` to your shell:

```sh
echo "source $(pwd)/.zshrc" >> ~/.zshrc
```

This configures: Starship prompt, zsh-autosuggestions, zsh-syntax-highlighting, mise, GPG, bat theme, Homebrew bundle settings, and common git aliases.

Then install packages:

```sh
dotfiles-get-deps
```

## Homebrew

The `Brewfile` tracks shell environment dependencies and is used as the global bundle file. Install with:

- `dotfiles-get-deps` — install all packages from `Brewfile`
