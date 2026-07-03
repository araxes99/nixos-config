#!/usr/bin/env bash
set -euo pipefail

CONFIG_DIR="$HOME/nixos-config"
cd "$CONFIG_DIR"

# Message de commit passé en argument, sinon demande interactive
if [ -n "${1:-}" ]; then
    COMMIT_MSG="$1"
else
    read -rp "Message de commit : " COMMIT_MSG
fi

echo "==> Test de la configuration (dry-build)..."
sudo nixos-rebuild dry-build --flake .#nixos-vm

echo "==> Application de la configuration..."
sudo nixos-rebuild switch --flake .#nixos-vm

echo "==> Commit Git..."
git add .

# Ne commit que s'il y a réellement des changements
if git diff --cached --quiet; then
    echo "==> Aucun changement à committer."
else
    git commit -m "$COMMIT_MSG"
    echo "==> Push vers GitHub..."
    git push
fi

echo "✅ Terminé."
