#
# Copyright (C) 2025 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# PEARL ships its own media_profiles_V1_0.xml (cameraId 7 4K/highspeed);
# tell mt6895-common to skip copying its shared copy.
PEARL_MEDIA_PROFILES_OVERRIDE := true

# Inherit from mt6895-common
$(call inherit-product, device/xiaomi/mt6895-common/mt6895.mk)

# Display
$(call soong_config_set_bool,surfaceflinger,register_displayservice,true)

PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/displayconfig/display_id_4627039422300187648.xml:$(TARGET_COPY_OUT_VENDOR)/etc/displayconfig/display_id_4627039422300187648.xml

# MIUI Camera (PEARL OS4 6.6)
$(call inherit-product, vendor/xiaomi/miuicamera-pearl/device.mk)

# Audio (device-specific effect config)
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/audio/audio_effects.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio_effects.xml

# Dolby (DAP engine). Effect libs come from the proprietary blob list,
# registered in audio_effects.xml.
# TODO: XiaomiDolby is not available from any repository yet; restore this
# package once the controller app integration is complete.
# PRODUCT_PACKAGES += \
#     XiaomiDolby

# libdlbdsservice.so (in the dms daemon) pulls in libsqlite -> libandroidicu ->
# libicuuc/libicui18n. libsqlite is built from source (external/sqlite) and
# installed to /vendor automatically (it is a shared_libs dep of libdlbdsservice).
# The ICU libraries ship only in the com.android.i18n APEX, which the vendor
# linker namespace cannot see. Vendor these three prebuilt shared libraries
# (prebuilts/dolby_icu/Android.bp), reusing the external/icu module names via
# stem. ICU data (icudt76l.dat) is still read from the APEX at runtime.
PRODUCT_PACKAGES += \
    libandroidicu-dolby-vendor \
    libicuuc-dolby-vendor \
    libicui18n-dolby-vendor

# ConsumerIR
PRODUCT_PACKAGES += \
    android.hardware.ir-service.example

# Dynamic Partitions (device fastboot package)
PRODUCT_FASTBOOT_TEMPLATE_ZIP := $(LOCAL_PATH)/prebuilts/fastboot.zip

# FM Radio
PRODUCT_PACKAGES += \
    FMRadio \
    FmRecordingsProvider

# Media (device-specific codec config)
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/media/media_codecs_dolby_audio.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_dolby_audio.xml

# Use the PEARL-specific media profiles (cameraId 7 4K/highspeed entries) instead of
# the shared mt6895-common copy; yuechu keeps using the common file.
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/media/media_profiles_V1_0.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_profiles_V1_0.xml

# NFC
PRODUCT_PACKAGES += \
    android.hardware.nfc-service.nxp \
    com.android.nfc_extras \
    Tag

PRODUCT_COPY_FILES += \
        frameworks/native/data/etc/android.hardware.nfc.ese.xml:$(TARGET_COPY_OUT_ODM)/etc/permissions/android.hardware.nfc.ese.xml \
        frameworks/native/data/etc/android.hardware.nfc.hce.xml:$(TARGET_COPY_OUT_ODM)/etc/permissions/android.hardware.nfc.hce.xml \
        frameworks/native/data/etc/android.hardware.nfc.hcef.xml:$(TARGET_COPY_OUT_ODM)/etc/permissions/android.hardware.nfc.hcef.xml \
        frameworks/native/data/etc/android.hardware.nfc.uicc.xml:$(TARGET_COPY_OUT_ODM)/etc/permissions/android.hardware.nfc.uicc.xml \
        frameworks/native/data/etc/android.hardware.nfc.xml:$(TARGET_COPY_OUT_ODM)/etc/permissions/android.hardware.nfc.xml \
        frameworks/native/data/etc/android.hardware.se.omapi.ese.xml:$(TARGET_COPY_OUT_ODM)/etc/permissions/android.hardware.se.omapi.ese.xml \
        frameworks/native/data/etc/android.hardware.se.omapi.uicc.xml:$(TARGET_COPY_OUT_ODM)/etc/permissions/android.hardware.se.omapi.uicc.xml \
        frameworks/native/data/etc/com.android.nfc_extras.xml:$(TARGET_COPY_OUT_ODM)/etc/permissions/com.android.nfc_extras.xml \
        frameworks/native/data/etc/com.nxp.mifare.xml:$(TARGET_COPY_OUT_ODM)/etc/permissions/com.nxp.mifare.xml

# Overlays
PRODUCT_PACKAGES += \
    FrameworksResOverlayPearl \
    NfcOverlayPearl \
    SettingsProviderOverlayPearl \
    SystemUIResOverlayPearl \
    WifiResOverlayPearl

# Parts
PRODUCT_PACKAGES += \
    XiaomiParts

# Remove unwanted packages
PRODUCT_PACKAGES += \
    RemovePkgs

# Radio
PRODUCT_COPY_FILES += \
    $(call find-copy-subdir-files,*,$(LOCAL_PATH)/configs/rsc,$(TARGET_COPY_OUT_VENDOR)/etc/rsc)

# Rootdir
PRODUCT_PACKAGES += \
    init.project.rc \
    init.pearl.rc

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(LOCAL_PATH)

# Touchscreen firmware, also needed in recovery where /vendor is not mounted
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/../../../vendor/xiaomi/pearl/proprietary/vendor/firmware/novatek_nt36672e_l16s_fw01.bin:$(TARGET_COPY_OUT_VENDOR_RAMDISK)/vendor/firmware/novatek_nt36672e_l16s_fw01.bin \
    $(LOCAL_PATH)/../../../vendor/xiaomi/pearl/proprietary/vendor/firmware/novatek_nt36672e_l16s_fw02.bin:$(TARGET_COPY_OUT_VENDOR_RAMDISK)/vendor/firmware/novatek_nt36672e_l16s_fw02.bin \
    $(LOCAL_PATH)/../../../vendor/xiaomi/pearl/proprietary/vendor/firmware/novatek_nt36672e_l16s_mp01.bin:$(TARGET_COPY_OUT_VENDOR_RAMDISK)/vendor/firmware/novatek_nt36672e_l16s_mp01.bin \
    $(LOCAL_PATH)/../../../vendor/xiaomi/pearl/proprietary/vendor/firmware/novatek_nt36672e_l16s_mp02.bin:$(TARGET_COPY_OUT_VENDOR_RAMDISK)/vendor/firmware/novatek_nt36672e_l16s_mp02.bin \
    $(LOCAL_PATH)/../../../vendor/xiaomi/pearl/proprietary/vendor/firmware/novatek_ts_fw01.bin:$(TARGET_COPY_OUT_VENDOR_RAMDISK)/vendor/firmware/novatek_ts_fw01.bin \
    $(LOCAL_PATH)/../../../vendor/xiaomi/pearl/proprietary/vendor/firmware/novatek_ts_fw02.bin:$(TARGET_COPY_OUT_VENDOR_RAMDISK)/vendor/firmware/novatek_ts_fw02.bin \
    $(LOCAL_PATH)/../../../vendor/xiaomi/pearl/proprietary/vendor/firmware/novatek_ts_mp01.bin:$(TARGET_COPY_OUT_VENDOR_RAMDISK)/vendor/firmware/novatek_ts_mp01.bin \
    $(LOCAL_PATH)/../../../vendor/xiaomi/pearl/proprietary/vendor/firmware/novatek_ts_mp02.bin:$(TARGET_COPY_OUT_VENDOR_RAMDISK)/vendor/firmware/novatek_ts_mp02.bin

# Inherit the proprietary files
$(call inherit-product, vendor/xiaomi/pearl/pearl-vendor.mk)
PRODUCT_DEFAULT_DEV_CERTIFICATE := .android-certs/releasekey

# PEARL-specific c2store (provided by vendor/xiaomi/pearl).
PRODUCT_PACKAGES += \
    libcodec2_mtk_c2store

# Use the device keys for the Bluetooth sepolicy context so the Bluetooth
# certificate in mac_permissions.xml matches the one used to sign the
# Bluetooth APK. Otherwise com.android.bluetooth gets the default seinfo
# and zygote fails to set its SELinux context, breaking Bluetooth.
PRODUCT_MAINLINE_BLUETOOTH_SEPOLICY_DEV_CERTIFICATES := .android-certs/


# Mali r54p1 GPU userspace from the Xiaomi 13T (replaces the r32p1 stack)
$(call inherit-product, device/xiaomi/pearl/libmali-r54/libmali-r54.mk)
$(call inherit-product, vendor/xiaomi/pearl/libmali-r54/libmali-r54-vendor.mk)

# Audio speech-enhancement compatibility shim for Aristotle's split
# libmtkspparser/libMtkSpeechEnh libraries.
PRODUCT_PACKAGES += \
    lib_speech_enh

# Camera metadata inject: publish the vendor Y16 depth format in the
# standard scaler keys so cameraserver accepts the portrait stream.
PRODUCT_PACKAGES += \
    libcammeta_inject

# com.miui.gallery stub: MIUI Camera review intents land here. The stub shows
# the photo/video and hands editing over to Gallery2's exported
# FilterShowActivity; Gallery2's launchers remain excluded by its own manifest.
PRODUCT_PACKAGES += \
    MiuiGalleryStub \
    Gallery2
