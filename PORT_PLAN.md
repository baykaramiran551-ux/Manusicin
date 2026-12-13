# Samsung Galaxy S5 SM-G900F (`klte`) — LineageOS 24 Port Planı

> Bu depo şu anda bir ROM dağıtımı değildir. Amaç, `klte` için LineageOS 24 / Android 16 port çalışmasını takip etmektir.

## Cihaz

- Model: Samsung Galaxy S5 LTE
- Model kodu: `SM-G900F`
- LineageOS kod adı: `klte`
- SoC: Qualcomm Snapdragon 801 (`MSM8974AC`)
- RAM: 2 GB
- Mimari: 32-bit ARM (`arm`)

## Mevcut durum

- LineageOS Wiki'ye göre `klte` artık resmi olarak bakımı yapılmayan bir cihazdır.
- Resmi olarak listelenen son dal: LineageOS 18.1 / Android 11.
- LineageOS 24 için mevcut cihaz ağacı, kernel ve vendor blob'larının yeni Android sürümüne uyarlanması gerekir.

## Aşamalı hedef

1. Model ve varyant doğrulaması.
2. Mevcut `klte` device tree, kernel ve vendor kaynaklarını inceleme.
3. Önce bilinen çalışan LineageOS 18.1 derleme ortamını doğrulama.
4. LineageOS 24 tabanına geçiş için derleme hatalarını ve uyumsuzlukları sınıflandırma.
5. ADB, ekran, dokunmatik, depolama, Wi-Fi, Bluetooth, kamera, ses, modem ve pil tüketimini ayrı ayrı test etme.
6. Çalışmayan bileşenleri belgeleyerek yalnızca test amaçlı imzalanmamış olmayan bir geliştirme derlemesi üretme.

## Önemli uyarılar

- Bu çalışma telefonu brick edebilir veya veri kaybına yol açabilir; kurulumdan önce tam yedek alınmalıdır.
- `klte` için başka varyantların (`klteduos`, `kltechn`, `kltespr`) dosyaları kullanılmamalıdır.
- LineageOS 24 derlemesi açılmayabilir veya kamera/modem gibi temel işlevleri çalıştırmayabilir.
- İlk hedef günlük kullanım değil, önyükleme ve temel donanım doğrulamasıdır.

## Kaynaklar

- [LineageOS klte cihaz sayfası](https://wiki.lineageos.org/devices/klte/)
- [LineageOS klte derleme rehberi](https://wiki.lineageos.org/devices/klte/build/)
