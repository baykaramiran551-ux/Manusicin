# Samsung Galaxy Note 3 Exynos (`ha3g`) — LineageOS 24 port

Bu dal, SM-N900/N9000Q için LineageOS 24 port çalışmasının ilk gerçek çıktısını içerir.

## Mevcut çıktı

- `lineage-24.0-ha3g-zImage`: `lineageos_ha3g_defconfig` ile derlenmiş ARM kernel.
- `lineage24-kernel-gcc13.patch`: GCC 13/binutils ile eski Exynos 5420 kernelini derlemek için uyumluluk yamaları.
- `device/`: ha3g cihaz ağacının LineageOS 24 common tree'ye uyarlanmış başlangıç hali.
- Donor uyarlaması: `n1awifi` (SM-P600) yalnızca Exynos 5420/Android 17 yapı yaklaşımı için kullanılır.
- Bu portta Wi-Fi ve kamera bilerek ROM'a dahil edilmez; telefon şebekesi/RIL, Bluetooth, GPS ve NFC ha3g tarafında korunur.

Bu dal henüz tam flashlanabilir LineageOS system/vendor ROM ZIP'i değildir. Proprietary vendor blob'ları ve tam LineageOS 24 kaynak ağacı ayrıca gereklidir. Kernel çıktısını doğrudan Odin/TWRP ile flashlamadan önce uygun boot image paketlemesi ve cihaz yedeği gerekir.

## Kaynaklar

- Device tree: `LycorisOSS/android_device_samsung_ha3g` tabanlı
- Common tree: `eightscrow/android_device_samsung_universal5420-common`, `lineage-24.0`
- Kernel tree: `eightscrow/android_kernel_samsung_exynos5420`, `lineage-24.0`

## Donor politikası

`n1awifi` tablet ağacı doğrudan kopyalanmaz. Tabletin Wi-Fi-only ürün tanımı,
kamera HAL'ı, kamera izinleri ve Wi-Fi servisleri hariç tutulur. `ha3g` ürün
dosyaları telefon/modem ve partition ayarlarının kaynağıdır. Bu nedenle ilk
denemede kamera ve Wi-Fi olmadan açılan, fakat hücresel telefon özelliklerini
koruyan bir port hedeflenir.

## Kernel doğrulaması

```text
SHA-256: 56bbcf33accca9d3c9a1ec32c9b73fceef2df1d594b2cf5072f6c5009ab9d469
```
