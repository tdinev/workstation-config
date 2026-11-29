#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
REPO_DIR="$(cd -- "$SCRIPT_DIR/.." && pwd)"

# Runtime versions can be overridden when invoking this script.
JAVA_VERSION="${JAVA_VERSION:-temurin-25}"
NODE_VERSION="${NODE_VERSION:-24}"
ZIG_VERSION="${ZIG_VERSION:-}"

if ! command -v toolbox >/dev/null 2>&1; then
    echo "Toolbox is not installed on the host." >&2
    exit 1
fi

# Check whether a Toolbox already exists.
toolbox_exists() {
    toolbox list -c 2>/dev/null | grep -Fq "$1"

}

create_toolbox() {
    local name="$1"

    if toolbox_exists "$name"; then
        echo "Toolbox '$name' already exists."
    else
        echo "Creating Toolbox '$name'..."
        toolbox create --container "$name"
    fi
}

run_script() {
    local container="$1"
    local script="$2"

    echo
    echo "[$container] Running $script..."

    toolbox run --container "$container" \
            bash "$REPO_DIR/scripts/$script"
}

# Ensure scripts are executable.
chmod +x "$SCRIPT_DIR"/*.sh

# 1. General CLI environment.
create_toolbox general
run_script general install-common.sh

# 2. Development environment.
create_toolbox development
run_script development install-common.sh

toolbox run --container development \
        env JAVA_VERSION="$JAVA_VERSION" \
        NODE_VERSION="$NODE_VERSION" \
        ZIG_VERSION="$ZIG_VERSION" \
        bash "$REPO_DIR/scripts/install-development.sh"

# 3. Infrastructure environment.
create_toolbox infrastructure
run_script infrastructure install-common.sh
run_script infrastructure install-infrastructure.sh

echo
echo "All requested Toolboxes have been bootstrapped."
echo
echo "Enter them with:"
echo "  toolbox enter general"
echo "  toolbox enter development"
echo "  toolbox enter infrastructure"
