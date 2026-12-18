# SecondOS for the Montblanc Summit 3 (bluefish): Snapdragon Wear 4100+ (SDA429W),
# Wear OS 3.2 / Android 11 vendor, 32-bit userspace, 64-bit binder.

$(call inherit-product, vendor/secondos/config/secondos.mk)

# SecondOS boot animation, made for this round 416 x 416 px screen
$(call inherit-product, vendor/secondos/bootanimation/bootanimation.mk)

PRODUCT_NAME := secondos_bluefish
PRODUCT_DEVICE := bluefish
PRODUCT_MANUFACTURER := Montblanc
PRODUCT_MODEL := Summit 3

# The stock vendor partition shipped with Android 11.
PRODUCT_SHIPPING_API_LEVEL := 30
PRODUCT_USE_DYNAMIC_PARTITIONS := true

# Input: the crown (rotary encoder on the BG co-processor), the touchscreen and the top button's wake flag.
# The stock vendor partition carries the key layouts of the buttons; these files
# lived in the stock system partition.
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/input/bg-spi.idc:$(TARGET_COPY_OUT_SYSTEM)/usr/idc/bg-spi.idc \
    $(LOCAL_PATH)/input/raydium_ts.idc:$(TARGET_COPY_OUT_SYSTEM)/usr/idc/raydium_ts.idc \
    $(LOCAL_PATH)/input/raydium_ts.kl:$(TARGET_COPY_OUT_SYSTEM)/usr/keylayout/raydium_ts.kl \
    $(LOCAL_PATH)/input/gpio-keys.idc:$(TARGET_COPY_OUT_SYSTEM)/usr/idc/gpio-keys.idc \
    $(LOCAL_PATH)/input/secondos-gpio-keys.kl:$(TARGET_COPY_OUT_SYSTEM)/usr/keylayout/secondos-gpio-keys.kl

# Hardware features the stock vendor partition leaves to the system partition
# (without android.hardware.bluetooth, system_server does not start Bluetooth).
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/permissions/bluefish-hardware.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/bluefish-hardware.xml

# The round screen, for the framework (overlay/): Configuration.isScreenRound.
PRODUCT_PACKAGE_OVERLAYS += $(LOCAL_PATH)/overlay

# Stock values (Wear OS 074): 416x416 round panel at 320 dpi.
PRODUCT_PROPERTY_OVERRIDES += \
    ro.sf.lcd_density=320

# SELinux for system_ext. In Android 11 these modules are pulled in only by
# selinux_policy_nonsystem (base_vendor.mk), which a system-only build does not
# include; without them the policy from sepolicy/system_ext never reaches the image.
PRODUCT_PACKAGES += \
    system_ext_sepolicy.cil \
    system_ext_mapping_file \
    system_ext_sepolicy_and_mapping.sha256 \
    system_ext_file_contexts \
    system_ext_hwservice_contexts \
    system_ext_property_contexts \
    system_ext_seapp_contexts \
    system_ext_service_contexts \
    system_ext_mac_permissions.xml
