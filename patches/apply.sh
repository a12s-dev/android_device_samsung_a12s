#!/usr/bin/env bash
# Re-apply local Android 13 / PixelOS 13 patches after repo sync.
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
apply_one "hardware/samsung_slsi-linaro/camera" "$HERE/0004-camera-n23-a12s-gc5035-sr846.patch"

# 0005 targets LineageOS 23.2+ Aperture (models/Camera.kt); skip on a13
echo "Skipping (lineage-23.2+ Aperture layout): 0005-aperture-mfnr-ltm-low-fps.patch"

# a13 system/libbase already provides Trim(const std::string&)
if [ -f "$ROOT/system/libbase/include/android-base/strings.h" ] && \
   grep -q 'Trim(const std::string&' "$ROOT/system/libbase/include/android-base/strings.h"; then
    echo "Skipping (already present in A13): 0006-libbase-trim-string-compat.patch"
else
    apply_one "system/libbase" "$HERE/0006-libbase-trim-string-compat.patch"
fi

apply_one "hardware/samsung_slsi/scsc_wifibt/wifi_hal" "$HERE/0007-wifi-hal-slsi-fix-lls-peer-bssload-and-bounds.patch"
apply_one "hardware/samsung" "$HERE/0008-hardware-samsung-disable-lineage-sdk-apps.patch"
apply_one "vendor/google/gms" "$HERE/0009-vendor-gms-drop-missing-overlays.patch"
apply_one "vendor/aosp" "$HERE/0010-vendor-aosp-drop-simple-settings-config.patch"
apply_one "hardware/samsung_slsi-linaro/camera" "$HERE/0011-camera-n23-a14-soong-config.patch"
apply_one "hardware/samsung_slsi-linaro/exynos" "$HERE/0012-exynos-convert-needed-libs-to-bp.patch"
apply_one "hardware/samsung_slsi-linaro/graphics" "$HERE/0013-graphics-libscaler-to-bp.patch"
apply_one "hardware/samsung_slsi-linaro/graphics" "$HERE/0014-graphics-libhwjpeg-giantmscl-to-bp.patch"
apply_one "hardware/samsung" "$HERE/0015-hardware-samsung-drop-source-libsecril-client.patch"
apply_one "hardware/samsung_slsi-linaro/config" "$HERE/0016-config-a14-enable-universal3830-hwc3-gralloc4.patch"
apply_one "hardware/samsung_slsi-linaro/exynos" "$HERE/0017-exynos-a14-add-cpboot-v3-and-audio-name.patch"
apply_one "hardware/samsung_slsi-linaro/exynos" "$HERE/0018-exynos-v4l2-include-paths.patch"
apply_one "build/make" "$HERE/0019-build-make-add-soong-config-set-bool.patch"
apply_one "hardware/samsung_slsi-linaro/exynos" "$HERE/0025-exynos-import-gralloc4.patch"
apply_one "hardware/samsung_slsi-linaro/exynos" "$HERE/0020-exynos-gralloc4-string8-empty.patch"
apply_one "vendor/aosp" "$HERE/0022-vendor-aosp-kernel-drop-clang-extra-flags.patch"
apply_one "hardware/samsung" "$HERE/0026-hardware-samsung-import-aidl-radio-stack.patch"
apply_one "hardware/samsung" "$HERE/0027-hardware-samsung-add-camera3-headers.patch"
apply_one "packages/modules/Connectivity" "$HERE/0028-connectivity-drop-lineage-sdk.patch"
apply_one "hardware/samsung_slsi-linaro/interfaces" "$HERE/0029-interfaces-drop-sbwc-service.patch"
apply_one "hardware/samsung_slsi-linaro/exynos" "$HERE/0030-exynos-drop-duplicate-audioproxy.patch"
apply_one "hardware/samsung_slsi-linaro/graphics" "$HERE/0031-graphics-hwc-use-gralloc4-allocator.patch"
apply_one "hardware/samsung_slsi-linaro/exynos" "$HERE/0032-exynos-audio-a13-fixes.patch"
apply_one "hardware/samsung_slsi-linaro/camera" "$HERE/0033-camera-drop-unused-hal-getcameraid-decl.patch"
apply_one "hardware/samsung_slsi-linaro/graphics" "$HERE/0034-graphics-libhwjpeg-a13-format.patch"
apply_one "hardware/samsung_slsi-linaro/exynos" "$HERE/0035-exynos-a13-backport-video-and-graphicbuffer.patch"
apply_one "hardware/samsung_slsi-linaro/exynos" "$HERE/0036-exynos-gralloc4-hwc-compat.patch"
apply_one "hardware/samsung_slsi-linaro/graphics" "$HERE/0037-graphics-a13-libacryl-stride-api.patch"
apply_one "hardware/samsung_slsi-linaro/graphics" "$HERE/0038-graphics-hwc3-gralloc4-compat.patch"
apply_one "hardware/samsung_slsi-linaro/camera" "$HERE/0039-camera-a13-build-fixes.patch"
apply_one "hardware/samsung" "$HERE/0040-hardware-samsung-sehradiomanager-config.patch"
apply_one "hardware/samsung_slsi-linaro/exynos" "$HERE/0041-exynos-libcsc-link-libexynosgscaler.patch"
apply_one "hardware/samsung_slsi-linaro/graphics" "$HERE/0042-graphics-libgscaler-to-bp.patch"
apply_one "frameworks/base" "$HERE/0043-frameworks-base-add-telephony-permissions-is-shell.patch"
apply_one "vendor/aosp" "$HERE/0044-vendor-aosp-bacon-build-default-goal.patch"

apply_one "bootable/recovery" "$HERE/0045-recovery-disable-package-verification.patch"

apply_one "build/soong" "$HERE/0046-build-soong-allow-lineage-health-boot-jar-package.patch"

apply_one "hardware/samsung_slsi-linaro/graphics" "$HERE/0047-graphics-exynos850-match-decon-win-config-data-abi.patch"

apply_one "vendor/aosp" "$HERE/0048-vendor-aosp-disable-adb-auth-for-bringup.patch"
