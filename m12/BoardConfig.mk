#
# Galaxy M12 (SM-M127F/G/N) board config.
# Combined into the a12s tree: shares device/samsung/a12s-common and the
# unified exynos850 kernel, but ships its own M12 DTBO (S-Boot selects the
# DTBO entry by hw_rev only, so A12s and M12 need separate DTBO images).
#

DEVICE_PATH := device/samsung/a12s/m12

# Inherit common exynos850 board config
include device/samsung/a12s-common/BoardConfigCommon.mk

## Assert (M12 family; f12 is the identical M12-derived board)
TARGET_OTA_ASSERT_DEVICE := m12 m12nsxx m12dd f12

## Display
TARGET_SCREEN_DENSITY := 300
TARGET_SCREEN_HEIGHT := 1600
TARGET_SCREEN_WIDTH := 720

## Kernel (same unified kernel as a12s; M12 support compiled in)
TARGET_KERNEL_CONFIG := exynos850-a12snsxx_defconfig muru_common.config muru_perf.config
TARGET_USES_VULKAN := false

## DTBO (M12-only entries, filenames produced by the kernel dts Makefile)
BOARD_DTBO_CFG := $(DEVICE_PATH)/configs/kernel/m12.cfg

## VINTF manifest (excludes TEE keymaster 4.0 HAL in favor of software KeyMint, matching a12s)
DEVICE_MANIFEST_FILE := device/samsung/a12s/configs/vintf/manifest.xml

## Properties (inherit shared a12s LMKD/system tuning + M12 overrides)
TARGET_VENDOR_PROP += \
    device/samsung/a12s/vendor.prop \
    $(DEVICE_PATH)/vendor.prop
