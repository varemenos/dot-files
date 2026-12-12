# Loaded for every zsh session (interactive, login, and non-interactive).
[ -r "$HOME/.config/shell/env.sh" ] && . "$HOME/.config/shell/env.sh"

# fnm for non-interactive, non-login shells (login/interactive shells initialize fnm
# in ~/.zprofile or ~/.zshrc after macOS /etc/zprofile's path_helper runs).
if [[ ! -o login && ! -o interactive ]] && command -v fnm >/dev/null 2>&1; then
  _fnm_state="${TMPDIR:-/tmp}/fnm-state"
  mkdir -p "$_fnm_state"
  eval "$(XDG_STATE_HOME="$_fnm_state" fnm env --log-level error --version-file-strategy=recursive --resolve-engines --shell zsh)"
  unset _fnm_state
fi
