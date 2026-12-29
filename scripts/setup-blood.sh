#!/usr/bin/env bash
set -euo pipefail
VERSION=0.0.26
ARCHIVE="blood-${VERSION}-linux-x86_64.tar.gz"
SHA=48d8559540831112ae35d5699db990eec5176566eee8e3ac29505fd34e62c1e6
OUT="${1:?Provide an empty destination directory}"
test "$(uname -s)" = Linux && test "$(uname -m)" = x86_64
mkdir -p "$OUT"
OUT="$(cd "$OUT" && pwd)"
test -z "$(find "$OUT" -mindepth 1 -maxdepth 1 -print -quit)"
curl -fsSL --retry 3 "https://github.com/anomalyco/blood/releases/download/v$VERSION/$ARCHIVE" -o "$OUT/$ARCHIVE"
(cd "$OUT"; printf '%s  %s\n' "$SHA" "$ARCHIVE" | sha256sum -c -; tar -xzf "$ARCHIVE")
"$OUT/blood" --version | grep -F "blood $VERSION "
