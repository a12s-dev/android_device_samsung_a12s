#
# Copyright (C) 2020-2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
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

## PixelOS flags
TARGET_SUPPORTS_QUICK_TAP := false
TARGET_FACE_UNLOCK_SUPPORTED := true
TARGET_CALL_RECORDING_SUPPORTED := true

## Disable SurfaceFlinger/window blur (Mali-G52 MP1)
TARGET_ENABLE_BLUR := false

## Inherit common PixelOS config
$(call inherit-product, vendor/custom/config/common_full_phone.mk)

## Enforce 4GB RAM Dalvik heap and disable QPR2 recents/window blur after ROM defaults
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

## Android 17 QPR2 (26Q3+) NetBpfLoad requires kernel >= 5.15.136
PRODUCT_PRODUCT_PROPERTIES += \
    ro.bpf.kver_override=5.15.148

## Device identifier, this must come after all inclusions
PRODUCT_DEVICE := a12s
PRODUCT_NAME := custom_a12s
PRODUCT_BRAND := samsung
PRODUCT_MODEL := SM-A127F
PRODUCT_MANUFACTURER := samsung
PRODUCT_SHIPPING_API_LEVEL := 30

PRODUCT_GMS_CLIENTID_BASE := android-samsung
