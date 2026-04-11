SCRIPT_PATH="${${(%):-%x}:A:h}"


### PROMPT

eval "$(starship init zsh)"
source $(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source $(brew --prefix)/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh


### MISE

eval "$(mise activate zsh)"


### ALIASES

alias upd="brew update"
alias upg="brew upgrade"
alias out="brew outdated"

alias xcode="open"

alias gco="git checkout"
alias gst="git status"
alias gd="git diff"


### EXPORTS

# required for GPG
export GPG_TTY=$(tty)

export LANG="en_US.UTF-8"
export BAT_THEME="Catppuccin Mocha"

export RTK_TELEMETRY_DISABLED=1

export HOMEBREW_BUNDLE_FILE_GLOBAL="$SCRIPT_PATH/Brewfile"
export HOMEBREW_BUNDLE_DUMP_NO_VSCODE=true
export HOMEBREW_BUNDLE_DUMP_NO_GO=true

export STARSHIP_CONFIG="$SCRIPT_PATH/starship.toml"


### FUNCTIONS

persist-homebrew() {
    brew bundle dump --global --force
}

load-homebrew() {
    brew bundle --global
}
