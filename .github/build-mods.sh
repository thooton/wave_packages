#!/usr/bin/env bash
set -euo pipefail
mods/tools/setup.sh
mods/tools/test.sh
mkdir modules
for path in "$@"; do
    echo "::group::$path"
    rm -rf "$path/out"
    "$path/tools/test.sh"
    "$path/tools/build.sh"
    "$path/tools/package.sh"
    cp "$path"/out/*.zip modules/
    echo '::endgroup::'
done
