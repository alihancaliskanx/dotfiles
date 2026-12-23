# 10-plugins — oh-my-zsh, theme, completion. Loaded BEFORE the aliases so that
# oh-my-zsh's own aliases can be overridden by 20-aliases.zsh.

bindkey -v

export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="powerlevel10k/powerlevel10k"

# ── Autosuggestions (Real-time inline ghost text) ─────────────────────────────
# Suggests from history first, then falls back to completion engine.
# Always visible as you type — no manual trigger needed.
export ZSH_AUTOSUGGEST_STRATEGY=(history completion)
export ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=8'

# ── zsh-autocomplete (live completion dropdown as you type) ──────────────────
# Per the README, zsh-autocomplete MUST be sourced BEFORE compinit and other
# plugins. It manages its own compinit internally. Skip in dumb/non-TTY or
# terminfo-incomplete environments where terminfo[kcbt] is unset under NO_unset.
_use_zsh_autocomplete=0
if [[ ${TERM:-dumb} != dumb && -t 0 && -t 1 && -r "$ZSH/custom/plugins/zsh-autocomplete/zsh-autocomplete.plugin.zsh" ]]; then
  zmodload -F zsh/terminfo p:terminfo 2>/dev/null
  if (( ${+terminfo[kcbt]} )); then
    _use_zsh_autocomplete=1
    zstyle ':autocomplete:*' min-input 1
    zstyle ':autocomplete:*' delay 0.05
    zstyle ':autocomplete:*' list-lines 16
    zstyle ':autocomplete:*' widget-style menu-select
    source "$ZSH/custom/plugins/zsh-autocomplete/zsh-autocomplete.plugin.zsh"

    # Prevent oh-my-zsh from running compinit again (zsh-autocomplete already handles
    # completion) or clobbering ~/.zcompdump with an empty metadata-only file.
    ZSH_DISABLE_COMPFIX=true
    ZSH_COMPDUMP="${XDG_CACHE_HOME:-$HOME/.cache}/zsh/omz-noop.zcompdump"
    function compinit { : ; }
  fi
fi

plugins=(
    history
    git
    colorize
    python
    ssh
    sudo
    tmux
    copybuffer
    you-should-use
    web-search
    autoswitch_virtualenv
    zsh-interactive-cd
    fzf
    zsh-autosuggestions
    zsh-syntax-highlighting
)

# Guard: keeps the shell from blowing up entirely on a clean machine where
# oh-my-zsh is not installed yet. To install it: install.sh, or the bootstrap
# step in the README.
if [[ -r "$ZSH/oh-my-zsh.sh" ]]; then
  source "$ZSH/oh-my-zsh.sh"
else
  print -u2 "! oh-my-zsh not found ($ZSH) — run dotfiles/install.sh."
fi

# Restore real compinit if stubbed above.
if (( _use_zsh_autocomplete )); then
  unfunction compinit 2>/dev/null
  autoload -Uz compinit
fi
unset _use_zsh_autocomplete

# ── Autosuggestions: always-on in vi-mode ────────────────────────────────────
# By default vi-mode (bindkey -v) breaks inline ghost-text acceptance.
# These bindings ensure suggestions are always visible and can be accepted
# with Right Arrow, Ctrl+F (forward-char, fish-style), or Ctrl+E (end of line).
bindkey -M viins '^[[C' autosuggest-accept        # Right Arrow
bindkey -M viins '^[OC' autosuggest-accept        # Right Arrow (application mode)
bindkey -M viins '^E'   autosuggest-accept        # Ctrl+E  (end of line)
bindkey -M viins '^F'   autosuggest-accept        # Ctrl+F  (forward char)

# ── Kill Alt+A ───────────────────────────────────────────────────────────────
bindkey -r '^[a' 2>/dev/null
bindkey -M viins -r '^[a' 2>/dev/null
bindkey -M emacs -r '^[a' 2>/dev/null

# ── fzf (Ctrl+R, Ctrl+T, Alt+C) ──────────────────────────────────────────────
command -v fzf >/dev/null && source <(fzf --zsh)

# ── Restore zsh-autocomplete up/down arrows ──────────────────────────────────
# oh-my-zsh overrides these, so we put them at the end.
bindkey '^[[A' up-line-or-search
bindkey '^[[B' down-line-or-select
bindkey '^[OA' up-line-or-search
bindkey '^[OB' down-line-or-select
bindkey -M viins '^[[A' up-line-or-search
bindkey -M viins '^[[B' down-line-or-select
bindkey -M viins '^[OA' up-line-or-search
bindkey -M viins '^[OB' down-line-or-select

# ── Shift+Enter (CSI-u) to insert newline ────────────────────────────────────
function insert_newline {
    LBUFFER+=$'\n'
}
zle -N insert_newline
bindkey '^[[13;2u' insert_newline
bindkey -M viins '^[[13;2u' insert_newline
