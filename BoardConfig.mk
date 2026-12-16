#
# Copyright (C) 2025 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/xiaomi/yuechu

# Inherit from mt6895-common
include device/xiaomi/mt6895-common/BoardConfigCommon.mk

# Use yuechu's USB gadget configuration instead of the generic MediaTek rc.
SOONG_CONFIG_NAMESPACES += mediatek_gadget
SOONG_CONFIG_mediatek_gadget += use_custom_usb_gadget_rc
SOONG_CONFIG_mediatek_gadget_use_custom_usb_gadget_rc := true

# Bootloader
TARGET_BOOTLOADER_BOARD_NAME := yuechu

# UDFPS
TARGET_HAS_UDFPS := true

# Display
TARGET_SCREEN_DENSITY := 440

# Kernel
TARGET_KERNEL_CONFIG := \
	gki_defconfig \
	vendor/xiaomi_mt6895.config \
	vendor/yuechu.config \
	vendor/yuechu-7.3.config

# Kernel modules
BOARD_VENDOR_KERNEL_MODULES_LOAD := $(strip $(shell cat $(DEVICE_PATH)/modules/modules.load))
BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD := $(strip $(shell cat $(DEVICE_PATH)/modules/modules.load.recovery))
BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD := $(strip $(shell cat $(DEVICE_PATH)/modules/modules.load.vendor_boot))
BOOT_KERNEL_MODULES := $(BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD) $(BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD)

# Properties
TARGET_SYSTEM_PROP += $(DEVICE_PATH)/system.prop
TARGET_VENDOR_PROP += $(DEVICE_PATH)/vendor.prop
TARGET_PRODUCT_PROP += $(DEVICE_PATH)/product.prop

# Sepolicy
BOARD_VENDOR_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/vendor
SYSTEM_EXT_PRIVATE_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/private

# VINTF
DEVICE_FRAMEWORK_COMPATIBILITY_MATRIX_FILE += \
    $(DEVICE_PATH)/vintf/dolby_framework_matrix.xml

# Inherit the proprietary files
include vendor/xiaomi/yuechu/BoardConfigVendor.mk
include vendor/xiaomi/miuicamera-yuechu/BoardConfig.mk

# MindTheGapps is baked into the product images (gapps.mk) regardless of
# WITH_GMS, so use the reduced reserved sizes from the GApps layout. The
# pre-GApps 1.2 GB reservations no longer fit in the fixed 9.1 GB super
# partition together with the bundled GApps payload.
BOARD_PRODUCTIMAGE_PARTITION_RESERVED_SIZE := 104857600
BOARD_SYSTEMIMAGE_PARTITION_RESERVED_SIZE := 104857600
BOARD_SYSTEM_EXTIMAGE_PARTITION_RESERVED_SIZE := 31457280

# MindTheGapps ships prebuilt .so files that are copied as plain product files
# (see gapps.mk); allow ELF prebuilts in PRODUCT_COPY_FILES for that payload.
BUILD_BROKEN_ELF_PREBUILT_PRODUCT_COPY_FILES := true
