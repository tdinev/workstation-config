#!/usr/bin/env bash
set -euo pipefail

NODE_VERSION="${NODE_VERSION:-24}"
MISE="$HOME/.local/bin/mise"

if [[ ! -x "$MISE" ]]; then
    echo "mise is not installed." >&2
    exit 1
fi

echo "Installing Node.js: $NODE_VERSION"

"$MISE" install "node@$NODE_VERSION"

echo "Node.js installation completed."
