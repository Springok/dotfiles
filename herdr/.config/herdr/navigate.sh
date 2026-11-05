#!/usr/bin/env bash
# vim-tmux-navigator equivalent for herdr.
# Bound to ctrl+h/j/k/l via [[keys.command]] in config.toml.
#   usage: navigate.sh <left|down|up|right>
# If the focused pane runs (n)vim, forward the ctrl key so vim can move between
# its own splits (vim calls back into herdr at its edges). Otherwise focus the
# neighboring herdr pane.
set -u
dir=$1
herdr=${HERDR_BIN_PATH:-herdr}
pane=${HERDR_ACTIVE_PANE_ID:?}

case $dir in
  left) key=ctrl+h ;; down) key=ctrl+j ;; up) key=ctrl+k ;; right) key=ctrl+l ;;
  *) echo "bad direction: $dir" >&2; exit 2 ;;
esac

# Foreground process names of the pane, e.g. "nvim", "zsh", "fzf".
procs=$("$herdr" pane process-info --pane "$pane" 2>/dev/null |
  grep -o '"name":"[^"]*"' | cut -d'"' -f4)

if grep -qiE '^(g?(view|l?n?vim?x?)(diff)?|fzf)$' <<<"$procs"; then
  exec "$herdr" pane send-keys "$pane" "$key"
else
  exec "$herdr" pane focus --pane "$pane" --direction "$dir" >/dev/null
fi
