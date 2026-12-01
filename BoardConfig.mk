#
# Copyright (C) 2020-2026 The LineageOS Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
# http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

DEVICE_PATH := device/samsung/a12s

## Inherit from the common tree
include device/samsung/a12s-common/BoardConfigCommon.mk

## VINTF manifest (excludes TEE keymaster 4.0 HAL in favor of software KeyMint)
DEVICE_MANIFEST_FILE := $(DEVICE_PATH)/configs/vintf/manifest.xml

## Assert & Device Variant (A12s default; optional M12/M12s target via infinity_m12s)
ifeq ($(TARGET_PRODUCT),infinity_m12s)
TARGET_OTA_ASSERT_DEVICE := m12,m12s
TARGET_KERNEL_CONFIG := exynos850-m12nsxx_defconfig
BOARD_SUPER_PARTITION_SIZE := 6018826240
BOARD_SAMSUNG_DYNAMIC_PARTITIONS_SIZE := 6017777664
BOARD_BOOTIMAGE_PARTITION_SIZE := 55574528
BOARD_DTBO_CFG := $(DEVICE_PATH)/configs/kernel/m12s.cfg
TARGET_SYSTEM_PROP += $(DEVICE_PATH)/system_m12s.prop
TARGET_VENDOR_PROP += $(DEVICE_PATH)/vendor.prop $(DEVICE_PATH)/vendor_m12s.prop
else
TARGET_OTA_ASSERT_DEVICE := a12s
TARGET_KERNEL_CONFIG := exynos850-a12snsxx_defconfig
BOARD_SUPER_PARTITION_SIZE := 5679087616
BOARD_SAMSUNG_DYNAMIC_PARTITIONS_SIZE := 5679085568
BOARD_BOOTIMAGE_PARTITION_SIZE := 46137344
BOARD_DTBO_CFG := $(DEVICE_PATH)/configs/kernel/a12s.cfg
TARGET_SYSTEM_PROP += $(DEVICE_PATH)/system.prop
TARGET_VENDOR_PROP += $(DEVICE_PATH)/vendor.prop $(DEVICE_PATH)/vendor_a12s.prop
endif
TARGET_RELEASETOOLS_EXTENSIONS := $(DEVICE_PATH)/releasetools

## Device vendor sepolicy
BOARD_VENDOR_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/vendor

## Graphics (stock A12s uses SkiaGL and native gralloc4 handles)
TARGET_USES_VULKAN := false
BOARD_GRALLOC4_LEGACY_V3_HANDLE := false
$(call soong_config_set_bool,arm_gralloc,gralloc3_compat_handle,false)
