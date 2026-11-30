#
# Copyright (C) 2022 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

PRODUCT_MAKEFILES := \
    $(LOCAL_DIR)/twrp_T1101.mk \
    $(LOCAL_DIR)/fox_T1101.mk \
    $(LOCAL_DIR)/aera_T1101.mk

COMMON_LUNCH_CHOICES := \
    twrp_T1101-eng \
    twrp_T1101-userdebug \
    fox_T1101-eng \
    aera_T1101-eng \
    aera_T1101-userdebug
