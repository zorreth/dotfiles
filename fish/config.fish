# bun
set -gx BUN_INSTALL "$HOME/.bun"
set -gx PATH $BUN_INSTALL/bin $PATH

# Disable directory abbreviation
set -g fish_prompt_pwd_dir_length 0

# fish_git_prompt
set -g __fish_git_prompt_showdirtystate 1
set -g __fish_git_prompt_showuntrackedfiles 1
set -g __fish_git_prompt_showstashstate 1
set -g __fish_git_prompt_showcolorhints 1

# openvpn
set -gx PATH /opt/homebrew/opt/openvpn/sbin $PATH

# GPG
set -gx GPG_TTY $(tty)

# Aliases
alias gb="git branch"
alias gco="git checkout"
alias gc="git commit"

alias l="ls -la"

# TokyoNight Night

# General
set -g fish_color_normal c0caf5
set -g fish_color_command 7aa2f7
set -g fish_color_keyword bb9af7
set -g fish_color_quote 9ece6a
set -g fish_color_param c0caf5
set -g fish_color_error f7768e

# Syntax
set -g fish_color_redirection 7dcfff
set -g fish_color_end ff9e64
set -g fish_color_operator 89ddff
set -g fish_color_escape e0af68
set -g fish_color_comment 565f89
set -g fish_color_valid_path 73daca

# Suggestions and selection
set -g fish_color_autosuggestion 565f89
set -g fish_color_search_match --background=283457
set -g fish_color_selection --background=283457

# Prompt
set -g fish_color_cwd 7aa2f7
set -g fish_color_cwd_root f7768e
set -g fish_color_user bb9af7
set -g fish_color_host 7dcfff
set -g fish_color_host_remote e0af68
set -g fish_color_status f7768e

# Pager
set -g fish_pager_color_prefix 7aa2f7 --bold
set -g fish_pager_color_completion c0caf5
set -g fish_pager_color_description 565f89
set -g fish_pager_color_progress bb9af7
set -g fish_pager_color_selected_background --background=283457
