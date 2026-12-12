#!/bin/bash

__log_debug "Checking fisher"

if [ -x "/opt/homebrew/bin/brew" ] && ! command -v fish >/dev/null 2>&1; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [ -x "/home/linuxbrew/.linuxbrew/bin/brew" ] && ! command -v fish >/dev/null 2>&1; then
  eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
fi

if ! command -v fish >/dev/null 2>&1; then
  __log_error "fish is not installed; skipping fisher setup"
else
  if ! fish -c 'type -q fisher' >/dev/null 2>&1; then
    __log_debug "Installing fisher"
    fish -c 'curl -sL https://raw.githubusercontent.com/jorgebucaran/fisher/main/functions/fisher.fish | source && fisher install jorgebucaran/fisher'
  else
    __log_debug "fisher already installed"
  fi

  __log_debug "Updating fish plugins from fish_plugins"
  fish -c 'fisher update'

  fish_path=$(command -v fish)
  if [ -f /etc/shells ] && ! grep -qx "$fish_path" /etc/shells; then
    __log_debug "Adding $fish_path to /etc/shells"
    echo "$fish_path" | sudo tee -a /etc/shells >/dev/null
  fi
  if [ "${SHELL:-}" != "$fish_path" ]; then
    __log_debug "Setting default shell to $fish_path"
    chsh -s "$fish_path"
  else
    __log_debug "Default shell is already $fish_path"
  fi
fi
