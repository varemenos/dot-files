#!/usr/bin/env fish

set -gx LANG "en_US.UTF-8"
set -gx LANGUAGE "en_US.UTF-8"
set -gx LC_CTYPE "en_US.UTF-8"
set -gx LC_ALL "en_US.UTF-8"

test -t 0; and set -gx GPG_TTY (tty)

if test -d /opt/homebrew/bin
  fish_add_path /opt/homebrew/bin
else if test -d /home/linuxbrew/.linuxbrew/bin
  fish_add_path /home/linuxbrew/.linuxbrew/bin
end

# java & android dev
if test -d /Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home
  set -gx JAVA_HOME /Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home
end

if test -d /opt/homebrew/share/android-commandlinetools
  set -gx ANDROID_HOME /opt/homebrew/share/android-commandlinetools
  set -gx ANDROID_SDK_ROOT /opt/homebrew/share/android-commandlinetools
  for dir in cmdline-tools/latest/bin platform-tools emulator
    if test -d "$ANDROID_HOME/$dir"
      fish_add_path "$ANDROID_HOME/$dir"
    end
  end
end

# WSL: delegate Git SSH to Windows ssh.exe (uses 1Password for Windows + Windows Hello)
if set -q WSL_DISTRO_NAME; and command -q ssh.exe
  set -gx GIT_SSH_COMMAND ssh.exe
end


