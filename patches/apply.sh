#!/usr/bin/env bash
# Re-apply the local LineageOS blur-default-off patches after 'repo sync'.
# Usage: ./apply.sh [TREE_ROOT]   (TREE_ROOT defaults to current directory)
set -euo pipefail
ROOT="${1:-$(pwd)}"
HERE="$(cd "$(dirname "$0")" && pwd)"

git -C "$ROOT/frameworks/base" apply --3way "$HERE/0001-frameworks-base-blur-default-off.patch"
git -C "$ROOT/packages/apps/Settings" apply --3way "$HERE/0002-frameworks-settings-blur-default-off.patch"

echo "Applied blur-default-off patches to frameworks/base and packages/apps/Settings."if [ -d "$ROOT/packages/apps/Aperture" ]; then apply_one "packages/apps/Aperture" "$HERE/0005-aperture-mfnr-ltm-low-fps.patch"; fi
