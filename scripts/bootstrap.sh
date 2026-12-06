#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
version=1.19.1
checksum=fd79df65ab912a27a8877fe1a7d1142f6569d92ac3aa8a35d1e67dfb647d9222
archive=.downloads/slint.tar.gz
mkdir -p .downloads external/slint
if [[ ! -f "$archive" ]]; then
    curl -fL "https://github.com/slint-ui/slint/releases/download/v${version}/Slint-cpp-${version}-Linux-x86_64.tar.gz" -o "$archive"
fi
printf '%s  %s\n' "$checksum" "$archive" | sha256sum --check -
tar -xzf "$archive" -C external/slint --strip-components=1
