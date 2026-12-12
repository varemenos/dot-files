GPG_TTY=$(tty)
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

if command -v fnm >/dev/null 2>&1; then
  eval "$(fnm env --log-level error --use-on-cd --version-file-strategy=recursive --resolve-engines --shell bash)"
fi

# shellcheck source=/dev/null
[ -f ~/.fzf.bash ] && source ~/.fzf.bash

eval "$(starship init bash)"

alias g=git
alias b=bash
alias f=fish


# Added by Antigravity CLI installer
export PATH="/Users/adonisk/.local/bin:$PATH"

# pnpm
export PNPM_HOME="$HOME/Library/pnpm"
case ":$PATH:" in *":$PNPM_HOME:"*) ;; *) export PATH="$PNPM_HOME:$PATH" ;; esac
case ":$PATH:" in *":$PNPM_HOME/bin:"*) ;; *) export PATH="$PNPM_HOME/bin:$PATH" ;; esac
# pnpm end

# Java & Android SDK
export JAVA_HOME="/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home"
export ANDROID_HOME="/opt/homebrew/share/android-commandlinetools"
export ANDROID_SDK_ROOT="$ANDROID_HOME"
case ":$PATH:" in *":$ANDROID_HOME/cmdline-tools/latest/bin:"*) ;; *) export PATH="$ANDROID_HOME/cmdline-tools/latest/bin:$PATH" ;; esac
case ":$PATH:" in *":$ANDROID_HOME/platform-tools:"*) ;; *) export PATH="$ANDROID_HOME/platform-tools:$PATH" ;; esac
case ":$PATH:" in *":$ANDROID_HOME/emulator:"*) ;; *) export PATH="$ANDROID_HOME/emulator:$PATH" ;; esac
