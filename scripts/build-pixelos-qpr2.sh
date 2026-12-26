#!/usr/bin/env bash
# Build PixelOS 17 QPR2 (seventeen-qpr2 / cp4a) for Galaxy A12s (custom_a12s).
# Usage: ./device/samsung/a12s/scripts/build-pixelos-qpr2.sh [userdebug|user|eng]
set -euo pipefail

# Child bash processes would re-source ServerHive's BASH_ENV profile and force ninja.
unset BASH_ENV

VARIANT="${1:-userdebug}"
ROOT="$(pwd)"

if [ ! -f "$ROOT/build/envsetup.sh" ]; then
    echo "Run this script from the PixelOS source tree root." >&2
    exit 1
fi

# Re-apply device/HAL patches idempotently
"$ROOT/device/samsung/a12s/patches/apply.sh" "$ROOT"

# QPR2 defaults to Siso; override the ServerHive profile's SOONG_NINJA=ninja
export SOONG_NINJA=siso
export SRA_ALLOW_SISO=1

# Fast-build caching defaults (ccache + kernel LRU cache + optional local bazel-remote Siso RBE)
export USE_CCACHE=1
export CCACHE_EXEC="${CCACHE_EXEC:-$(command -v ccache || true)}"
export KERNEL_CACHE_DIR="${KERNEL_CACHE_DIR:-$HOME/.cache/pixelos-kernel-cache}"
export KERNEL_CACHE_MAX_GB="${KERNEL_CACHE_MAX_GB:-40}"
mkdir -p "$KERNEL_CACHE_DIR"

if [ -z "${USE_RBE:-}" ] && (exec 3<>/dev/tcp/127.0.0.1/9092) 2>/dev/null; then
    exec 3>&-
    export USE_RBE=true
    export RBE_service=127.0.0.1:9092
fi
if [ -n "${USE_RBE:-}" ] && [ "${USE_RBE}" != "false" ] && [ "${USE_RBE}" != "0" ]; then
    export USE_RBEPROXY=false
fi

# Keep soong_build memory bounded on smaller hosts while leaving high-RAM servers unconstrained
if [ -z "${GOMEMLIMIT:-}" ]; then
    MEM_GB=$(awk '/MemTotal/ {printf "%d", $2/1024/1024}' /proc/meminfo)
    if [ "$MEM_GB" -le 72 ]; then
        export GOMEMLIMIT="$((MEM_GB * 70 / 100))GiB"
    fi
fi

# shellcheck disable=SC1091
set +u
source build/envsetup.sh
lunch "custom_a12s-cp4a-${VARIANT}"
set -u

m pixelos
