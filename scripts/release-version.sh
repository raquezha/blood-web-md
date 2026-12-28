#!/usr/bin/env bash
set -euo pipefail
version="$(sed -nE 's/^[[:space:]]*version: "([0-9]+\.[0-9]+\.[0-9]+)"[[:space:]]*,?$/\1/p' package.blood)"
[[ "$version" =~ ^(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)$ ]]
grep -Fx "## $version" CHANGELOG.md >/dev/null
printf 'v%s\n' "$version"
