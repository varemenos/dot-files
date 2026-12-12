#!/bin/bash

if [ "$__SYSTEM_TYPE" = "Darwin" ]; then
  __log_debug "Configuring iTerm2 preferences location"

  if [ -d "$HOME/.iterm2-prefs##os.Darwin" ]; then
    __log_debug "Point iTerm2 to use custom prefs folder"
    defaults write com.googlecode.iterm2 LoadPrefsFromCustomFolder -bool true
    defaults write com.googlecode.iterm2 PrefsCustomFolder -string "$HOME/.iterm2-prefs##os.Darwin"
    __log_debug "You'll need to restart iTerm2 to load the new settings"
  else
    __log_error "iTerm2 preferences folder not found at $HOME/.iterm2-prefs##os.Darwin"
  fi
fi