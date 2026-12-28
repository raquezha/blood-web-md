#!/usr/bin/env bash
# Install the exact candidate from a temporary Git tag, then test a distinct consumer.
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TAG="$(cd "$ROOT"; bash scripts/release-version.sh)"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT
mkdir "$WORK/package" "$WORK/consumer"
# Include only library source and manifest; no private or developer state.
cp "$ROOT/"*.blood "$ROOT/LICENSE" "$WORK/package/"
git -C "$WORK/package" init -q
git -C "$WORK/package" add .
git -C "$WORK/package" -c user.name='CI' -c user.email='ci@example.invalid' commit -qm "Test $TAG"
git -C "$WORK/package" tag "$TAG"
cat > "$WORK/consumer/package.blood" <<'PKG'
Package {
    name: "smoke"
    caps: []
    toolchain: "0.0.25"
}
PKG
cat > "$WORK/consumer/smoke_tests.blood" <<'TEST'
namespace smoke

test "consume tagged Markdown package" {
    let html = content_render.render("A note[^n].\n\n[^n]: Text.")
    assert html.contains("data-footnote-ref")
    assert html.contains("Text.")
}
TEST
(
  cd "$WORK/consumer"
  export BLOOD_PKG_ALLOW_LOCAL=1
  blood pkg add "file://$WORK/package" --tag "$TAG" --name content_render
  blood check
  blood test
)
