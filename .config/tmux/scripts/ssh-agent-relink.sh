#!/bin/sh
# Point the stable agent socket at this connection's forwarded one (keeps the
# agent alive across reconnects for already-running shells).
session=$1
stable="$HOME/.ssh/agent.sock"
sock=$(tmux show-environment -t "$session" SSH_AUTH_SOCK 2>/dev/null | sed -n 's/^SSH_AUTH_SOCK=//p')
case "$sock" in /*) [ "$sock" != "$stable" ] && [ -S "$sock" ] && ln -sf "$sock" "$stable" ;; esac
tmux set-environment -t "$session" SSH_AUTH_SOCK "$stable"
