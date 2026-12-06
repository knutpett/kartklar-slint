#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p build/diagnostics
compiler=external/slint/bin/slint-compiler

check_error() {
    local name=$1
    local message=$2
    if "$compiler" --edition 1.19 --style material "build/diagnostics/$name.slint" \
        -o "build/diagnostics/$name.h" >"build/diagnostics/$name.log" 2>&1; then
        echo "Expected a compilation failure: $name" >&2
        exit 1
    fi
    rg --fixed-strings "$message" "build/diagnostics/$name.log"
}

cat > build/diagnostics/unknown-property.slint <<'SLINT'
export component Broken inherits Window {
    unknown-property: 42;
}
SLINT
check_error unknown-property 'Unknown property'

cat > build/diagnostics/wrong-type.slint <<'SLINT'
export component Broken inherits Window {
    width: "not a length";
}
SLINT
check_error wrong-type 'Cannot convert'
