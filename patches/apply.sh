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
    elif git -C "$ROOT/$repo" apply --check "$patch" 2>/dev/null; then
        git -C "$ROOT/$repo" apply --3way "$patch"
        echo "Applied: $(basename "$patch") -> $repo"
    else
        echo "Already applied (modified by later patch): $(basename "$patch") -> $repo"
    fi
}

apply_one "hardware/samsung_slsi-linaro/graphics" "$HERE/0003-hwc3-fix-brightness-underflow.patch"
apply_one "hardware/samsung_slsi-linaro/graphics" "$HERE/0009-graphics-hwc3-qpr2-composer3-v6.patch"
apply_one "hardware/samsung_slsi-linaro/exynos" "$HERE/0010-exynos-fix-root-include-dirs.patch"
apply_one "hardware/samsung_slsi-linaro/camera" "$HERE/0004-camera-n23-a12s-gc5035-sr846.patch"
apply_one "packages/apps/Aperture" "$HERE/0005-aperture-mfnr-ltm-low-fps.patch"
apply_one "packages/apps/Aperture" "$HERE/0011-aperture-native-cmath.patch"
apply_one "system/libbase" "$HERE/0006-libbase-trim-string-compat.patch"
apply_one "hardware/samsung_slsi/scsc_wifibt/wifi_hal" "$HERE/0007-wifi-hal-slsi-fix-lls-peer-bssload-and-bounds.patch"
apply_one "hardware/samsung" "$HERE/0008-hardware-samsung-drop-lineage-sdk-dep.patch"

apply_one "build/soong" "$HERE/0012-build-soong-siso-insecure-rbe-no-creds.patch"

apply_one "build/soong" "$HERE/0013-build-soong-siso-reapi-insecure.patch"

apply_one "build/soong" "$HERE/0014-build-soong-siso-bootstrap-reapi-insecure.patch"

apply_one "hardware/samsung_slsi-linaro/exynos" "$HERE/0015-exynos-audio-include-system-audio-header.patch"

apply_one "hardware/samsung_slsi-linaro/exynos" "$HERE/0016-exynos-audio-vendor-mode-count.patch"

apply_one "hardware/samsung_slsi-linaro/graphics" "$HERE/0017-graphics-qpr2-missing-std-headers.patch"

apply_one "hardware/samsung_slsi-linaro/codec2" "$HERE/0018-codec2-qpr2-missing-functional-header.patch"

apply_one "hardware/samsung_slsi-linaro/exynos" "$HERE/0019-exynos-audio-extern-stream-table.patch"

apply_one "bootable/recovery" "$HERE/0020-recovery-disable-verification.patch"
apply_one "device/samsung/a12s-common" "$HERE/0021-a12s-common-recovery-zero-build-date.patch"
