#
# Copyright (C) 2021-2025 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from sm6150-common
$(call inherit-product, device/xiaomi/sm6150-common/sm6150.mk)

# API level, the device has been commercially launched on
PRODUCT_SHIPPING_API_LEVEL := 30

# ------------------------------------------------------------------
# Audio
# ------------------------------------------------------------------
PRODUCT_PACKAGES += \
    sku_sweet_audio_symlink

PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/audio/audio_platform_info_intcodec.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio_platform_info_intcodec.xml \
    $(LOCAL_PATH)/configs/audio/mixer_paths_idp.xml:$(TARGET_COPY_OUT_VENDOR)/etc/mixer_paths_idp.xml \
    $(LOCAL_PATH)/configs/audio/mixer_paths_overlay_dynamic.xml:$(TARGET_COPY_OUT_VENDOR)/etc/mixer_paths_overlay_dynamic.xml \
    $(LOCAL_PATH)/configs/audio/mixer_paths_overlay_static.xml:$(TARGET_COPY_OUT_VENDOR)/etc/mixer_paths_overlay_static.xml \
    $(LOCAL_PATH)/configs/audio/sound_trigger_mixer_paths.xml:$(TARGET_COPY_OUT_VENDOR)/etc/sound_trigger_mixer_paths.xml

# ------------------------------------------------------------------
# Display
# ------------------------------------------------------------------
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/display/qdcm_calib_data_xiaomi_k6_38_0c_0a_fhd_dsc_video_dsi_panel.xml:$(TARGET_COPY_OUT_VENDOR)/etc/qdcm_calib_data_xiaomi_k6_38_0c_0a_fhd_dsc_video_dsi_panel.xml \
    $(LOCAL_PATH)/configs/display/qdcm_calib_data_xiaomi_k6_38_0e_0b_fhd_dsc_video_dsi_panel.xml:$(TARGET_COPY_OUT_VENDOR)/etc/qdcm_calib_data_xiaomi_k6_38_0e_0b_fhd_dsc_video_dsi_panel.xml

PRODUCT_PACKAGES += \
    hwcomposer.sweet

# ------------------------------------------------------------------
# Init scripts
# ------------------------------------------------------------------
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/rootdir/etc/init.sweet.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/init.sweet.rc

# ------------------------------------------------------------------
# NFC
# ------------------------------------------------------------------





# ------------------------------------------------------------------
# IR
# ------------------------------------------------------------------
PRODUCT_PACKAGES += \
    android.hardware.ir-service.lineage

PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.consumerir.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.consumerir.xml

# ------------------------------------------------------------------
# Overlays
# ------------------------------------------------------------------
DEVICE_PACKAGE_OVERLAYS += \
    $(LOCAL_PATH)/overlay \
    $(LOCAL_PATH)/overlay-lineage

# Overlay RROs
PRODUCT_PACKAGES += \
    SweetinproSettingsProvider \
    SweetinproWifiOverlay \
    SweetWifiOverlay

# ------------------------------------------------------------------
# Power
# ------------------------------------------------------------------
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/power/powerhint.json:$(TARGET_COPY_OUT_VENDOR)/etc/powerhint.json

# ------------------------------------------------------------------
# Sensors
# ------------------------------------------------------------------
PRODUCT_PACKAGES += \
    android.hardware.sensors@1.0-impl \
    android.hardware.sensors@1.0-service

# ------------------------------------------------------------------
# Soong namespace
# ------------------------------------------------------------------
PRODUCT_SOONG_NAMESPACES += \
    $(LOCAL_PATH)

# ------------------------------------------------------------------
# System properties
# ------------------------------------------------------------------
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/properties/build_GLOBAL.prop:$(TARGET_COPY_OUT_ODM)/etc/build_GLOBAL.prop \
    $(LOCAL_PATH)/properties/build_INDIA-pro.prop:$(TARGET_COPY_OUT_ODM)/etc/build_INDIA-pro.prop \
    $(LOCAL_PATH)/properties/build_INDIA-std.prop:$(TARGET_COPY_OUT_ODM)/etc/build_INDIA-std.prop \
    $(LOCAL_PATH)/properties/build_JAPAN.prop:$(TARGET_COPY_OUT_ODM)/etc/build_JAPAN.prop

PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/properties/build_GLOBAL.prop:$(TARGET_COPY_OUT_RECOVERY)/root/build_GLOBAL.prop \
    $(LOCAL_PATH)/properties/build_INDIA-pro.prop:$(TARGET_COPY_OUT_RECOVERY)/root/build_INDIA-pro.prop \
    $(LOCAL_PATH)/properties/build_INDIA-std.prop:$(TARGET_COPY_OUT_RECOVERY)/root/build_INDIA-std.prop \
    $(LOCAL_PATH)/properties/build_JAPAN.prop:$(TARGET_COPY_OUT_RECOVERY)/root/build_JAPAN.prop

# ------------------------------------------------------------------
# Vendor service manager
# ------------------------------------------------------------------
PRODUCT_PACKAGES += \
    vndservicemanager

# ------------------------------------------------------------------
# Proprietary blobs
# ------------------------------------------------------------------
$(call inherit-product, vendor/xiaomi/sweet/sweet-vendor.mk)



# ------------------------------------------------------------------
# Android 16 cleanup – deprecated Lineage packages
# ------------------------------------------------------------------
PRODUCT_PACKAGES -= \
    LineageBlackTheme \
    apns-conf.xml \
    wpa_supplicant.conf


PRODUCT_PACKAGES_REMOVE += \
    GoogleCamera \
    GoogleCameraFishfood \
    com.google.android.apps.googlecamera \
    com.google.android.apps.googlecamera.fishfood \
    Snap



# Do not load WPA supplicant APEX namespaces
PRODUCT_SOONG_NAMESPACES := $(filter-out \
    external/wpa_supplicant_8/apex \
    device/google/cuttlefish/apex, \
    $(PRODUCT_SOONG_NAMESPACES))

PRODUCT_APEX_SYSTEM_SERVER_JARS += com.android.crashrecovery:service-crashrecovery

# Remove non-existent modules that are causing conflicts
PRODUCT_PACKAGES_REMOVE += \
    IPACM_cfg.xml \
    android.hardware.graphics.mapper@3.0-impl-qti-display \
    android.hardware.graphics.mapper@4.0-impl-qti-display \
    android.hardware.thermal-service.qti \
    gralloc.qcom \
    hwcomposer.qcom \
    ipacm \
    libqcompostprocbundle \
    libqcomvisualizer \
    libqcomvoiceprocessing \
    libvolumelistener \
    sound_trigger.primary.sm6150 \
    vendor.qti.hardware.display.allocator-service \
    android.hardware.nfc-service.nxp
