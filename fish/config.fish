# fnm
if status is-interactive
  set -gx PATH "/Users/kirill/.local/state/fnm_multishells/32147_1795638021411/bin" $PATH;
  set -gx FNM_MULTISHELL_PATH "/Users/kirill/.local/state/fnm_multishells/32147_1795638021411";
  set -gx FNM_VERSION_FILE_STRATEGY "local";
  set -gx FNM_DIR "/Users/kirill/.local/share/fnm";
  set -gx FNM_LOGLEVEL "info";
  set -gx FNM_NODE_DIST_MIRROR "https://nodejs.org/dist";
  set -gx FNM_COREPACK_ENABLED "false";
  set -gx FNM_RESOLVE_ENGINES "true";
  set -gx FNM_ARCH "arm64";
end

# bun
set --export BUN_INSTALL "$HOME/.bun"
set --export PATH $BUN_INSTALL/bin $PATH

# aliases

alias l="ls -la"

alias gb="git branch"
alias gc="git commit"
alias gp="git push"
alias gco="git checkout"
