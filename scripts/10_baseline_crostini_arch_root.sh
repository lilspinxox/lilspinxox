#!/usr/bin/env bash
set -euo pipefail

if [[ ${EUID} -ne 0 ]]; then
  echo "Run as root (sudo)."
  exit 1
fi

# Keep baseline focused: core development + editor + terminal workflow.
PKGS=(
  git
  openssh
  curl
  wget
  unzip
  zip
  jq
  ripgrep
  fd
  fzf
  bat
  tree
  neovim
  fish
  kitty
  code
  tmux
  zellij
  nodejs
  npm
  python
  python-pip
)

echo "[1/3] Refreshing package metadata and upgrading system"
pacman -Syu --noconfirm

echo "[2/3] Installing baseline packages"
pacman -S --needed --noconfirm "${PKGS[@]}"

echo "[3/3] Ensuring sudo and wheel policy"
if ! grep -Eq '^%wheel\s+ALL=\(ALL:ALL\)\s+ALL' /etc/sudoers; then
  cp /etc/sudoers "/etc/sudoers.bak.$(date +%Y%m%d-%H%M%S)"
  sed -i 's/^# \(%wheel ALL=(ALL:ALL) ALL\)$/\1/' /etc/sudoers
fi

echo "Baseline complete."
