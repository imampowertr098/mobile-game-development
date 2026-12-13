# Yayın Öncesi Kontrol Listesi (`release-checklist.md`)

Her sürüm veya mağaza güncellemesi gönderilmeden önce bu liste sırayla işaretlenir.

- **Oyun:** `[Oyun Adı]`
- **Hedef Sürüm:** `v1.0.0` (`versionCode: 1`)
- **Tarih:** `YYYY-MM-DD`

## 1. Oynanış ve Kararlılık
- [ ] İlk 3 saniyede anlatım olmadan oynanabiliyor, Game Over → yeni tur tek dokunuş.
- [ ] En az bir gerçek cihaz playtest turu `docs/playtest-notes.md` içine işlendi.
- [ ] Bilinen çökme (crash), donma veya soft-lock yok.
- [ ] Uygulama arka plana atıldığında (`NOTIFICATION_APPLICATION_PAUSED`) oyun otomatik duraklayıp skoru/ilerlemeyi kaydediyor.

## 2. Performans ve UI
- [ ] Giriş/orta seviye Android cihazda sabit 60 FPS.
- [ ] Release paket boyutu (`bundletool get-size total`) `< 50 MB`.
- [ ] Çentik (notch), kamera deliği ve alt gezinme çubuğu hiçbir UI öğesini kesmiyor.
- [ ] İngilizce (`en`) ve Türkçe (`tr`) çeviriler `localization/strings.csv` içinde eksiksiz ve taşma yok.

## 3. Reklam ve Monetizasyon
- [ ] Test reklam ID'leri **gerçek üretim ID'leri** ile değiştirildi.
- [ ] Banner reklam etkileşimli oyun butonlarından güvenli mesafede.
- [ ] Geçiş reklamı (interstitial) yalnızca doğal geçiş anlarında ve makul bekleme süresiyle açılıyor.
- [ ] İnternet yokken reklam başarısız olsa bile oyun kilitlenmiyor.
- [ ] EEA/UK için UMP/GDPR rıza akışı ve (iOS için gerekiyorsa) ATT izni doğrulandı.
- [ ] No-Ads / IAP satın alma ve geri yükleme (Restore Purchases) test hesaplarıyla doğrulandı.

## 4. Güvenlik, Uyumluluk ve Mağaza
- [ ] `RevylAI/greenlight` veya `MobSF` / `exodus` ile manifest, izin ve tracker denetimi yapıldı.
- [ ] Gizlilik Politikası URL'si canlı ve çalışıyor.
- [ ] Google Play Data Safety ve Apple App Privacy beyanları gerçek SDK'larla birebir uyumlu.
- [ ] `store/listing.md`, ikonlar ve ekran görüntüleri eksiksiz.
- [ ] İmzalama anahtarı güvenli yedekte, git deposunda değil.
- [ ] Internal Testing / TestFlight üzerinde sıfır kurulum testi geçti.
- [ ] `docs/CHANGELOG.md` ve `studio/roadmap.md` güncellendi.
