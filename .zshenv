# Java & Android SDK (loaded for interactive, login, and non-interactive zsh sessions)
export JAVA_HOME="/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home"
export ANDROID_HOME="/opt/homebrew/share/android-commandlinetools"
export ANDROID_SDK_ROOT="$ANDROID_HOME"
case ":$PATH:" in *":$ANDROID_HOME/cmdline-tools/latest/bin:"*) ;; *) export PATH="$ANDROID_HOME/cmdline-tools/latest/bin:$PATH" ;; esac
case ":$PATH:" in *":$ANDROID_HOME/platform-tools:"*) ;; *) export PATH="$ANDROID_HOME/platform-tools:$PATH" ;; esac
case ":$PATH:" in *":$ANDROID_HOME/emulator:"*) ;; *) export PATH="$ANDROID_HOME/emulator:$PATH" ;; esac
