#!/usr/bin/env bash
# Re-apply local PixelOS 17 QPR2 patches after repo sync.
# Usage: ./apply.sh [TREE_ROOT]   (TREE_ROOT defaults to current directory)
set -euo pipefail
ROOT="${1:-$(pwd)}"
HERE="$(cd "$(dirname "$0")" && pwd)"

apply_one() {
    local repo="$1"
    local patch="$2"
    if [ ! -d "$ROOT/$repo" ]; then
        echo "Skipping (missing repo): $repo"
        return 0
    fi
    if git -C "$ROOT/$repo" apply --reverse --check "$patch" 2>/dev/null; then
        echo "Already applied: $(basename "$patch") -> $repo"
    else
        git -C "$ROOT/$repo" apply --3way "$patch"
        echo "Applied: $(basename "$patch") -> $repo"
    fi
}

apply_one "hardware/samsung_slsi-linaro/graphics" "$HERE/0003-hwc3-fix-brightness-underflow.patch"
apply_one "hardware/samsung_slsi-linaro/camera" "$HERE/0004-camera-n23-a12s-gc5035-sr846.patch"
apply_one "packages/apps/Aperture" "$HERE/0005-aperture-mfnr-ltm-low-fps.patch"
apply_one "system/libbase" "$HERE/0006-libbase-trim-string-compat.patch"
apply_one "hardware/samsung_slsi/scsc_wifibt/wifi_hal" "$HERE/0007-wifi-hal-slsi-fix-lls-peer-bssload-and-bounds.patch"
apply_one "hardware/samsung" "$HERE/0008-hardware-samsung-drop-lineage-sdk-dep.patch"
