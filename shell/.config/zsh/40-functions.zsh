# 40-functions — custom functions.
#
# Rule: anything that does not change the current shell's environment (env, cwd)
# is written as a script under scripts/.local/bin, not here — that way any shell,
# and a keybinding, calls the same code. What stays here are the ones that change env/cwd.

# ── ardupilot development environment ────────────────────────────────────────
ardudev() {
    export PATH="/opt/gcc-arm-none-eabi-10-2020-q4-major/bin:$PATH"
    export PATH="$HOME/Documents/Code/aura_dev_enviroment/aurapilot/Tools/autotest:$PATH"
    echo "🛩  ardupilot toolchain added to PATH"
}

ardupilot_dev() {
    if [ -f "$HOME/venv-ardupilot/bin/activate" ]; then
        source "$HOME/venv-ardupilot/bin/activate"
    else
        echo "❌ no venv: $HOME/venv-ardupilot" >&2
        return 1
    fi
}

# ── sart_checker timer status ────────────────────────────────────────────────
sart_status() {
    systemctl --user status sart_checker.timer
    systemctl --user list-timers sart_checker.timer
}

# ── clear under kitty ────────────────────────────────────────────────────────
# The xterm-kitty terminfo has no E3 capability, so /usr/bin/clear only sends
# \E[H\E[2J: the screen goes blank but everything is still in the scrollback,
# which is exactly what Ctrl+L does. \E[3J is the sequence that drops the
# scrollback (kitty documents it in its own kitty.conf). Other terminals here —
# alacritty, ghostty — do carry E3, so their clear is left alone.
if [[ $TERM == xterm-kitty ]]; then
    clear() { printf '\033[H\033[2J\033[3J' }
fi

# ── old names for the shared scripts ─────────────────────────────────────────
alias sha256_kontrol='sha256-check'
alias ros_docker='ros-docker'

# ── directory & git navigation helpers ───────────────────────────────────────
cpwd() {
    local p="${PWD/#$HOME/~}"
    if command -v wl-copy >/dev/null 2>&1; then
        printf '%s' "$p" | wl-copy
    elif command -v xclip >/dev/null 2>&1; then
        printf '%s' "$p" | xclip -selection clipboard
    else
        printf '%s\n' "$p"
        return 1
    fi
}

repo() {
    local dir
    dir="$({
        if command -v ghq >/dev/null 2>&1; then
            ghq list --full-path 2>/dev/null
        fi
        if [ -d "$HOME/Documents/Code" ] && command -v fd >/dev/null 2>&1; then
            fd -HI --max-depth 3 '^\.git$' "$HOME/Documents/Code" 2>/dev/null | sed 's|/\.git/*$||'
        fi
    } | awk '!seen[$0]++' | sed "s|^$HOME|~|" | fzf --layout=reverse --prompt='repo> ')"
    [ -n "$dir" ] || return 0
    cd "${dir/#\~/$HOME}" || return 1
}

wt() {
    local selected path
    selected="$(git worktree list --porcelain 2>/dev/null | awk '
        /^worktree / { p = substr($0, 10) }
        /^branch /   { b = substr($0, 8); sub("^refs/heads/", "", b); printf "%s\t%s\n", b, p; p = ""; b = "" }
        /^detached$/ { printf "(detached)\t%s\n", p; p = "" }
    ' | fzf --layout=reverse --delimiter=$'\t' --with-nth=1 --prompt='worktree> ' --preview 'git -C {2} log --oneline --color=always -20')"
    [ -n "$selected" ] || return 0
    path="${selected#*$'\t'}"
    cd "$path" || return 1
}
