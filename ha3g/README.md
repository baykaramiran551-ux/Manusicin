# Samsung Galaxy Note 3 Exynos (`ha3g`) — LineageOS 24 port

Bu dal, SM-N900/N9000Q için LineageOS 24 port çalışmasının ilk gerçek çıktısını içerir.

## Mevcut çıktı

- `lineage-24.0-ha3g-zImage`: `lineageos_ha3g_defconfig` ile derlenmiş ARM kernel.
- `lineage24-kernel-gcc13.patch`: GCC 13/binutils ile eski Exynos 5420 kernelini derlemek için uyumluluk yamaları.
- `device/`: ha3g cihaz ağacının LineageOS 24 common tree'ye uyarlanmış başlangıç hali.

Bu dal henüz tam flashlanabilir LineageOS system/vendor ROM ZIP'i değildir. Proprietary vendor blob'ları ve tam LineageOS 24 kaynak ağacı ayrıca gereklidir. Kernel çıktısını doğrudan Odin/TWRP ile flashlamadan önce uygun boot image paketlemesi ve cihaz yedeği gerekir.

## Kaynaklar

- Device tree: `LycorisOSS/android_device_samsung_ha3g` tabanlı
- Common tree: `eightscrow/android_device_samsung_universal5420-common`, `lineage-24.0`
- Kernel tree: `eightscrow/android_kernel_samsung_exynos5420`, `lineage-24.0`

## Kernel doğrulaması

```text
SHA-256: 56bbcf33accca9d3c9a1ec32c9b73fceef2df1d594b2cf5072f6c5009ab9d469
```
