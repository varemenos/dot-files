# Loaded for every zsh session (interactive, login, and non-interactive).

# Homebrew
if [ -d "/opt/homebrew/bin" ]; then
  case ":$PATH:" in *":/opt/homebrew/bin:"*) ;; *) export PATH="/opt/homebrew/bin:/opt/homebrew/sbin:$PATH" ;; esac
fi

# Java & Android SDK
if [ -d "/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home" ]; then
  export JAVA_HOME="/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home"
fi

if [ -d "/opt/homebrew/share/android-commandlinetools" ]; then
  export ANDROID_HOME="/opt/homebrew/share/android-commandlinetools"
  export ANDROID_SDK_ROOT="$ANDROID_HOME"
  for _android_dir in cmdline-tools/latest/bin platform-tools emulator; do
    if [ -d "$ANDROID_HOME/$_android_dir" ]; then
      case ":$PATH:" in *":$ANDROID_HOME/$_android_dir:"*) ;; *) export PATH="$ANDROID_HOME/$_android_dir:$PATH" ;; esac
    fi
  done
  unset _android_dir
fi

# pnpm
if [ -d "$HOME/Library/pnpm" ]; then
  export PNPM_HOME="$HOME/Library/pnpm"
  case ":$PATH:" in *":$PNPM_HOME:"*) ;; *) export PATH="$PNPM_HOME:$PATH" ;; esac
  if [ -d "$PNPM_HOME/bin" ]; then
    case ":$PATH:" in *":$PNPM_HOME/bin:"*) ;; *) export PATH="$PNPM_HOME/bin:$PATH" ;; esac
  fi
fi

# Local & Antigravity CLIs
if [ -d "$HOME/.antigravity-ide/antigravity-ide/bin" ]; then
  case ":$PATH:" in *":$HOME/.antigravity-ide/antigravity-ide/bin:"*) ;; *) export PATH="$HOME/.antigravity-ide/antigravity-ide/bin:$PATH" ;; esac
fi
if [ -d "$HOME/.local/bin" ]; then
  case ":$PATH:" in *":$HOME/.local/bin:"*) ;; *) export PATH="$HOME/.local/bin:$PATH" ;; esac
fi

# fnm for non-interactive, non-login shells (login/interactive shells initialize fnm
# in ~/.zprofile or ~/.zshrc after macOS /etc/zprofile's path_helper runs).
if [[ ! -o login && ! -o interactive ]] && command -v fnm >/dev/null 2>&1; then
  _fnm_state="${TMPDIR:-/tmp}/fnm-state"
  mkdir -p "$_fnm_state"
  eval "$(XDG_STATE_HOME="$_fnm_state" fnm env --log-level error --version-file-strategy=recursive --resolve-engines --shell zsh)"
  unset _fnm_state
fi
