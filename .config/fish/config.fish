# Environment (runs for both interactive and non-interactive fish sessions)
source ~/.config/fish/env.fish

# pnpm (macOS: ~/Library/pnpm, Linux/WSL: ${XDG_DATA_HOME:-~/.local/share}/pnpm)
set -l _pnpm_linux (set -q XDG_DATA_HOME; and echo "$XDG_DATA_HOME/pnpm"; or echo "$HOME/.local/share/pnpm")
if test -d "$HOME/Library/pnpm"
  set -gx PNPM_HOME "$HOME/Library/pnpm"
else if test -d "$_pnpm_linux"
  set -gx PNPM_HOME "$_pnpm_linux"
end
if set -q PNPM_HOME
  fish_add_path $PNPM_HOME
  if test -d "$PNPM_HOME/bin"
    fish_add_path $PNPM_HOME/bin
  end
end
# pnpm end

# Antigravity IDE & CLI
if test -d "$HOME/.antigravity-ide/antigravity-ide/bin"
  fish_add_path $HOME/.antigravity-ide/antigravity-ide/bin
end
if test -d "$HOME/.local/bin"
  fish_add_path $HOME/.local/bin
end

# fnm
# Keep fnm after every fish_add_path call so its selected Node takes precedence.
# Use temporary state because sandboxed shells cannot write to ~/.local/state.
if command -q fnm
  set -l fnm_state (set -q TMPDIR; and echo "$TMPDIR/fnm-state"; or echo "/tmp/fnm-state")
  mkdir -p "$fnm_state"
  env XDG_STATE_HOME="$fnm_state" fnm env --log-level error --use-on-cd --version-file-strategy=recursive --resolve-engines --shell fish | source
end
# fnm end

if status is-interactive
  set -g fish_greeting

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
  else if command -q batcat
    function bat -w batcat
      batcat $argv
    end
    function cat -w batcat
      batcat $argv
    end
  else
    echo "you need to install bat - https://github.com/sharkdp/bat#installation"
  end

  if not command -q fd; and command -q fdfind
    function fd -w fdfind
      fdfind $argv
    end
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

  if not command -q pnpm
    echo "you need to install pnpm - https://pnpm.io/installation"
  end

  if test (uname) = Darwin
    if not set -q JAVA_HOME
      echo "you need to install zulu@17 - brew install --cask zulu@17"
    end

    if not set -q ANDROID_HOME
      echo "you need to install android-commandlinetools - brew install --cask android-commandlinetools"
    end

    if not command -q agy
      echo "you need to install agy - brew install --cask antigravity-cli"
    end

    if not command -q agy-ide
      echo "you need to install agy-ide - brew install --cask antigravity-ide"
    end
  end

  test -e {$HOME}/.iterm2_shell_integration.fish ; and source {$HOME}/.iterm2_shell_integration.fish

  # WSL: delegate interactive ssh/ssh-add to Windows ssh.exe (1Password for Windows)
  if set -q WSL_DISTRO_NAME; and command -q ssh.exe
    function ssh -w ssh
      ssh.exe $argv
    end
    function ssh-add -w ssh-add
      ssh-add.exe $argv
    end
  end

  # ssh-agent: skip if 1Password SSH agent (socket or WSL ssh.exe) is active; otherwise use macOS launchd or start one Linux agent
  if not test -S "$HOME/.1password/agent.sock"; and not begin; set -q WSL_DISTRO_NAME; and command -q ssh.exe; end
    if test (uname) = Darwin
      if not ssh-add -l >/dev/null 2>&1
        ssh-add --apple-use-keychain 2>/dev/null
      end
    else if test (uname) = Linux
      set -l ssh_env "$HOME/.ssh/agent.env"
      ssh-add -l >/dev/null 2>&1
      if test $status -eq 2
        if test -f "$ssh_env"
          source "$ssh_env" >/dev/null 2>&1
        end
        ssh-add -l >/dev/null 2>&1
        if test $status -eq 2
          mkdir -p "$HOME/.ssh"
          chmod 700 "$HOME/.ssh"
          ssh-agent -c | sed 's/^echo/#echo/' > "$ssh_env"
          chmod 600 "$ssh_env"
          source "$ssh_env" >/dev/null 2>&1
        end
      end
    end
  end

  if command -q zoxide
    zoxide init fish | source
  else
    echo "you need to install zoxide - https://github.com/ajeetdsouza/zoxide"
  end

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
end
