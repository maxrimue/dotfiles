# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Repository Overview

A minimal macOS dotfiles repository. Symlink files manually to their expected locations — there is no install script.

## Setup

The `.zshrc` uses `SCRIPT_PATH="${${(%):-%x}:A:h}"` to locate sibling config files, so it must be sourced for `HOMEBREW_BUNDLE_FILE_GLOBAL` and `STARSHIP_CONFIG` exports to resolve correctly. `%x` is used instead of `$0` because `$0` is unreliable when the file is sourced rather than executed.

## Homebrew Management

`HOMEBREW_BUNDLE_FILE_GLOBAL` points to the repo's `Brewfile`, so `brew bundle` commands use it automatically when `.zshrc` is sourced. The Brewfile tracks shell environment dependencies only.

- `dotfiles-get-deps` — installs from `Brewfile` (`brew bundle --global`)

When dumping, VS Code extensions and Go tools are excluded (`HOMEBREW_BUNDLE_DUMP_NO_VSCODE=true`, `HOMEBREW_BUNDLE_DUMP_NO_GO=true`).

## Key Tools

- **Starship** — prompt config at `starship.toml`, sourced via `STARSHIP_CONFIG`
- **mise** — runtime version manager, activated in `.zshrc`
- **bat** — themed with Catppuccin Mocha (`BAT_THEME`)
- `Catppucin Mocca Custom.terminal` is the Terminal.app theme
