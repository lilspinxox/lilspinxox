#!/usr/bin/env bash
set -euo pipefail

if [[ ${EUID} -ne 0 ]]; then
  echo "Run as root (sudo)."
  exit 1
fi

if [[ $# -lt 1 ]]; then
  echo "Usage: $0 <username> [shell]"
  exit 1
fi

USER_NAME="$1"
SHELL_INPUT="${2:-/bin/bash}"
case "$SHELL_INPUT" in
  fish|/bin/fish) USER_SHELL="/bin/fish" ;;
  bash|/bin/bash) USER_SHELL="/bin/bash" ;;
  zsh|/bin/zsh) USER_SHELL="/bin/zsh" ;;
  *) USER_SHELL="$SHELL_INPUT" ;;
esac
SUPP_GROUPS="wheel,video,audio,storage,users"

if id "$USER_NAME" >/dev/null 2>&1; then
  echo "User $USER_NAME already exists; updating groups/shell."
  usermod -G "$SUPP_GROUPS" "$USER_NAME"
  chsh -s "$USER_SHELL" "$USER_NAME"
else
  useradd -m -G "$SUPP_GROUPS" -s "$USER_SHELL" "$USER_NAME"
  echo "Created user: $USER_NAME"
fi

# Ensure only intended supplemental groups are set.
usermod -G "$SUPP_GROUPS" "$USER_NAME"
gpasswd -d "$USER_NAME" root >/dev/null 2>&1 || true

if [[ -n "${STAGE_PASSWORD:-}" ]]; then
  echo "${USER_NAME}:${STAGE_PASSWORD}" | chpasswd
  echo "Password set via STAGE_PASSWORD."
else
  echo "No STAGE_PASSWORD provided. Account password was not changed."
  echo "Set it manually with: passwd $USER_NAME"
fi

# Keep user services available across sessions.
loginctl enable-linger "$USER_NAME" || true

install -d -m 700 -o "$USER_NAME" -g "$USER_NAME" "/home/$USER_NAME/.ssh"
install -d -m 755 -o "$USER_NAME" -g "$USER_NAME" "/home/$USER_NAME/src"
install -d -m 755 -o "$USER_NAME" -g "$USER_NAME" "/home/$USER_NAME/.local"
install -d -m 755 -o "$USER_NAME" -g "$USER_NAME" "/home/$USER_NAME/.local/bin"
chown -R "$USER_NAME:$USER_NAME" "/home/$USER_NAME/.local"

echo "Staged learning user: $USER_NAME"
