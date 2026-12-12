#!/bin/bash

__log_debug "Checking fisher"

if [ -x "/opt/homebrew/bin/brew" ] && ! command -v fish >/dev/null 2>&1; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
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
fi
