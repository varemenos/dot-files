# shellcheck shell=sh
# Shared POSIX environment for zsh (~/.zshenv) and bash (~/.bashrc).
# Supports macOS, Ubuntu, and Windows (WSL).

# Homebrew (macOS Apple Silicon or Linuxbrew)
if [ -d "/opt/homebrew/bin" ]; then
  case ":$PATH:" in *":/opt/homebrew/bin:"*) ;; *) export PATH="/opt/homebrew/bin:/opt/homebrew/sbin:$PATH" ;; esac
elif [ -d "/home/linuxbrew/.linuxbrew/bin" ]; then
  case ":$PATH:" in *":/home/linuxbrew/.linuxbrew/bin:"*) ;; *) export PATH="/home/linuxbrew/.linuxbrew/bin:/home/linuxbrew/.linuxbrew/sbin:$PATH" ;; esac
fi

# Java & Android SDK (macOS Homebrew casks)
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

# pnpm (macOS: ~/Library/pnpm, Linux/WSL: ${XDG_DATA_HOME:-~/.local/share}/pnpm)
if [ -d "$HOME/Library/pnpm" ]; then
  export PNPM_HOME="$HOME/Library/pnpm"
elif [ -d "${XDG_DATA_HOME:-$HOME/.local/share}/pnpm" ]; then
  export PNPM_HOME="${XDG_DATA_HOME:-$HOME/.local/share}/pnpm"
fi
if [ -n "${PNPM_HOME:-}" ]; then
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

# WSL: delegate Git SSH to Windows ssh.exe (uses 1Password for Windows + Windows Hello)
if [ -n "${WSL_DISTRO_NAME:-}" ] && command -v ssh.exe >/dev/null 2>&1; then
  export GIT_SSH_COMMAND="ssh.exe"
fi
