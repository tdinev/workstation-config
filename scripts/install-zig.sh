#!/usr/bin/env bash
set -euo pipefail

VERSION="${1:?Usage: install-zig.sh VERSION}"

case "$(uname -m)" in
    x86_64)
        TARGET="x86_64-linux"
        ;;
    aarch64)
        TARGET="aarch64-linux"
        ;;
    *)
        echo "Unsupported architecture: $(uname -m)" >&2
        exit 1
        ;;
esac

for cmd in curl jq sha256sum tar; do
    command -v "$cmd" >/dev/null || {
        echo "Missing required command: $cmd" >&2
        exit 1
    }
done

INSTALL_DIR="$HOME/.local/opt/zig/$VERSION"
BIN_DIR="$HOME/.local/bin"

mkdir -p "$BIN_DIR"

TEMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TEMP_DIR"' EXIT

METADATA="$(curl -fsSL https://ziglang.org/download/index.json)"

read -r URL SHA256 < <(
    jq -er \
        --arg version "$VERSION" \
        --arg target "$TARGET" \
        '.[$version][$target] | [.tarball, .shasum] | @tsv' \
        <<< "$METADATA"
)

if [[ -z "$URL" || -z "$SHA256" ]]; then
    echo "Could not find Zig $VERSION for $TARGET." >&2
    exit 1
fi

ARCHIVE="$TEMP_DIR/zig.tar.xz"

echo "Downloading Zig $VERSION..."
curl -fL "$URL" -o "$ARCHIVE"

echo "Verifying checksum..."
printf '%s  %s\n' "$SHA256" "$ARCHIVE" | sha256sum --check

if [[ -x "$INSTALL_DIR/zig" ]]; then
    echo "Zig $VERSION is already installed."
else
    mkdir -p "$INSTALL_DIR"
    tar -xJf "$ARCHIVE" --strip-components=1 -C "$INSTALL_DIR"
fi

ln -sfn "$INSTALL_DIR/zig" "$BIN_DIR/zig"

echo
"$BIN_DIR/zig" version
