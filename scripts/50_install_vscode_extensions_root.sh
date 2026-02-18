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
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
EXT_FILE="$SCRIPT_DIR/../templates/learner/dot_config/Code/User/extensions.txt"

if [[ ! -f "$EXT_FILE" ]]; then
  echo "Missing extension list: $EXT_FILE"
  exit 1
fi

while IFS= read -r ext; do
  [[ -z "$ext" ]] && continue
  echo "Installing VS Code extension: $ext"
  sudo -u "$USER_NAME" -H bash -lc "code --install-extension '$ext' --force" || echo "Skipped/failed: $ext"
done < "$EXT_FILE"

echo "VS Code extension pass complete."
