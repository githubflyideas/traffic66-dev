#!/usr/bin/env bash
# Runs the key tests kept here against a checkout of the public traffic66
# repository. The checkout is copied to a temporary directory first, so these
# files never land in the public working tree (and cannot be committed there
# by accident).
#
#   ./verify.sh /path/to/traffic66            # go test on the packages these tests touch
#   ./verify.sh /path/to/traffic66 -race      # extra flags go to go test
set -euo pipefail
here=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
src=${1:?usage: verify.sh PATH_TO_PUBLIC_CHECKOUT [go test flags]}; shift
work=$(mktemp -d); trap 'rm -rf "$work"' EXIT
cp -a "$src/." "$work/"
cp -a "$here/overlay/." "$work/"
cd "$work"
pkgs=$(cd "$here/overlay" && find . -name '*_test.go' -printf '%h\n' | sort -u)
if [ -n "$pkgs" ]; then go test "$@" $pkgs; fi
for t in $(cd "$here/overlay" && find . -name '*.test.cjs'); do node --test "$t"; done
for t in $(cd "$here/overlay" && find ./tests -name '*.cjs' 2>/dev/null); do node "$t"; done
