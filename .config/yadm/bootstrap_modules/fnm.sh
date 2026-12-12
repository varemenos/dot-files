#!/bin/bash

__log_debug "Configuring fnm"

if [ -x "/opt/homebrew/bin/brew" ] && ! command -v fnm >/dev/null 2>&1; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

if command -v fnm >/dev/null 2>&1; then
  __log_debug "Installing latest Node LTS via fnm"
  fnm install --lts
  fnm default lts-latest
else
  __log_error "fnm is not installed; skipping Node setup"
fi
