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
fi