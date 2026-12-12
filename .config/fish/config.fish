set -U fish_greeting

source ~/.config/fish/env.fish
source ~/.config/fish/color_scheme.fish
source ~/.config/fish/my_functions.fish

# OVERRIDES

#fzf_configure_bindings --git_status=\cs # use Control + S keybinding to open fzf for git status

bind \eB prevd-or-backward-word # fix cmd + <- so it doesn't print a `B` instead of moving backwards

if not type -q fisher
  echo "you need to install fisher - https://github.com/jorgebucaran/fisher#installation"
end

if command -q eza
  function ls -w eza
    eza -hg --icons --group-directories-first --color=auto $argv
  end
else
  echo "you need to install eza - https://github.com/eza-community/eza?tab=readme-ov-file#installation"
end

function f -w fish
  fish
end

function b -w bash
  bash
end


if command -q bat
  function cat -w bat
    bat $argv
  end
else
  echo "you need to install bat - https://github.com/sharkdp/bat#installation"
end

if ! command -q fzf
  echo "you need to install fzf - https://github.com/junegunn/fzf#installation"
end

if ! command -q fnm
  mkdir -p $HOME/.fnm # this will make it so the installation script for fnm installs it to this directory
  echo "you need to install fnm - https://github.com/Schniz/fnm?tab=readme-ov-file#installation"
end

if command -q rg
  set -gx FZF_DEFAULT_COMMAND "rg --files --hidden --follow --no-messages --glob '!.git/*'"
else
  echo "you need to install rg - https://github.com/BurntSushi/ripgrep#installation"
end

if command -q delta
  set -gx DELTA_PAGER "less -rX"
else
  echo "you need to install delta - https://github.com/dandavison/delta#installation"
end

# bun
set -gx BUN_INSTALL "$HOME/.bun"
fish_add_path $BUN_INSTALL/bin

test -e {$HOME}/.iterm2_shell_integration.fish ; and source {$HOME}/.iterm2_shell_integration.fish
# bun end

# pnpm
set -gx PNPM_HOME "$HOME/Library/pnpm"
fish_add_path $PNPM_HOME
fish_add_path $PNPM_HOME/bin
# pnpm end

# Antigravity IDE & CLI
fish_add_path /Users/adonisk/.antigravity-ide/antigravity-ide/bin
fish_add_path $HOME/.local/bin

# ssh-agent from keychain (loads once, instant on every subsequent tab)
if not ssh-add -l >/dev/null 2>&1
  ssh-add --apple-use-keychain 2>/dev/null
end

# fnm
# Keep fnm after every fish_add_path call so its selected Node takes precedence.
# Use temporary state because sandboxed shells cannot write to ~/.local/state.
if command -q fnm
  set -l fnm_state "$TMPDIR/fnm-state"
  mkdir -p "$fnm_state"
  env XDG_STATE_HOME="$fnm_state" fnm env --log-level error --use-on-cd --version-file-strategy=recursive --resolve-engines --shell fish | source
end
# fnm end

# starship
# !!!!!
# must be at the end of the file
# !!!!!
if command -q starship
  starship init fish | source
else
  echo "you need to install starship - https://github.com/starship/starship#-installation"
end
# starship end
