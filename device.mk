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

# Device-specific init scripts and powerhint (must precede a12s-common inherit
# so first PRODUCT_COPY_FILES entry wins for overridden destinations).
PRODUCT_COPY_FILES += \
    device/samsung/a12s/configs/init/cass.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/cass.rc \
    device/samsung/a12s/configs/init/init.a12s.keymaster.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/init.a12s.keymaster.rc \
    device/samsung/a12s/configs/init/teegris.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/teegris.rc \
    device/samsung/a12s/configs/init/teegris_v4.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/teegris_v4.rc \
    device/samsung/a12s/configs/init/vaultkeeper_common.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/vaultkeeper_common.rc

# KeyMint software service (hardware TEE keymaster 4.0 is disabled on a12s)
PRODUCT_PACKAGES += android.hardware.security.keymint-service

# Inherit from the common tree
$(call inherit-product, device/samsung/a12s-common/common.mk)

# Setup dalvik vm configs
$(call inherit-product, frameworks/native/build/phone-xhdpi-4096-dalvik-heap.mk)

# Device-specific init rc
PRODUCT_COPY_FILES += \
    device/samsung/a12s/configs/init/init.a12s.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/init.a12s.rc \
    device/samsung/a12s/configs/init/init.a12s.system.rc:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/init/init.a12s.system.rc

# Inherit NFC firmware blobs (S3NRN4V for M12 SKUs; inactive on A12s)
$(call inherit-product-if-exists, vendor/samsung/a12s/a12s-vendor.mk)

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += device/samsung/a12s

# Conditional Galaxy M12/F12 runtime overlays (active per ro.boot.product.vendor.sku)
PRODUCT_PACKAGES += \
    M12FrameworkOverlay \
    M12SettingsOverlay \
    M12SettingsProviderOverlay \
    F12FrameworkOverlay \
    F12SettingsOverlay \
    F12SettingsProviderOverlay

# Device overlays
DEVICE_PACKAGE_OVERLAYS += device/samsung/a12s/overlay

# Consistent release signing keys (stored under vendor/lineage-priv/keys)
ifneq ($(wildcard vendor/lineage-priv/keys/releasekey.x509.pem),)
PRODUCT_DEFAULT_DEV_CERTIFICATE := vendor/lineage-priv/keys/releasekey
PRODUCT_EXTRA_RECOVERY_KEYS := vendor/lineage-priv/keys/releasekey
PRODUCT_MAINLINE_SEPOLICY_DEV_CERTIFICATES := vendor/lineage-priv/keys
PRODUCT_MAINLINE_BLUETOOTH_SEPOLICY_DEV_CERTIFICATES := vendor/lineage-priv/keys
PRODUCT_OTACERT := vendor/lineage-priv/keys/releasekey.x509.pem
endif
