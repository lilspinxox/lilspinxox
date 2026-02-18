#!/usr/bin/env bash
set -euo pipefail

if [[ ${EUID} -ne 0 ]]; then
  echo "Run as root (sudo)."
  exit 1
fi

if [[ $# -lt 1 ]]; then
  echo "Usage: $0 <username> [github_profile_url]"
  exit 1
fi

USER_NAME="$1"
GH_PROFILE_URL="${2:-}"
HOME_DIR="/home/$USER_NAME"
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
TPL_DIR="$(cd -- "$SCRIPT_DIR/../templates/learner" && pwd)"

if ! id "$USER_NAME" >/dev/null 2>&1; then
  echo "User not found: $USER_NAME"
  exit 1
fi

install -d -m 755 -o "$USER_NAME" -g "$USER_NAME" "$HOME_DIR/.config/codex"
install -d -m 755 -o "$USER_NAME" -g "$USER_NAME" "$HOME_DIR/.config/Code/User"
install -d -m 755 -o "$USER_NAME" -g "$USER_NAME" "$HOME_DIR/.config/fish"
install -d -m 755 -o "$USER_NAME" -g "$USER_NAME" "$HOME_DIR/.local/bin"
install -d -m 755 -o "$USER_NAME" -g "$USER_NAME" "$HOME_DIR/.local/state/lilspin"

install -m 644 -o "$USER_NAME" -g "$USER_NAME" "$TPL_DIR/dot_config/codex/config.toml" "$HOME_DIR/.config/codex/config.toml"
install -m 644 -o "$USER_NAME" -g "$USER_NAME" "$TPL_DIR/dot_config/codex/prompt.txt" "$HOME_DIR/.config/codex/prompt.txt"
install -m 644 -o "$USER_NAME" -g "$USER_NAME" "$TPL_DIR/dot_config/Code/User/settings.json" "$HOME_DIR/.config/Code/User/settings.json"
install -m 644 -o "$USER_NAME" -g "$USER_NAME" "$TPL_DIR/dot_config/fish/config.fish" "$HOME_DIR/.config/fish/config.fish"
install -m 755 -o "$USER_NAME" -g "$USER_NAME" "$TPL_DIR/dot_local/bin/dev-weekly-maintenance" "$HOME_DIR/.local/bin/dev-weekly-maintenance"

sudo -u "$USER_NAME" -H bash -lc "git config --global user.name '$USER_NAME'; git config --global user.email 'rorodp7@gmail.com'; git config --global github.user '$USER_NAME'"

if [[ -n "$GH_PROFILE_URL" ]]; then
  install -d -m 755 -o "$USER_NAME" -g "$USER_NAME" "$HOME_DIR/.config/lilspin"
  cat > "$HOME_DIR/.config/lilspin/profile.env" <<ENVFILE
GITHUB_PROFILE_URL=$GH_PROFILE_URL
ENVFILE
  chown "$USER_NAME:$USER_NAME" "$HOME_DIR/.config/lilspin/profile.env"
fi

echo "Profile applied for $USER_NAME"
