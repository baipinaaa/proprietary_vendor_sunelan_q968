# SPDX-FileCopyrightText: 2026 Sunelan Q968 LineageOS Contributors
# SPDX-License-Identifier: Apache-2.0

PRODUCT_SOONG_NAMESPACES += \
    vendor/sunelan/q968

PRODUCT_PACKAGES += \
    UnisocIms \
    ims_bridged \
    libAVRTTManager \
    libavatar_lite \
    libimsbrd \
    libmme_jrtc \
    libn3am_jni \
    libvideo_call_engine_jni

PRODUCT_COPY_FILES += \
    vendor/sunelan/q968/ims/etc/permissions/com.spreadtrum.ims.xml:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/permissions/com.spreadtrum.ims.xml
