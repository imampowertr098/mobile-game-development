---
name: store-release
description: Google Play ve Apple App Store yayını için imzalama, sürüm numarası, gizlilik politikası, yaş derecelendirme, iç test ve mağaza gereksinimleri kontrol listesini yürütür. Bir oyunu yayın aşamasına hazırlarken kullanılır.
---

# Mağaza Yayın Kontrol Listesi (Store Release)

Mağaza reddi ve son dakika hatalarını önlemek için tüm teknik ve yasal adımlar sistematik olarak kontrol edilir.

## Ne zaman kullanılır
- Oyun tüm playtest ve performans bütçelerini geçtiğinde.
- Google Play (`.aab`) veya App Store (`.ipa`) yayınına hazırlanırken.

## Adımlar
1. `AGENTS.md` içindeki "Bitti Tanımı"nın (DoD) tüm maddelerini doğrula.
2. Sürüm ve kimlik ayarlarını kontrol et:
   - Benzersiz paket adı (`com.<studyo>.<slug>`), `versionName` (ör. `1.0.0`) ve artan `versionCode` / `buildNumber`.
   - Hedef SDK seviyesi Google Play ve App Store'un güncel zorunluluğunu karşılıyor mu?
3. İmzalama ve güvenlik kontrolü yap:
   - Release build kendi keystore/sertifikanızla imzalanmış olmalı.
   - **Asla** `.keystore`, `.jks`, `.p12` veya API anahtarlarını git'e ya da proje dokümanlarına koyma.
4. Yasal ve mağaza uyumluluğunu tamamla:
   - `legal/privacy-policy-template.md` üzerinden oyuna özel gizlilik politikasını yayınla ve erişilebilir URL'sini ekle.
   - Reklam/analitik SDK kullanılıyorsa Google Play Data Safety ve Apple App Privacy beyanlarını buna göre işaretle.
   - İçerik ve yaş derecelendirme (IARC) anketini doldur.
5. Yayın öncesi test döngüsü:
   - Önce **Internal Testing / TestFlight** paketi yükle, gerçek cihazda mağazadan indirir gibi kur, sıfırdan aç, oyna ve IAP/reklam test kimliklerini doğrula.
6. Yayın sonrası `games/<slug>/README.md`, `games/<slug>/docs/CHANGELOG.md` ve `studio/roadmap.md` dosyalarını `released` durumuna çek.

## Kontrol listesi
- [ ] Release paket boyutu < 50 MB ve crash yok.
- [ ] İmzalama anahtarları güvenli yerde yedekli, depoya eklenmemiş.
- [ ] Gizlilik politikası bağlantısı ve veri güvenliği beyanları doğru.
- [ ] `games/<slug>/store/listing.md` ve görseller eksiksiz.
- [ ] Internal Test / TestFlight üzerinde sıfır kurulum testi geçti.

## Yararlı GitHub Repoları
- [mjmirza/app-store-compliance](https://github.com/mjmirza/app-store-compliance) (★ 12k, Referans/Araç) — 128 App Store & Google Play red kalıbı, Privacy Manifest ve Data Safety kontrolü
- [RevylAI/greenlight](https://github.com/RevylAI/greenlight) (★ 2.5k, MIT, Araç) — gönderim öncesi çevrimdışı kod, manifest ve IPA/APK/AAB uyumluluk tarayıcısı
- [fastlane/fastlane](https://github.com/fastlane/fastlane) (★ 43k, MIT, Araç) — `precheck` ile metadata red kontrolü, `supply`/`deliver` ile imzalama ve yükleme otomasyonu
- [MobSF/Mobile-Security-Framework-MobSF](https://github.com/MobSF/Mobile-Security-Framework-MobSF) (★ 23k, GPL-3.0, Araç) — APK/IPA güvenlik, izin ve manifest denetimi (yalnızca araç)
- [Exodus-Privacy/exodus](https://github.com/Exodus-Privacy/exodus) (★ 831, AGPL-3.0, Araç) — Android APK içindeki 3. parti tracker'ları doğrulama (Data Safety uyumu)
- [abarichello/godot-ci](https://github.com/abarichello/godot-ci) (★ 1.2k, MIT, Araç) — Godot export için Docker + GitHub Actions şablonu
- [firebelley/godot-export](https://github.com/firebelley/godot-export) (★ 656, MIT, Araç) — GitHub Actions ile otomatik Godot export
- [google/bundletool](https://github.com/google/bundletool) (★ 4.1k, Apache-2.0, Araç) — `.aab` doğrulama ve cihaz boyutu kontrolü
- [nisrulz/app-privacy-policy-generator](https://github.com/nisrulz/app-privacy-policy-generator) (★ 5k, AGPL-3.0, Araç) — gizlilik politikası/şart üretici (yalnızca çıktısını kullan)

Tam liste ve lisans notları: `github-resource-catalog` becerisi. Bağımlılık türündekiler için önce kullanıcı onayı al.

## Çıktı
- Güncellenen dosyalar: `games/<slug>/README.md`, `games/<slug>/docs/CHANGELOG.md`, `studio/roadmap.md`
