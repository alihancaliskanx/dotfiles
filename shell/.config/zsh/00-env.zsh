# 00-env — definitions. Variables/PATH only; no command execution.

# ── Omarchy bootstrap ───────────────────────────────────────────────────────
# Source Omarchy's environment setup so that OMARCHY_PATH, mise shims,
# and ~/.local/bin are all on PATH — the same chain bash gets from
# env-bootstrap. Without this, tools installed via mise (node, python, etc.)
# are invisible to zsh.
if [[ -r /usr/share/omarchy/default/bash/env-bootstrap ]]; then
  source /usr/share/omarchy/default/bash/env-bootstrap
fi

# ── editor ───────────────────────────────────────────────────────────────────
# Omarchy sets EDITOR to its own launcher; override for our terminal sessions.
# vim instead of nvim in an SSH session (so plugins don't load on a remote machine).
if [[ -n $SSH_CONNECTION ]]; then
  export EDITOR='vim'
else
  export EDITOR='nvim'
fi
export SUDO_EDITOR="$EDITOR"

export ARCHFLAGS="-arch $(uname -m)"

# Terminal emulator for tools that spawn one ($TERMINAL is a de-facto standard).
# fuzzel has its own `terminal=` setting in fuzzel.ini — keep the two in sync.
export TERMINAL=alacritty

# Same idea for the file manager. What actually decides which one opens is the
# inode/directory entry in mimeapps.list (xdg-mime); this is only for the
# scripts that read $FILEMANAGER instead of calling xdg-open.
export FILEMANAGER=dolphin

# Keep ~/.local/bin ahead of /usr/bin, while keeping Omarchy's agent-accounts
# wrappers ahead of ~/.local/bin so account switching works cleanly.
export PATH="$HOME/.local/state/omarchy/agent-accounts/bin:$HOME/.local/bin:$PATH"

# aurapilot autotest and gcc-arm toolchain
[ -d "$HOME/Documents/Code/aura_dev_enviroment/aurapilot/Tools/autotest" ] \
  && export PATH="$HOME/Documents/Code/aura_dev_enviroment/aurapilot/Tools/autotest:$PATH"

# ARM embedded toolchain
[ -d "/opt/gcc-arm-none-eabi-10-2020-q4-major/bin" ] \
  && export PATH="/opt/gcc-arm-none-eabi-10-2020-q4-major/bin:$PATH"

# ── Omarchy env vars ────────────────────────────────────────────────────────
# Mirror useful env vars from Omarchy's bash/envs so that the same tools
# (bat, man, browser) behave the same in zsh.
export BAT_THEME="${BAT_THEME:-ansi}"
export MANROFFOPT="-c"
export MANPAGER="sh -c 'col -bx | bat -l man -p'"
export BROWSER="${BROWSER:-omarchy-launch-browser}"

# ── gum ──────────────────────────────────────────────────────────────────────
# Blue, to match the desktop. gum reads these on every call, so the scripts that
# use it (proxyctl, link.sh) get one look without passing flags each time —
# and anything added later inherits it for free.
export GUM_CHOOSE_CURSOR_FOREGROUND="#89b4fa"
export GUM_CHOOSE_SELECTED_FOREGROUND="#89b4fa"
export GUM_CHOOSE_HEADER_FOREGROUND="#7d8291"
export GUM_FILTER_INDICATOR_FOREGROUND="#89b4fa"
export GUM_FILTER_MATCH_FOREGROUND="#89b4fa"
export GUM_FILTER_PROMPT_FOREGROUND="#89b4fa"
export GUM_INPUT_CURSOR_FOREGROUND="#89b4fa"
export GUM_INPUT_PROMPT_FOREGROUND="#89b4fa"
export GUM_CONFIRM_SELECTED_BACKGROUND="#89b4fa"
export GUM_CONFIRM_PROMPT_FOREGROUND="#89b4fa"
export GUM_SPIN_SPINNER_FOREGROUND="#89b4fa"
