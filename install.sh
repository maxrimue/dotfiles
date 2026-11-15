#!/bin/sh
set -e

DIR="$(cd "$(dirname "$0")" && pwd)"

grep -qxF "source \"$DIR/.zshrc\"" ~/.zshrc 2>/dev/null || echo "source \"$DIR/.zshrc\"" >> ~/.zshrc
grep -qxF "source \"$DIR/.zshenv\"" ~/.zshenv 2>/dev/null || echo "source \"$DIR/.zshenv\"" >> ~/.zshenv

brew bundle --file="$DIR/Brewfile"

echo "Done. Open a new terminal tab to load the config."