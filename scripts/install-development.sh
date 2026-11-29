#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
REPO_DIR="$(cd -- "$SCRIPT_DIR/.." && pwd)"

"$SCRIPT_DIR/install-packages.sh" "$REPO_DIR/packages/development.dnf"

"$SCRIPT_DIR/install-mise.sh"
"$SCRIPT_DIR/install-java.sh"
"$SCRIPT_DIR/install-node.sh"
"$SCRIPT_DIR/install-rust.sh"

if [[ -n "${ZIG_VERSION:-}" ]]; then
    "$SCRIPT_DIR/install-zig.sh" "$ZIG_VERSION"
else
    echo "Zig skipped. Set ZIG_VERSION to install it."
fi
