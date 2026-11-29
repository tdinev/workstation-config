#!/usr/bin/env bash
set -euo pipefail

JAVA_VERSION="${JAVA_VERSION:-temurin-25}"
MISE="$HOME/.local/bin/mise"

if [[ ! -x "$MISE" ]]; then
    echo "mise is not installed." >&2
    exit 1
fi

echo "Installing Java: $JAVA_VERSION"

"$MISE" install "java@$JAVA_VERSION"

echo "Java installation completed."
