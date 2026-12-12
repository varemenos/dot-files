#!/bin/bash

if [ "$__SYSTEM_TYPE" = "Darwin" ]; then
  __log_debug "Checking brew"

  if ! command -v brew >/dev/null 2>&1; then
    __log_debug "Installing Homebrew"

    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  else
    __log_debug "Homebrew already installed"
  fi

  if [ -x "/opt/homebrew/bin/brew" ]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
  fi

  if [ -f "$HOME/.Brewfile" ]; then
    __log_debug "Updating Homebrew bundle (Tier 1)"

    brew bundle --global
  else
    __log_debug "Brewfile could not be located"
  fi

  if [ -f "$HOME/.Brewfile.full" ] && [ -r /dev/tty ]; then
    __log_debug "Optional Tier 2 apps found in ~/.Brewfile.full"

    if command -v fzf >/dev/null 2>&1; then
      selected=$(grep -Ev '^[[:space:]]*(#|$)' "$HOME/.Brewfile.full" | \
        fzf --multi \
          --bind 'ctrl-a:select-all' \
          --prompt 'Optional Brew apps > ' \
          --header 'Tab: toggle | Ctrl-A: select all | Enter: install | Esc: skip')
      if [ -n "$selected" ]; then
        __log_debug "Installing selected Tier 2 apps"
        printf '%s\n' "$selected" | brew bundle --file=-
      else
        __log_debug "Skipping optional Tier 2 apps"
      fi
    else
      __log_debug "Install all optional apps from ~/.Brewfile.full? (y/n)"
      read -r answer </dev/tty
      if [ "$answer" != "${answer#[Yy]}" ]; then
        brew bundle --file="$HOME/.Brewfile.full"
      fi
    fi
  fi
fi
