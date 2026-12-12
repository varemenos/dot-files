#!/bin/bash

if [ "$__SYSTEM_TYPE" = "Linux" ]; then
  if command -v apt-get >/dev/null 2>&1; then
    __log_debug "Updating apt and installing core CLI packages"
    sudo apt-get update
    sudo apt-get install -y \
      bat \
      curl \
      fd-find \
      fish \
      fzf \
      git \
      gnupg \
      jq \
      nano \
      ripgrep \
      rsync \
      shellcheck \
      tree \
      unzip \
      wget
  else
    __log_debug "apt-get not found; skipping Linux package installation"
  fi
fi
