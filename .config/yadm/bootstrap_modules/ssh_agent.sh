#!/bin/bash

if [ "$__SYSTEM_TYPE" = "Darwin" ]; then
  op_sock="$HOME/Library/Group Containers/2BUA8C4S2C.com.1password/t/agent.sock"
  if [ -S "$op_sock" ]; then
    __log_debug "Symlinking 1Password SSH agent socket to ~/.1password/agent.sock"
    mkdir -p "$HOME/.1password"
    ln -sf "$op_sock" "$HOME/.1password/agent.sock"
  else
    __log_debug "1Password SSH agent socket not found; enable Settings > Developer > Use the SSH agent"
  fi
elif [ "$__SYSTEM_TYPE" = "Linux" ] && [ "$__WSL_MODE" = "true" ]; then
  if [ -f "$HOME/.config/1Password/ssh/agent.toml" ] && command -v cmd.exe >/dev/null 2>&1 && command -v wslpath >/dev/null 2>&1; then
    win_local_appdata=$(cmd.exe /C 'echo %LOCALAPPDATA%' 2>/dev/null | tr -d '\r')
    if [ -n "$win_local_appdata" ]; then
      win_ssh_dir="$(wslpath "$win_local_appdata")/1Password/config/ssh"
      __log_debug "Syncing 1Password agent.toml to Windows ($win_ssh_dir)"
      mkdir -p "$win_ssh_dir"
      cp "$HOME/.config/1Password/ssh/agent.toml" "$win_ssh_dir/agent.toml"
    fi
  fi
fi