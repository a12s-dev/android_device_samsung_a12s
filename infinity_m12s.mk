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

## Inherit from generic products, most specific first
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/languages_full.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/non_ab_device.mk)

## Inherit from a12s/m12s shared device configuration
$(call inherit-product, device/samsung/a12s/device.mk)

## Screen dimensions
TARGET_SCREEN_HEIGHT := 1600
TARGET_SCREEN_WIDTH := 720

## Project Infinity X flags (GApps always included)
INFINITY_MAINTAINER := varifocal
WITH_GAPPS := true
PERF_ANIM_OVERRIDE := true
SYSTEM_OPTIMIZE_JAVA := true
SYSTEMUI_OPTIMIZE_JAVA := true
TARGET_HAS_UDFPS := false
TARGET_SUPPORTS_QUICK_TAP := false
TARGET_FACE_UNLOCK_SUPPORTED := true

## Inherit common Project Infinity X stuff
$(call inherit-product, vendor/infinity/config/common_full_phone.mk)

## AOT speed-compile core interactive apps (alongside Infinity X's SystemUI/Settings/GameSpace)
PRODUCT_DEXPREOPT_SPEED_APPS += \
    Aperture \
    Contacts \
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
PRODUCT_NAME := infinity_m12s
PRODUCT_BRAND := samsung
PRODUCT_MODEL := SM-M127F
PRODUCT_MANUFACTURER := samsung
PRODUCT_SHIPPING_API_LEVEL := 30

PRODUCT_GMS_CLIENTID_BASE := android-samsung
