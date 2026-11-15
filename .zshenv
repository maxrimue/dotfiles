# Turn off Terminal.app's per-tab command history so all shells share
# ~/.zsh_history (see HISTORY in .zshrc). This has to go in .zshenv because
# /etc/zshrc sets up per-tab history before ~/.zshrc runs.
export SHELL_SESSION_HISTORY=0
