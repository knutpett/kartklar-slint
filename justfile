set shell := ["bash", "-euo", "pipefail", "-c"]

default:
    @just --list

bootstrap:
    bash scripts/bootstrap.sh

configure:
    cmake --preset linux-debug

build: configure
    cmake --build --preset linux-debug

run: build
    ./build/kartklar_slint

mobile: build
    ./build/kartklar_slint --mobile

test: build
    ctest --preset linux-debug

check: test
    ./build/kartklar_slint --mobile --smoke

ide: configure
    /home/knutpett/src/qtcreator/build/qtc21/qtcreator/bin/qtcreator -client "{{justfile_directory()}}/CMakeLists.txt"

diagnostics:
    bash scripts/diagnostics.sh
