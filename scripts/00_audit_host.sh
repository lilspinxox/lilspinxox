#!/usr/bin/env bash
set -euo pipefail

OUT_DIR="${1:-./artifacts}"
STAMP="$(date +%Y%m%d-%H%M%S)"
OUT_FILE="$OUT_DIR/host-audit-$STAMP.txt"

mkdir -p "$OUT_DIR"

{
  echo "# Host Audit"
  echo "timestamp=$(date --iso-8601=seconds)"
  echo

  echo "## OS"
  uname -a
  echo
  cat /etc/os-release
  echo

  echo "## Identity"
  id
  echo
  whoami
  echo

  echo "## systemd"
  systemctl --version | head -n 1
  echo

  echo "## Home and XDG"
  printf 'HOME=%s\n' "$HOME"
  printf 'XDG_CONFIG_HOME=%s\n' "${XDG_CONFIG_HOME:-$HOME/.config}"
  printf 'XDG_DATA_HOME=%s\n' "${XDG_DATA_HOME:-$HOME/.local/share}"
  printf 'XDG_STATE_HOME=%s\n' "${XDG_STATE_HOME:-$HOME/.local/state}"
  echo

  echo "## Tool presence"
  for cmd in git zsh nvim code codex node npm python uv zellij tmux; do
    if command -v "$cmd" >/dev/null 2>&1; then
      printf 'present: %s -> %s\n' "$cmd" "$(command -v "$cmd")"
    else
      printf 'missing: %s\n' "$cmd"
    fi
  done
  echo

  echo "## Pacman explicit packages"
  pacman -Qe | sort
  echo

  echo "## User services"
  systemctl --user list-unit-files --state=enabled || true
  echo

  echo "## Lingering users"
  loginctl list-users --no-legend || true
} > "$OUT_FILE"

echo "Wrote $OUT_FILE"
