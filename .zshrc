SCRIPT_PATH="${${(%):-%x}:A:h}"


### HISTORY

HISTFILE="$HOME/.zsh_history"
HISTSIZE=50000
SAVEHIST=50000
setopt SHARE_HISTORY          # write immediately and share across open tabs
setopt EXTENDED_HISTORY       # store timestamps
setopt HIST_IGNORE_ALL_DUPS   # re-running a command drops its older copy
setopt HIST_SAVE_NO_DUPS
setopt HIST_FIND_NO_DUPS
setopt HIST_IGNORE_SPACE      # commands prefixed with a space aren't saved
setopt HIST_REDUCE_BLANKS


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

export HOMEBREW_BUNDLE_DUMP_NO_VSCODE=true
export HOMEBREW_BUNDLE_DUMP_NO_GO=true

export STARSHIP_CONFIG="$SCRIPT_PATH/starship.toml"

