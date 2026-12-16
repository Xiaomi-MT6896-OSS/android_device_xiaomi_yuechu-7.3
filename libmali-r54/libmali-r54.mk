#
# Mali r54p1 userspace configuration
#

# The r54 driver reads its platform constants from this file; the vendor
# sepolicy already has a label for it (same_process_hal_file).
PRODUCT_COPY_FILES += \
    device/xiaomi/yuechu/libmali-r54/configs/mali_platform.config:$(TARGET_COPY_OUT_VENDOR)/etc/mali_platform.config
