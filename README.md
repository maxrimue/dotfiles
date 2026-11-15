# dotfiles

Personal macOS dotfiles for zsh, Starship, and Homebrew. The Brewfile tracks shell environment dependencies only.

## Setup

Requires Homebrew and zsh. Verify with `echo $SHELL` — it should show a zsh path. If not, install zsh and set it as your default shell before continuing.

Install like this:

```sh
./install.sh
```

This configures and installs: shared, de-duplicated command history, Starship prompt, zsh-autosuggestions, zsh-syntax-highlighting, mise, GPG, bat theme, and common git aliases.
