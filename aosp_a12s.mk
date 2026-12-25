#
# Copyright (C) 2020-2026 The LineageOS Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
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

## Inherit from a12s device
$(call inherit-product, device/samsung/a12s/device.mk)

## Boot Animation
TARGET_SCREEN_HEIGHT := 1600
TARGET_SCREEN_WIDTH := 720

## A12s has no gyroscope for Quick Tap
TARGET_SUPPORTS_QUICK_TAP := false

## Disable SurfaceFlinger/window blur (Mali-G52 MP1)
TARGET_ENABLE_BLUR := false

# bring-up diagnostics: insecure adb at boot for live logcat
PRODUCT_SYSTEM_DEFAULT_PROPERTIES += \
    persist.sys.usb.config=adb

## Inherit PixelOS common product config
$(call inherit-product, vendor/aosp/config/common_full_phone.mk)

# bring-up diagnostics: override the userdebug default without duplicate props
PRODUCT_SYSTEM_DEFAULT_PROPERTIES := \
    $(filter-out ro.adb.secure=1,$(PRODUCT_SYSTEM_DEFAULT_PROPERTIES)) \
    ro.adb.secure=0

## Device identifier, this must come after all inclusions
PRODUCT_DEVICE := a12s

## Enforce 4GB RAM Dalvik heap and blur-off tuning after ROM defaults
PRODUCT_SYSTEM_PROPERTIES += \
    dalvik.vm.heapstartsize=8m \
    dalvik.vm.heapgrowthlimit=192m \
    dalvik.vm.heapsize=512m \
    dalvik.vm.heaptargetutilization=0.75 \
    dalvik.vm.heapminfree=512k \
    dalvik.vm.heapmaxfree=8m \
    ro.surface_flinger.supports_background_blur=0 \
    ro.sf.blurs_are_expensive=1 \
    persist.sys.sf.disable_blurs=1 \
    ro.launcher.blur.appLaunch=0 \
    ro.launcher.depth.widget=false

PRODUCT_NAME := aosp_a12s
PRODUCT_BRAND := samsung
PRODUCT_MODEL := SM-A127F
PRODUCT_MANUFACTURER := samsung
PRODUCT_SHIPPING_API_LEVEL := 30
WITH_GMS := true

PRODUCT_GMS_CLIENTID_BASE := android-samsung
