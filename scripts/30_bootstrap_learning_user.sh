#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 2 ]]; then
  echo "Usage: $0 <git_name> <git_email>"
  exit 1
fi

GIT_NAME="$1"
GIT_EMAIL="$2"

mkdir -p "$HOME/.config" "$HOME/.local/bin" "$HOME/.local/share" "$HOME/src"

# Safe baseline git identity for learning repos.
git config --global user.name "$GIT_NAME"
git config --global user.email "$GIT_EMAIL"
git config --global init.defaultBranch main
git config --global pull.rebase false

# Friendly shell defaults without overriding user's existing shell framework.
if ! grep -q "HISTSIZE=" "$HOME/.bashrc" 2>/dev/null; then
  cat >> "$HOME/.bashrc" << 'BASHRC'
# lilspin learning baseline
export EDITOR=nvim
export VISUAL=nvim
export HISTSIZE=10000
export HISTFILESIZE=20000
BASHRC
fi

mkdir -p "$HOME/.config/fish"
if ! grep -q "lilspin learning baseline" "$HOME/.config/fish/config.fish" 2>/dev/null; then
  cat >> "$HOME/.config/fish/config.fish" << 'FISHRC'
# lilspin learning baseline
set -gx EDITOR nvim
set -gx VISUAL nvim
fish_add_path $HOME/.local/bin
FISHRC
fi

# IDE and assistant workspace locations.
mkdir -p "$HOME/.config/Code/User" "$HOME/.config/codex" "$HOME/.config/chatgpt"

cat > "$HOME/.config/lilspin-profile.env" << 'ENVFILE'
# Source this in shell profile if needed.
export EDITOR=nvim
export VISUAL=nvim
export PATH="$HOME/.local/bin:$PATH"
ENVFILE

echo "User bootstrap complete."
echo "Next manual steps:"
echo "  1) Sign in to ChatGPT app/website"
echo "  2) Install and authenticate Codex CLI"
echo "  3) Install preferred IDE (VS Code/Zed)"
