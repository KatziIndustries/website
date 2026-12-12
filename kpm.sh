#!/usr/bin/env bash
set -euo pipefail

ARCH="$(uname -m)"
URL="https://github.com/KatziIndustries/KatziPackageManager/releases/latest/download/kpm-linux-${ARCH}.tar.gz"
TMP="$(mktemp -d)"

trap 'rm -rf "$TMP"' EXIT

echo "Downloading KPM for ${ARCH}..."

curl --progress-bar -fL "$URL" -o "$TMP/kpm.tar.gz"

tar -xzf "$TMP/kpm.tar.gz" -C "$TMP"

sudo install -m 755 "$TMP/kpm" /usr/local/bin/kpm
sudo install -m 755 "$TMP/libe_sqlite3.so" /usr/local/bin/libe_sqlite3.so
sudo ldconfig

echo "KPM installed successfully!"
