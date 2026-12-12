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
    __log_debug "Updating Homebrew bundle"

    brew bundle --global
  else
    __log_debug "Brewfile could not be located"
  fi
fi
