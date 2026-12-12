[ -t 0 ] && export GPG_TTY=$(tty)
export BASH_SILENCE_DEPRECATION_WARNING=1

#########################################################################
# set a limit to how much the bash history file can grow
# don't put duplicate lines or lines starting with space in the  history.
# See bash(1) for more options
HISTCONTROL=ignoreboth

# append to the history file, don't overwrite it
shopt -s histappend

# for setting history length see HISTSIZE and HISTFILESIZE in bash(1)
HISTSIZE=1000
HISTFILESIZE=200000
#########################################################################

if [ -x "/opt/homebrew/bin/brew" ]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

[[ -r "/opt/homebrew/etc/profile.d/bash_completion.sh" ]] && . "/opt/homebrew/etc/profile.d/bash_completion.sh"

# Shared POSIX environment (Homebrew, Java, Android SDK, pnpm, local CLIs)
# shellcheck source=/dev/null
[ -r "$HOME/.config/shell/env.sh" ] && . "$HOME/.config/shell/env.sh"

if command -v fnm >/dev/null 2>&1; then
  _fnm_state="${TMPDIR:-/tmp}/fnm-state"
  mkdir -p "$_fnm_state"
  eval "$(XDG_STATE_HOME="$_fnm_state" fnm env --log-level error --use-on-cd --version-file-strategy=recursive --resolve-engines --shell bash)"
  unset _fnm_state
fi

case $- in
  *i*) command -v fzf >/dev/null 2>&1 && eval "$(fzf --bash)" ;;
esac

if command -v starship >/dev/null 2>&1; then
  eval "$(starship init bash)"
else
  case $- in *i*) echo "you need to install starship - https://github.com/starship/starship#-installation" ;; esac
fi

alias g=git
alias b=bash
alias f=fish

case $- in
  *i*)
    command -v fnm >/dev/null 2>&1 || echo "you need to install fnm - https://github.com/Schniz/fnm?tab=readme-ov-file#installation"
    command -v pnpm >/dev/null 2>&1 || echo "you need to install pnpm - https://pnpm.io/installation"
    if command -v zoxide >/dev/null 2>&1; then
      eval "$(zoxide init bash)"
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
    ;;
esac
