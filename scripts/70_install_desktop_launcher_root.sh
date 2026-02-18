#!/usr/bin/env bash
set -euo pipefail

if [[ ${EUID} -ne 0 ]]; then
  echo "Run as root (sudo)."
  exit 1
fi

if [[ $# -lt 1 ]]; then
  echo "Usage: $0 <username>"
  exit 1
fi

USER_NAME="$1"
HOME_DIR="/home/$USER_NAME"
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
TPL_DIR="$(cd -- "$SCRIPT_DIR/../templates/learner" && pwd)"

if ! id "$USER_NAME" >/dev/null 2>&1; then
  echo "User not found: $USER_NAME"
  exit 1
fi

install -d -m 755 -o "$USER_NAME" -g "$USER_NAME" "$HOME_DIR/.local/bin" "$HOME_DIR/.local/share/applications" "$HOME_DIR/.local/state/lilspin"
install -m 755 -o "$USER_NAME" -g "$USER_NAME" "$TPL_DIR/dot_local/bin/lilspin-workflow.sh" "$HOME_DIR/.local/bin/lilspin-workflow.sh"
install -m 755 -o "$USER_NAME" -g "$USER_NAME" "$TPL_DIR/dot_local/bin/lilspin-hook" "$HOME_DIR/.local/bin/lilspin-hook"

# Desktop file requires absolute home path in Exec.
sed "s#/home/lilspinxox#/home/$USER_NAME#g" "$TPL_DIR/dot_local/share/applications/lilspin.desktop" > "$HOME_DIR/.local/share/applications/lilspin.desktop"
chown "$USER_NAME:$USER_NAME" "$HOME_DIR/.local/share/applications/lilspin.desktop"
chmod 644 "$HOME_DIR/.local/share/applications/lilspin.desktop"

echo "Installed lilspin desktop launcher for $USER_NAME"
