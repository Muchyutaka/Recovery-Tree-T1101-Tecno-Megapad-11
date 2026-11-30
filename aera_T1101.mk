#
# AERA Recovery product for Tecno MegaPad 11 (T1101)
# Recovery is built into vendor_boot; do not flash boot/recovery partitions.
#

# Inherit device configuration
$(call inherit-product, device/tecno/T1101/T1101.mk)

# Inherit common recovery config provided by AERA/TWRP manifests.
ifneq ($(wildcard vendor/twrp/config/common.mk),)
$(call inherit-product, vendor/twrp/config/common.mk)
endif

# Device-specific AERA settings
$(call inherit-product, $(LOCAL_PATH)/device_aera.mk)

PRODUCT_NAME := aera_T1101
PRODUCT_DEVICE := T1101
PRODUCT_BRAND := TECNO
PRODUCT_MODEL := Tecno MegaPad 11
PRODUCT_MANUFACTURER := TECNO

PRODUCT_GMS_CLIENTID_BASE := android-tecno

# Fingerprint from stock reference
BUILD_FINGERPRINT := TECNO/TSSI/T1101:14/UP1A.231005.007/260410V1046:user/release-keys
PRODUCT_BUILD_PROP_OVERRIDES += \
    TARGET_DEVICE=T1101 \
    PRODUCT_NAME=T1101 \
    PRIVATE_BUILD_DESC="sys_tssi_64_armv82_tecno_dolby-user 14 UP1A.231005.007 987287 release-keys"
