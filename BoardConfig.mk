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

## Assert
TARGET_OTA_ASSERT_DEVICE := a12s,a12snsxx,a12sdd,m12,m12nsxx,m12dd,f12
TARGET_RELEASETOOLS_EXTENSIONS := $(DEVICE_PATH)/releasetools

## Kernel
TARGET_KERNEL_CONFIG := exynos850-a12snsxx_defconfig
ifneq ($(wildcard $(TARGET_KERNEL_SOURCE)/arch/arm64/configs/muru_common.config),)
TARGET_KERNEL_CONFIG += muru_common.config muru_perf.config
endif

## Partitions
BOARD_SUPER_PARTITION_SIZE := 5679087616
BOARD_SAMSUNG_DYNAMIC_PARTITIONS_SIZE := 5679085568
BOARD_BOOTIMAGE_PARTITION_SIZE := 46137344

## DTBO
BOARD_DTBO_CFG := $(DEVICE_PATH)/configs/kernel/a12s.cfg

## Properties
TARGET_VENDOR_PROP += $(DEVICE_PATH)/vendor.prop

## Device vendor sepolicy
BOARD_VENDOR_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/vendor

## Graphics
## - Keep pure gralloc4 handles (BOARD_USES_EXYNOS_GRALLOC_VERSION=4 from
##   BoardConfig850.mk): the stock A12s libGLES_mali.so requires this layout
##   for camera/HWC, so do NOT enable the v3-compat handle.
## - Keep TARGET_USES_VULKAN := false: the stock r38p1-01bet0 libGLES_mali.so
##   hangs boot under Vulkan RenderEngine/HWUI, so rendering stays on GLES.
TARGET_USES_VULKAN := false
BOARD_GRALLOC4_LEGACY_V3_HANDLE := false
$(call soong_config_set_bool,arm_gralloc,gralloc3_compat_handle,false)
