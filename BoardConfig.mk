# SecondOS for the Montblanc Summit 3 (bluefish).
#
# Only system, system_ext and product are built. Kernel, boot, recovery, vendor,
# dtbo and firmware stay stock.

# Architecture: 32-bit userspace (as stock), 64-bit binder (as the stock vendor).
TARGET_ARCH := arm
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_ABI := armeabi-v7a
TARGET_CPU_ABI2 := armeabi
TARGET_CPU_VARIANT := cortex-a53
TARGET_USES_64_BIT_BINDER := true

TARGET_BOARD_PLATFORM := msm8937
TARGET_NO_BOOTLOADER := true
TARGET_NO_KERNEL := true
TARGET_NO_RECOVERY := true

BOARD_VNDK_VERSION := current

# Partitions. Dynamic partitions in "super" as on the stock watch (non-A/B):
# super 3460300800 bytes, group qti_dynamic_partitions with a 3296 MiB limit.
BOARD_USES_METADATA_PARTITION := true
TARGET_COPY_OUT_VENDOR := vendor
TARGET_COPY_OUT_SYSTEM_EXT := system_ext
TARGET_COPY_OUT_PRODUCT := product
TARGET_USERIMAGES_USE_EXT4 := true
BOARD_SYSTEMIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_SYSTEM_EXTIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_PRODUCTIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_SUPER_PARTITION_SIZE := 3460300800
BOARD_SUPER_PARTITION_GROUPS := qti_dynamic_partitions
BOARD_QTI_DYNAMIC_PARTITIONS_SIZE := 3456106496
BOARD_QTI_DYNAMIC_PARTITIONS_PARTITION_LIST := system system_ext product

# Root directories the stock vendor fstab and init scripts expect.
BOARD_ROOT_EXTRA_SYMLINKS := /mnt/vendor/persist:/persist
BOARD_CACHEIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_CACHEIMAGE_PARTITION_SIZE := 67108864

# Verified boot is disabled in vbmeta on this watch for now (flags 3); images are
# not signed for AVB yet.
BOARD_AVB_ENABLE := false

# SELinux: public system_ext types the stock vendor policy refers to (versioned
# as *_30_0), and the HIDL service names of the Wear OS HALs in the vendor.
# Android 11 names (SYSTEM_EXT_*_SEPOLICY_DIRS only exist from Android 12).
BOARD_PLAT_PUBLIC_SEPOLICY_DIR += device/montblanc/bluefish/sepolicy/system_ext/public
BOARD_PLAT_PRIVATE_SEPOLICY_DIR += device/montblanc/bluefish/sepolicy/system_ext/private
