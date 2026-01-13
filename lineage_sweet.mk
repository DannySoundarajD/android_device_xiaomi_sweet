#
# Copyright (C) 2021-2025 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# -------------------------------------------------
# Base AOSP product definitions
# -------------------------------------------------
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)

TARGET_SUPPORTS_OMX_SERVICE := false

$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# -------------------------------------------------
# Device
# -------------------------------------------------
$(call inherit-product, device/xiaomi/sweet/device.mk)

# -------------------------------------------------
# Lineage common config
# (pulls legacy camera apps on A16)
# DO NOT TOUCH (Fix 2)
# -------------------------------------------------
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

# -------------------------------------------------
# Product identity
# -------------------------------------------------
PRODUCT_NAME := lineage_sweet
PRODUCT_DEVICE := sweet
PRODUCT_BRAND := Xiaomi
PRODUCT_MODEL := Redmi Note 10 Pro
PRODUCT_MANUFACTURER := Xiaomi

PRODUCT_GMS_CLIENTID_BASE := android-xiaomi

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="sweet_global-user 13 TKQ1.221013.002 V14.0.9.0.TKFMIXM release-keys" \
    BuildFingerprint=Redmi/sweet_global/sweet:13/TKQ1.221013.002/V14.0.9.0.TKFMIXM:user/release-keys

# -------------------------------------------------
# Android 16 device-level toggles
# -------------------------------------------------
PRODUCT_DISABLE_RELEASE_CONFIG := true
PRODUCT_DISABLE_FUZZERS := true

# -------------------------------------------------
# Android 16 – FINAL HARD PURGE of deprecated cameras
# MUST BE LAST
# -------------------------------------------------
PRODUCT_PACKAGES := $(filter-out \
    Snap \
    ,$(PRODUCT_PACKAGES))

