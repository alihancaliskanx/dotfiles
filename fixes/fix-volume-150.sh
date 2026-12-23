#!/bin/bash
# Enables 150% max output volume in Omarchy (Panel slider + Keyboard shortcuts)

set -euo pipefail

OMARCHY_PATH="${OMARCHY_PATH:-/usr/share/omarchy}"

echo "Applying 150% max volume fix for Omarchy..."

# 1. Update the background script for keyboard shortcuts
mkdir -p ~/.local/bin
if [ -f "$OMARCHY_PATH/bin/omarchy-audio-output-volume" ]; then
    cp "$OMARCHY_PATH/bin/omarchy-audio-output-volume" ~/.local/bin/
    sed -i 's/next=100/next=150/g' ~/.local/bin/omarchy-audio-output-volume
    sed -i 's/next <= 100/next <= 150/g' ~/.local/bin/omarchy-audio-output-volume
    chmod +x ~/.local/bin/omarchy-audio-output-volume
    grep -q 'next=150' ~/.local/bin/omarchy-audio-output-volume
    echo "Updated local omarchy-audio-output-volume script."
fi

# 2. Update Hyprland bindings
BINDINGS_FILE="$HOME/.config/hypr/bindings.lua"
if [ -f "$BINDINGS_FILE" ]; then
    # The file is a symlink into the dotfiles repo; plain sed -i would replace
    # it with a copy, so every call follows the link.
    sed -i --follow-symlinks "s|/home/$USER/.local/bin/omarchy-audio-output-volume|omarchy-audio-output-volume|g" "$BINDINGS_FILE"
    sed -i --follow-symlinks 's|~/.local/bin/omarchy-audio-output-volume|omarchy-audio-output-volume|g' "$BINDINGS_FILE"

    # Call the copy by path: Omarchy's bin directory is ahead of ~/.local/bin
    # on the compositor's PATH
    sed -i --follow-symlinks 's|omarchy-audio-output-volume|~/.local/bin/omarchy-audio-output-volume|g' "$BINDINGS_FILE"

    if command -v hyprctl &>/dev/null; then
        hyprctl reload &>/dev/null || true
    fi
    echo "Updated Hyprland bindings."
fi

# 3. Clone or refresh the Omarchy shell audio plugin
PLUGIN_DIR="$HOME/.config/omarchy/plugins/${USER}.audio"
UPSTREAM_AUDIO="$OMARCHY_PATH/shell/plugins/panels/audio"

if [ ! -d "$PLUGIN_DIR" ]; then
    echo "Cloning omarchy.audio plugin..."
    omarchy plugin clone omarchy.audio 2>/dev/null
elif [ -d "$UPSTREAM_AUDIO" ]; then
    echo "Refreshing ${USER}.audio plugin from upstream..."
    for f in "$UPSTREAM_AUDIO"/*.qml "$UPSTREAM_AUDIO"/*.js; do
        [ -f "$f" ] && cp "$f" "$PLUGIN_DIR/"
    done
fi

if [ -f "$PLUGIN_DIR/Panel.qml" ]; then
    # Scope edits strictly to output controls so microphone input stays capped at 100%
    sed -i '/id: outputSlider/,/step:/ s/maximum: 1$/maximum: 1.5/' "$PLUGIN_DIR/Panel.qml"
    sed -i '/function setOutputVolume/,/^  }/ s/Math\.min(1, v)/Math.min(1.5, v)/' "$PLUGIN_DIR/Panel.qml"
    echo "Updated Omarchy shell audio plugin output slider bounds."
fi

if command -v omarchy-plugin-validate &>/dev/null && [ -d "$PLUGIN_DIR" ]; then
    omarchy-plugin-validate "$PLUGIN_DIR"
fi

if command -v omarchy-restart-shell &>/dev/null; then
    omarchy-restart-shell >/dev/null 2>&1 || true
fi

echo "Volume 150% fix applied successfully!"
