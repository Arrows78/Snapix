#!/bin/sh
# Local CI: release tool tests, release files and translations checks, Swift tests, app build, then the non-interactive self-test.
set -eu
cd "$(dirname "$0")/.."
python3 -B -m unittest discover -s scripts/tests -q
python3 -B scripts/release.py check
python3 -B scripts/check_l10n.py
swift test
./build.sh
python3 -B scripts/check_mcp.py build/Snapix.app/Contents/MacOS/Snapix
out=$(mktemp -d)
build/Snapix.app/Contents/MacOS/Snapix --selftest "$out"
rm -rf "$out"
echo "CI OK"
