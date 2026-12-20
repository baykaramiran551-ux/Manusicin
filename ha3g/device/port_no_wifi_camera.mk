# ha3g LineageOS 24 port policy
#
# n1awifi is used only as an Android 17 / Exynos 5420 donor. The tablet's
# camera and Wi-Fi stack is deliberately not shipped in this ha3g build.
# Cellular telephony, RIL, Bluetooth, GPS and NFC remain ha3g-specific.

# Remove common-tree camera modules.
PRODUCT_PACKAGES -= \
    android.hardware.camera.provider@2.4-impl.exynos5420 \
    android.hardware.camera.provider@2.4-service \
    camera.device@1.0-impl.exynos5420 \
    camera.universal5420 \
    libexynoscamera \
    libshim_camera

# Remove common-tree Wi-Fi modules and init services.
PRODUCT_PACKAGES -= \
    wifiloader \
    wpa_supplicant \
    wificond \
    wifilogd \
    android.hardware.wifi@1.0-service.legacy \
    init.universal5420.wifi.rc

# Remove hardware permission XMLs so framework does not advertise these
# capabilities. PRODUCT_COPY_FILES entries use source:destination syntax.
PRODUCT_COPY_FILES := $(foreach f,$(PRODUCT_COPY_FILES),$(if $(findstring android.hardware.camera,$(f)),,$(if $(findstring android.hardware.wifi,$(f)),,$(f))))

# Do not expose Wi-Fi through legacy system properties.
PRODUCT_PROPERTY_OVERRIDES += \
    wifi.interface= \
    wifi.direct.interface=

# Explicit product markers used by the port validation script.
PRODUCT_PRODUCT_PROPERTIES += \
    ro.port.no_wifi=true \
    ro.port.no_camera=true
