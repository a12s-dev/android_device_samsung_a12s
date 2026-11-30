#!/usr/bin/env bash
# Re-apply local LineageOS 24 patches after repo sync.
# Usage: ./apply.sh [TREE_ROOT]   (TREE_ROOT defaults to current directory)
set -euo pipefail
ROOT="${1:-$(pwd)}"
HERE="$(cd "$(dirname "$0")" && pwd)"

apply_one() {
    local repo="$1"
    local patch="$2"
    if git -C "$ROOT/$repo" apply --reverse --check "$patch" 2>/dev/null; then
        echo "Already applied: $(basename "$patch") -> $repo"
    else
        git -C "$ROOT/$repo" apply --3way "$patch"
        echo "Applied: $(basename "$patch") -> $repo"
    fi
}

apply_one "frameworks/base" "$HERE/0001-frameworks-base-blur-default-off.patch"
apply_one "packages/apps/Settings" "$HERE/0002-frameworks-settings-blur-default-off.patch"
apply_one "hardware/samsung_slsi-linaro/graphics" "$HERE/0003-hwc3-fix-brightness-underflow.patch"
apply_one "hardware/samsung_slsi-linaro/camera" "$HERE/0004-camera-n23-a12s-gc5035-sr846.patch"
