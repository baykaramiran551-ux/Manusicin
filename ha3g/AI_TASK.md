# GitHub AI handoff: complete ha3g LineageOS 24 port

## Goal

Complete a bootable, testable LineageOS 24 (`lineage-24.0`, Android 17) port for Samsung Galaxy Note 3 Exynos SM-N900/N9000Q (`ha3g`). Do not claim success until a reproducible build produces a flashable ZIP and a matching boot/recovery image.

## Existing branch contents

This branch already contains:

- `ha3g/device/`: ha3g device tree based on the public LycorisOSS LineageOS 18.1 tree, retargeted toward `universal5420-common`.
- `ha3g/lineage-24.0-ha3g-zImage`: kernel built from the LineageOS 24 Exynos 5420 kernel tree.
- `ha3g/lineage24-kernel-gcc13.patch`: compatibility patch used to build the legacy 3.4 kernel with GCC 13/binutils.
- `ha3g/build-kernel.sh`: reproducible kernel build script.

## Required public source repositories

Use these branches unless a better maintained replacement is found:

- `eightscrow/android_device_samsung_universal5420-common`, `lineage-24.0`
- `eightscrow/android_kernel_samsung_exynos5420`, `lineage-24.0`
- `eightscrow/android_hardware_samsung`, `lineage-24.0`
- `eightscrow/android_hardware_samsung_slsi_exynos`, `lineage-24.0`
- `eightscrow/android_hardware_samsung_slsi_exynos5`, `lineage-24.0`
- `eightscrow/android_hardware_samsung_slsi_exynos5420`, `lineage-24.0`
- `eightscrow/android_hardware_samsung_slsi_openmax`, `lineage-24.0`
- `eightscrow/android_device_samsung_slsi_sepolicy`, `lineage-24.0` or the closest compatible branch

The common/kernel tree already contains `lineageos_ha3g_defconfig`; preserve its ha3g-specific configuration.

## Work items

1. Audit every `inherit-product`, `BoardConfig`, manifest, dependency, vendor path and kernel path in `ha3g/device/`.
2. Make `lineage.dependencies` use explicit `owner/repository` values so `repo sync` cannot resolve the wrong project.
3. Port the device tree to the exact LineageOS 24 build API and Soong rules.
4. Obtain proprietary blobs only from a legally supplied SM-N900/N9000Q dump. Do not copy blobs from Qualcomm Note 3 variants or unrelated Exynos tablets.
5. Create the matching `vendor/samsung/ha3g` and `vendor/samsung/universal5420-common` makefiles from the device dump.
6. Resolve SELinux, HIDL/VINTF, legacy gralloc, RIL, audio, camera, NFC, Wi-Fi and Bluetooth build errors.
7. Build `lineage_ha3g-userdebug` and package the correct non-A/B boot/recovery images.
8. Do not call the ROM stable. Report boot, ADB, display, touch, storage, Wi-Fi, Bluetooth, camera, audio, GPS, RIL, sensors, NFC, S-Pen and suspend/resume status separately.
9. Keep all changes in commits with clear messages and update this README with exact build commands and checksums.

## Hard constraints

- The target is only `ha3g` / SM-N900/N9000Q. Never mix `hlte`, `h3gduoschn`, Qualcomm, or unrelated Exynos tablet blobs.
- A successful kernel build is not a successful ROM build.
- Never publish a ZIP unless its contents, target device assertion, boot image and SHA-256 are verified.
- Warn that Android 17 on the old 3.4 kernel is experimental and likely to have non-working hardware.
