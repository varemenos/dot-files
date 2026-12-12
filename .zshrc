# Interactive zsh configuration (env vars and PATH are loaded in ~/.zshenv).
if command -v fnm >/dev/null 2>&1; then
  _fnm_state="${TMPDIR:-/tmp}/fnm-state"
  mkdir -p "$_fnm_state"
  eval "$(XDG_STATE_HOME="$_fnm_state" fnm env --log-level error --use-on-cd --version-file-strategy=recursive --resolve-engines --shell zsh)"
  unset _fnm_state
else
  echo "you need to install fnm - https://github.com/Schniz/fnm?tab=readme-ov-file#installation"
fi

command -v pnpm >/dev/null 2>&1 || echo "you need to install pnpm - https://pnpm.io/installation"
if command -v zoxide >/dev/null 2>&1; then
  eval "$(zoxide init zsh)"
else
  echo "you need to install zoxide - https://github.com/ajeetdsouza/zoxide"
fi
if [ "$(uname -s)" = "Darwin" ]; then
  [ -n "$JAVA_HOME" ] || echo "you need to install zulu@17 - brew install --cask zulu@17"
  [ -n "$ANDROID_HOME" ] || echo "you need to install android-commandlinetools - brew install --cask android-commandlinetools"
  command -v agy >/dev/null 2>&1 || echo "you need to install agy - brew install --cask antigravity-cli"
  command -v agy-ide >/dev/null 2>&1 || echo "you need to install agy-ide - brew install --cask antigravity-ide"
fi

if [ -n "${WSL_DISTRO_NAME:-}" ] && command -v ssh.exe >/dev/null 2>&1; then
  alias ssh='ssh.exe'
  alias ssh-add='ssh-add.exe'
fi
