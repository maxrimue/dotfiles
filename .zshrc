SCRIPT_PATH="${0:A:h}"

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

export XDG_CONFIG_HOME="$SCRIPT_PATH"
export HOMEBREW_BUNDLE_FILE_GLOBAL="$SCRIPT_PATH/Brewfile"
export HOMEBREW_BUNDLE_DUMP_NO_VSCODE=true
export STARSHIP_CONFIG="$SCRIPT_PATH/starship.toml"

### PROMPT

eval "$(starship init zsh)"


### FUNCTIONS

persist-homebrew() {
    brew bundle dump --global --force
}

load-homebrew() {
    brew bundle --global
}
