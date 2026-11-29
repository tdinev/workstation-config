#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
REPO_DIR="$(cd -- "$SCRIPT_DIR/.." && pwd)"

"$SCRIPT_DIR/install-packages.sh" \
    "$REPO_DIR/packages/infrastructure.dnf"

"$SCRIPT_DIR/install-openshift.sh"
