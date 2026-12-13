---
name: mobile-performance
description: Mobil oyunları sabit 60 FPS, düşük pil tüketimi ve 50 MB altı paket boyutu hedeflerine göre denetler ve optimize eder. Düşük uç Android cihaz uyumluluğu, draw call/doku bütçesi ve bellek yönetimi için yayın öncesi veya performans düşüşünde kullanılır.
---

# Mobil Performans Optimizasyonu

Basit oyunlar eski telefonlarda bile yağ gibi akmalıdır; ısınma, kasma ve yüksek indirme boyutu oyuncu kaybettirir.

## Ne zaman kullanılır
- Oyun mekaniği ve cila tamamlanıp cihaz testine geçildiğinde.
- FPS dalgalanması, gecikme (input lag) veya >50 MB paket boyutu görüldüğünde.

## Adımlar
1. Hedef bütçeleri doğrula:
   - Kare hızı: **60 FPS** (kare süresi < 16.6 ms).
   - Paket boyutu: **< 50 MB** (mümkünse < 30 MB).
   - Çekirdek oyun internet olmadan sorunsuz çalışmalı.
2. Kod ve bellek denetimi yap:
   - Her karede (`_process` / `requestAnimationFrame`) gereksiz nesne oluşturma (GC baskısı) var mı? Sık çıkan nesneler için nesne havuzu (object pooling) veya sabit düğüm yeniden kullanımı uygula.
   - Kullanılmayan düğümleri, zamanlayıcıları ve partikülleri temizle.
3. Görsel ve ses varlıklarını sıkıştır:
   - Büyük PNG dokuları gereksiz çözünürlükte tutma; texture atlas / sprite sheet ile draw call sayısını azalt.
   - Kısa SFX dosyalarını mono ve hafif biçimde (ör. OGG/WAV uygun örnekleme ile), uzun müzikleri akış (stream) olarak yükle.
   - Projede kullanılmayan taslak asset'leri `assets/` içinden temizle.
4. Güvenli alan (safe area) ve farklı en-boy oranlarını (16:9, 19.5:9, 20:9, tablet) test et.
5. Ölçülen FPS, RAM ve build boyutunu `games/<slug>/docs/CHANGELOG.md` veya `playtest-notes.md` içine not et.

## Kontrol listesi
- [ ] Giriş/orta seviye Android hedefte 60 FPS korunuyor.
- [ ] AAB / APK / IPA boyutu < 50 MB.
- [ ] Çentik ve alt gezinme çubuğu butonları kesmiyor.
- [ ] Uzun oturumda bellek sızıntısı veya aşırı ısınma yok.

## Yararlı GitHub Repoları
- [GoogleChromeLabs/squoosh](https://github.com/GoogleChromeLabs/squoosh) (★ 26k, Apache-2.0, Araç) — görsel sıkıştırma (WebP/AVIF/PNG)
- [kornelski/pngquant](https://github.com/kornelski/pngquant) (★ 5.8k, GPL-3.0, Araç) — kayıplı PNG sıkıştırma (yalnızca araç olarak)
- [oxipng/oxipng](https://github.com/oxipng/oxipng) (★ 4.4k, MIT, Araç) — kayıpsız PNG optimizasyonu
- [odrick/free-tex-packer](https://github.com/odrick/free-tex-packer) (★ 1.3k, MIT, Araç) — draw call azaltmak için sprite atlas
- [google/bundletool](https://github.com/google/bundletool) (★ 4.1k, Apache-2.0, Araç) — `bundletool get-size total --apks=app.apks` ile gerçek cihaz başı indirme boyutu ölçümü

Tam liste ve lisans notları: `github-resource-catalog` becerisi. Bağımlılık türündekiler için önce kullanıcı onayı al.

## Çıktı
- Optimize edilmiş kaynak kodu ve varlıklar: `games/<slug>/src/`, `games/<slug>/assets/`
- Güncellenen kayıt: `games/<slug>/docs/CHANGELOG.md`
