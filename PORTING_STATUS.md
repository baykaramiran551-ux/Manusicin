# Portlama durumu: SM-G900F (`klte`)

## Doğrulanan bilgiler

LineageOS kaynak deposunda `lineage-24.0` ve `lineage-24.2` dalları mevcut. Ancak resmi `android_device_samsung_klte` ve `android_kernel_samsung_msm8974` depolarında yalnızca `lineage-18.1`e kadar olan dallar mevcut.

Bu nedenle `lineage-24.2` için klte'ye hazır bir resmi cihaz yapılandırması bulunmuyor. Android 16 tabanına geçiş, mevcut Android 11 cihaz ağacının doğrudan derlenmesi değil; device tree, kernel uyumluluğu, vendor blob'ları, SELinux politikaları, init yapılandırması ve eski 32-bit donanım arayüzlerinin yeniden ele alınmasını gerektiriyor.

## Bu ortamda neden tam ROM derlemesi yapılmıyor?

LineageOS derleme rehberi, Android 21 ve üzeri için yaklaşık 64 GB RAM ve 400 GB boş disk alanı öneriyor. Bu çalışma ortamında yaklaşık 17 GB RAM ve 39 GB boş disk var. Kaynak kodunu tam senkronize etmek ve ROM üretmek bu nedenle güvenilir değil.

## Uygulanabilir yol

İlk teknik hedef, `lineage-18.1` için resmi klte ağacını kullanarak yeniden üretilebilir bir temel derleme almaktır. Bu temel doğrulanmadan `lineage-24.2` portuna geçmek, hatanın cihaz ağacından mı yoksa yeni Android tabanından mı kaynaklandığını ayırt etmeyi zorlaştırır.

LineageOS 24.2 portu için sonraki adımlar:

1. `android_device_samsung_klte` ve `android_kernel_samsung_msm8974` kaynaklarını 18.1 dalından incelemek.
2. LineageOS 24.2 derleme API değişikliklerini ve eski Qualcomm HAL bağımlılıklarını tespit etmek.
3. Cihaz ağacını yeni build sistemi ve SELinux kurallarıyla uyarlamak.
4. Gerekirse kernel ve vendor tarafında geriye dönük uyumluluk yamaları yazmak.
5. Önce emülatör/derleme doğrulaması, sonra fiziksel G900F üzerinde test.

Bu dosya, çalışan bir ROM çıktısı değildir; port çalışmasının teknik durum kaydıdır.
