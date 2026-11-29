#!/usr/bin/env bash
set -euo pipefail

PACKAGE_FILE="${1:?Usage: install-packages.sh PACKAGE_FILE}"

if [[ ! -f "$PACKAGE_FILE" ]]; then
    echo "Package file not found: $PACKAGE_FILE" >&2
    exit 1
fi

if [[ ! -f /run/.toolboxenv ]]; then
    echo "This script must run inside Toolbx." >&2
    exit 1
fi

mapfile -t packages < <(
    grep -Ev '^[[:space:]]*(#|$)' "$PACKAGE_FILE"
)

if (( ${#packages[@]} == 0 )); then
    echo "No packages specified in $PACKAGE_FILE"
    exit 0
fi

echo "Installing packages from $PACKAGE_FILE:"
printf '  %s\n' "${packages[@]}"

sudo dnf install -y "${packages[@]}"
sudo dnf clean all
