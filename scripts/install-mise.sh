#!/usr/bin/env bash
set -euo pipefail

MISE="$HOME/.local/bin/mise"

if [[ -x "$MISE" ]]; then
    echo "mise is already installed."
    exit 0
fi

mkdir -p "$HOME/.local/bin"

echo "Installing mise..."

curl --proto '=https' --tlsv1.2 -fsSL \
     https://mise.run | sh

if [[ ! -x "$MISE" ]]; then
    echo "mise installation failed." >&2
    exit 1
fi

echo "Installed: $("$MISE" --version)"
