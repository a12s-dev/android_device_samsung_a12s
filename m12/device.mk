#
# Galaxy M12 device makefile. Reuses the a12s board init scripts and the
# shared a12s-common HAL/vendor tree; only the M12 identity/overlays differ.
#

DEVICE_PATH := device/samsung/a12s/m12

# Device-specific init scripts and powerhint (reuse a12s board files; must
# precede the a12s-common inherit so these override common copies).
PRODUCT_COPY_FILES += \
    device/samsung/a12s/configs/init/cass.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/cass.rc \
    device/samsung/a12s/configs/init/init.a12s.keymaster.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/init.a12s.keymaster.rc \
    device/samsung/a12s/configs/init/teegris.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/teegris.rc \
    device/samsung/a12s/configs/init/teegris_v4.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/teegris_v4.rc \
    device/samsung/a12s/configs/init/vaultkeeper_common.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/vaultkeeper_common.rc \
    device/samsung/a12s/configs/power/powerhint.json:$(TARGET_COPY_OUT_VENDOR)/etc/powerhint.json \
    $(DEVICE_PATH)/configs/audio/mixer_paths.xml:$(TARGET_COPY_OUT_VENDOR)/etc/mixer_paths.xml

# KeyMint software service (hardware TEE keymaster 4.0 is disabled, same as a12s)
PRODUCT_PACKAGES += android.hardware.security.keymint-service

# Inherit from the shared exynos850 tree
$(call inherit-product, device/samsung/a12s-common/common.mk)

# Inherit NFC firmware blobs (S3NRN4V is shared between A12s and M12)
$(call inherit-product-if-exists, vendor/samsung/a12s/a12s-vendor.mk)

# Setup dalvik vm configs
$(call inherit-product, frameworks/native/build/phone-xhdpi-4096-dalvik-heap.mk)

# Device-specific init rc (same TEE/keymaster configuration as a12s)
PRODUCT_COPY_FILES += \
    device/samsung/a12s/configs/init/init.a12s.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/init.a12s.rc \
    device/samsung/a12s/configs/init/init.a12s.system.rc:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/init/init.a12s.system.rc

# M12 device overlays (model name, 90Hz, notch)
DEVICE_PACKAGE_OVERLAYS += $(DEVICE_PATH)/overlay

# Consistent release signing keys (stored under vendor/lineage-priv/keys)
ifneq ($(wildcard vendor/lineage-priv/keys/releasekey.x509.pem),)
PRODUCT_DEFAULT_DEV_CERTIFICATE := vendor/lineage-priv/keys/releasekey
PRODUCT_EXTRA_RECOVERY_KEYS := vendor/lineage-priv/keys/releasekey
PRODUCT_MAINLINE_SEPOLICY_DEV_CERTIFICATES := vendor/lineage-priv/keys
PRODUCT_MAINLINE_BLUETOOTH_SEPOLICY_DEV_CERTIFICATES := vendor/lineage-priv/keys
PRODUCT_OTACERT := vendor/lineage-priv/keys/releasekey.x509.pem
endif
