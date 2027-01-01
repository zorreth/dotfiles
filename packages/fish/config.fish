# Disable directory abbreviation
set -g fish_prompt_pwd_dir_length 0

# fish_git_prompt
set -g __fish_git_prompt_showdirtystate 1
set -g __fish_git_prompt_showuntrackedfiles 1
set -g __fish_git_prompt_showstashstate 1
set -g __fish_git_prompt_showcolorhints 1

# openvpn
set -gx PATH /opt/homebrew/opt/openvpn/sbin $PATH

# bun
set -gx BUN_INSTALL "$HOME/.bun"
set -gx PATH $BUN_INSTALL/bin $PATH

# GPG
set -gx GPG_TTY $(tty)

# Aliases
alias gb="git branch"
alias gco="git checkout"
alias gc="git commit"

alias l="ls -la"
