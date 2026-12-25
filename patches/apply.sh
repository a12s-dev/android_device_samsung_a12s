#!/usr/bin/env bash
# Re-apply local Android 16 / PixelOS 16 patches after repo sync.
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

# 0005 targets LineageOS 23.2+ Aperture (models/Camera.kt); skip on lineage-22.2
if [ -f "$ROOT/packages/apps/Aperture/app/src/main/java/org/lineageos/aperture/models/Camera.kt" ]; then
    apply_one "packages/apps/Aperture" "$HERE/0005-aperture-mfnr-ltm-low-fps.patch"
else
    echo "Skipping (lineage-22.2 Aperture layout): 0005-aperture-mfnr-ltm-low-fps.patch"
fi

# A16 system/libbase still exposes template Trim; only patch if absent
if [ -f "$ROOT/system/libbase/include/android-base/strings.h" ] && \
   grep -q 'Trim(const std::string&' "$ROOT/system/libbase/include/android-base/strings.h"; then
    echo "Skipping (already present in A16): 0006-libbase-trim-string-compat.patch"
else
    apply_one "system/libbase" "$HERE/0006-libbase-trim-string-compat.patch"
fi

apply_one "hardware/samsung_slsi/scsc_wifibt/wifi_hal" "$HERE/0007-wifi-hal-slsi-fix-lls-peer-bssload-and-bounds.patch"
apply_one "hardware/samsung" "$HERE/0008-hardware-samsung-disable-lineage-sdk-apps.patch"
apply_one "vendor/aosp" "$HERE/0010-vendor-aosp-drop-simple-settings-config.patch"
apply_one "frameworks/base" "$HERE/0011-frameworks-base-backport-telephony-apis.patch"
apply_one "hardware/samsung_slsi-linaro/config" "$HERE/0012-config-a16-enable-gralloc4.patch"
apply_one "device/lineage/sepolicy" "$HERE/0013-lineage-sepolicy-label-fastcharge-service.patch"
