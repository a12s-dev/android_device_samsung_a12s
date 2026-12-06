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

ifeq (aospa_a12s,$(TARGET_PRODUCT))

## Inherit from generic products, most specific first
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/aosp_base_telephony.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/languages_full.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/non_ab_device.mk)

## Inherit from a12s device
$(call inherit-product, device/samsung/a12s/device.mk)

## Screen dimensions
TARGET_SCREEN_HEIGHT := 1600
TARGET_SCREEN_WIDTH := 720
TARGET_BOOT_ANIMATION_RES := 720

## Project-PenguinOS (Android 17.0) flags
TARGET_SUPPORTS_QUICK_TAP := false
TARGET_FACE_UNLOCK_SUPPORTED := true

## Inherit AOSPA / Project-PenguinOS target product (bundles vendor/gms unless TARGET_DISABLES_GMS=true)
TARGET_BOARD_PLATFORM := exynos3830
PRODUCT_SOONG_NAMESPACES += device/samsung/a12s
PRODUCT_SOURCE_ROOT_DIRS += -vendor/qcom/opensource/dataservices -vendor/qcom/opensource/libvmmem -vendor/qcom/opensource/power -vendor/qcom/opensource/thermal-engine -vendor/qcom/opensource/usb -vendor/qcom/opensource/vibrator -vendor/qcom/opensource/healthd-ext -vendor/qcom/opensource/thermal-hal -vendor/qcom/opensource/data-ipa-cfg-mgr -vendor/qcom/opensource/data-ipa-cfg-mgr-legacy -vendor/qcom/common

$(call inherit-product, vendor/aospa/target/product/aospa-target.mk)

## AOT speed-compile core interactive apps
PRODUCT_DEXPREOPT_SPEED_APPS += \
    Aperture \
    Dialer \
    Launcher3QuickStep \
    messaging

## Enforce 4GB RAM Dalvik heap and 8x Cortex-A55 dex2oat tuning on product partition
PRODUCT_PRODUCT_PROPERTIES += \
    dalvik.vm.heapstartsize=8m \
    dalvik.vm.heapgrowthlimit=192m \
    dalvik.vm.heapsize=512m \
    dalvik.vm.heaptargetutilization=0.75 \
    dalvik.vm.heapminfree=512k \
    dalvik.vm.heapmaxfree=8m \
    dalvik.vm.boot-dex2oat-threads=8 \
    dalvik.vm.dex2oat-threads=6 \
    dalvik.vm.image-dex2oat-threads=6 \
    dalvik.vm.background-dex2oat-threads=4 \
    dalvik.vm.background-dex2oat-cpu-set=0,1,2,3

## Device identifier, this must come after all inclusions
PRODUCT_DEVICE := a12s
PRODUCT_NAME := aospa_a12s
PRODUCT_BRAND := samsung
PRODUCT_MODEL := SM-A127F
PRODUCT_MANUFACTURER := samsung
PRODUCT_SHIPPING_API_LEVEL := 30

PRODUCT_GMS_CLIENTID_BASE := android-samsung

endif
