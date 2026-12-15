#
# Copyright (C) 2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

LOCAL_PATH := $(call my-dir)

ifeq ($(TARGET_DEVICE),a12s)

# Pack Galaxy M12/F12 DTBOs (built by BOARD_PREBUILT_DTBOIMAGE into DTBO_OBJ)
# into dtbo_m12.img and include it in target_files RADIO/ so the single
# unified OTA zip flashes the right DTBO for A12s vs M12/F12 at install time.
M12_DTBO_IMAGE := $(PRODUCT_OUT)/dtbo_m12.img
M12_DTBO_CFG := $(LOCAL_PATH)/m12/configs/kernel/m12.cfg
M12_DTBO_DIR := $(TARGET_OUT_INTERMEDIATES)/DTBO_OBJ/arch/arm64/boot/dts/samsung/m12
M12_DTBO_FALLBACK_DIR := $(TARGET_OUT_INTERMEDIATES)/KERNEL_OBJ/arch/arm64/boot/dts/samsung/m12

$(M12_DTBO_IMAGE): $(BOARD_PREBUILT_DTBOIMAGE) $(M12_DTBO_CFG)
	@echo "Building unified M12 DTBO image: $@"
	$(hide) MKDTIMG_BIN="$(MKDTBOIMG)"; \
	if [ -z "$$MKDTIMG_BIN" ]; then MKDTIMG_BIN="$(HOST_OUT_EXECUTABLES)/mkdtimg"; fi; \
	DTBO_SRC="$(M12_DTBO_DIR)"; \
	if [ ! -d "$$DTBO_SRC" ]; then DTBO_SRC="$(M12_DTBO_FALLBACK_DIR)"; fi; \
	"$$MKDTIMG_BIN" cfg_create "$@" "$(M12_DTBO_CFG)" -d "$$DTBO_SRC"

INSTALLED_RADIOIMAGE_TARGET += $(M12_DTBO_IMAGE)

endif
