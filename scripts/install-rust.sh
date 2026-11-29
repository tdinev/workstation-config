#!/usr/bin/env bash
set -euo pipefail

if ! command -v curl >/dev/null 2>&1; then
    echo "curl is required." >&2
    exit 1
fi

if ! command -v rustup >/dev/null 2>&1; then
    echo "Installing rustup..."

    curl --proto '=https' --tlsv1.2 -fsSL \
         https://sh.rustup.rs | sh -s -- -y --profile default
else
    echo "rustup is already installed."
fi

export PATH="$HOME/.cargo/bin:$PATH"

rustup toolchain install stable
rustup default stable
rustup component add rustfmt clippy

echo
rustc --version
cargo --version
rustup --version
