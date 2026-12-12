# Put fnm's Node ahead of Homebrew's for non-interactive login shells.
# macOS's /etc/zprofile (path_helper) reorders PATH first; interactive shells
# initialize fnm (with --use-on-cd) in ~/.zshrc instead so it only runs once.
if [[ ! -o interactive ]] && command -v fnm >/dev/null 2>&1; then
  _fnm_state="${TMPDIR:-/tmp}/fnm-state"
  mkdir -p "$_fnm_state"
  eval "$(XDG_STATE_HOME="$_fnm_state" fnm env --log-level error --version-file-strategy=recursive --resolve-engines --shell zsh)"
  unset _fnm_state
fi
