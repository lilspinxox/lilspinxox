#!/usr/bin/env bash
set -euo pipefail

HOME_DIR="$HOME"
PROFILE_ENV="$HOME_DIR/.config/lilspin/profile.env"
if [[ -f "$PROFILE_ENV" ]]; then
  # shellcheck disable=SC1090
  source "$PROFILE_ENV"
fi

PRJROOT="${PRJROOT:-$HOME_DIR/src}"
mkdir -p "$PRJROOT" "$HOME_DIR/.local/state/lilspin"

LOG_FILE="$HOME_DIR/.local/state/lilspin/workflow-launch.log"
{
  echo "[$(date --iso-8601=seconds)] launching workflow"
  echo "PRJROOT=$PRJROOT"
} >> "$LOG_FILE"

kitty --title "Lilspin Codex" --directory "$PRJROOT" fish -lc 'codex' &

if command -v codex-ide >/dev/null 2>&1; then
  codex-ide "$PRJROOT" &
else
  code "$PRJROOT" &
fi

if command -v chromium >/dev/null 2>&1; then
  chromium --new-window "https://chatgpt.com" "https://github.com" &
elif command -v google-chrome-stable >/dev/null 2>&1; then
  google-chrome-stable --new-window "https://chatgpt.com" "https://github.com" &
elif command -v google-chrome >/dev/null 2>&1; then
  google-chrome --new-window "https://chatgpt.com" "https://github.com" &
else
  xdg-open "https://chatgpt.com" >/dev/null 2>&1 || true
  xdg-open "https://github.com" >/dev/null 2>&1 || true
fi
