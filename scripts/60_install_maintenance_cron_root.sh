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
TARGET="/etc/cron.weekly/lilspin-maintenance-reminder-$USER_NAME"

if ! pacman -Q cronie >/dev/null 2>&1; then
  pacman -S --needed --noconfirm cronie
fi

cat > "$TARGET" <<SCRIPT
#!/usr/bin/env bash
set -euo pipefail
su - $USER_NAME -c '$HOME/.local/bin/dev-weekly-maintenance' || true
SCRIPT

chmod 755 "$TARGET"
systemctl enable --now cronie.service

echo "Installed weekly cron reminder: $TARGET"
