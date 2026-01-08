#
# Copyright (C) 2021-2025 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# -------------------------------------------------
# Base AOSP product definitions (MOST specific first)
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
# IMPORTANT: this pulls in deprecated packages on A16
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
# Android 16 cleanup – MUST BE LAST
# -------------------------------------------------
PRODUCT_PACKAGES -= \
    LineageBlackTheme \
    apns-conf.xml \
    wpa_supplicant.conf

# Disable Lineage release config (device build)
PRODUCT_DISABLE_RELEASE_CONFIG := true
