#!/bin/bash

if [ "$__SYSTEM_TYPE" = "Linux" ]; then
  __log_debug "Installing modern CLI tools for Linux/WSL"

  mkdir -p "$HOME/.local/bin"

  if command -v apt-get >/dev/null 2>&1; then
    for pkg in eza git-delta; do
      if apt-cache show "$pkg" >/dev/null 2>&1; then
        sudo apt-get install -y "$pkg"
      fi
    done
  fi

  if ! command -v zoxide >/dev/null 2>&1; then
    __log_debug "Installing zoxide"
    curl -sSfL https://raw.githubusercontent.com/ajeetdsouza/zoxide/main/install.sh | sh
  fi

  if ! command -v starship >/dev/null 2>&1; then
    __log_debug "Installing starship"
    curl -sS https://starship.rs/install.sh | sh -s -- -y -b "$HOME/.local/bin"
  fi

  if ! command -v fnm >/dev/null 2>&1; then
    __log_debug "Installing fnm"
    curl -fsSL https://fnm.vercel.app/install | bash -s -- --install-dir "$HOME/.local/bin" --skip-shell
  fi

  if ! command -v pnpm >/dev/null 2>&1; then
    __log_debug "Installing pnpm"
    curl -fsSL https://get.pnpm.io/install.sh | env SHELL=/bin/sh sh -
  fi
fi
