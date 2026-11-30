#
# Copyright (C) 2022 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit tecno T1101 device stuff
$(call inherit-product, device/tecno/T1101/T1101.mk)

# Inherit common recovery config. AERA manifest provides vendor/twrp/config/common.mk.
ifneq ($(wildcard vendor/twrp/config/common.mk),)
$(call inherit-product, vendor/twrp/config/common.mk)
endif

# Product Specifics
PRODUCT_NAME := twrp_T1101
PRODUCT_DEVICE := T1101
PRODUCT_BRAND := TECNO
PRODUCT_MODEL := Tecno MegaPad 11
PRODUCT_MANUFACTURER := TECNO

PRODUCT_GMS_CLIENTID_BASE := android-tecno
