#!/bin/bash
# fixes/fix-tmux_up.sh
# Creates the "tmux_up" configuration with HOME, AURA, CODE, and HACK sessions.

set -euo pipefail

echo "Setting up tmux_up..."

mkdir -p ~/.local/bin

# 1. Create the tmux initialization script
cat <<'EOF' >~/.local/bin/tmux_up.sh
#!/bin/bash

# HOME Session
tmux has-session -t HOME 2>/dev/null
if [ $? != 0 ]; then
  tmux new-session -d -s HOME -c "$HOME"
fi

# AURA Session
tmux has-session -t AURA 2>/dev/null
if [ $? != 0 ]; then
  tmux new-session -d -s AURA -c "$HOME/Documents/Code/aura_dev_enviroment"
fi

# CODE Session
tmux has-session -t CODE 2>/dev/null
if [ $? != 0 ]; then
  tmux new-session -d -s CODE -c "$HOME/Documents/Code/"
fi

# HACK Session
tmux has-session -t HACK 2>/dev/null
if [ $? != 0 ]; then
  tmux new-session -d -s HACK -c "$HOME/Documents/Hack/"
fi



# Attach to HOME session (since it's the primary one)
if [ -z "$TMUX" ]; then
    tmux attach -t HOME
else
    tmux switch-client -t HOME
fi
EOF

chmod +x ~/.local/bin/tmux_up.sh

# 2. Create the omarchy launch wrapper
cat <<'EOF' >~/.local/bin/omarchy-launch-terminal-tmux_up
#!/bin/bash
exec omarchy-launch-terminal bash -c "~/.local/bin/tmux_up.sh"
EOF

chmod +x ~/.local/bin/omarchy-launch-terminal-tmux_up

echo "Done! The tmux_up script has been installed."
