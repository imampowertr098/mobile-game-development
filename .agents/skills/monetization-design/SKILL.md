---
name: monetization-design
description: Stüdyonun hafif ve etik ilkelerine uygun şekilde ödüllü reklam, reklam kaldırma IAP ve isteğe bağlı kozmetik gelir modelini tasarlar. Dark pattern içermeyen, oyuncu güvenini koruyan bir gelir planı eklenirken kullanılır.
---

# Etik ve Hafif Monetizasyon Tasarımı

Gelir modeli oyuncuyu bezdirerek değil, oyuncunun gönüllü ve adil değer takası yapmasıyla kurulmalıdır.

## Ne zaman kullanılır
- Çekirdek döngü ve oyun hissi kanıtlandıktan sonra (asla gri kutu aşamasından önce değil).
- Oyuna reklam veya uygulama içi satın alma (IAP) planlanırken.

## Adımlar
1. `AGENTS.md` kuralını hatırla: **En fazla 1 reklam SDK'sı** ve mümkünse sıfır ekstra şişkinlik; eklemeden önce kullanıcı onayını al.
2. Stüdyonun izin verilen modellerinden en uygun olanı seç:
   - **Ödüllü Reklam (Rewarded Video - Öncelikli):** Oyuncunun kendi isteğiyle başlattığı "Devam Et (tur başına max 1 kez)", "2x Ödül" veya "Ücretsiz İpucu".
   - **Reklam Kaldırma IAP (No Ads):** Makul, tek seferlik satın alma (zorunlu geçiş reklamları varsa tümünü kaldırır).
   - **Kozmetik IAP / Açılabilir İçerik:** Oynanış gücü vermeyen (pay-to-win olmayan) tema, renk paleti, karakter görünümü.
3. **Kesin Yasaklar (Dark Patterns):**
   - Her tur sonu oyuncuyu bunaltan agresif geçiş (interstitial) reklamları.
   - Yanlışlıkla tıklamaya zorlayan gizli kapatma butonları veya sahte ödül uyarıları.
   - Enerji/can sayacı ile oyuncuyu oyundan atan yapay engeller.
4. Çevrimdışı kuralını doğrula: İnternet yokken reklamlar sessizce devre dışı kalmalı, temel oyun akışı asla bozulmamalıdır.
5. Seçilen modeli ve yerleşim noktalarını `games/<slug>/docs/GDD.md` içindeki "Monetizasyon" bölümüne yaz.

## Kontrol listesi
- [ ] İlk 2–3 turda zorunlu reklam gösterilmiyor.
- [ ] Pay-to-win mekanik veya dark pattern yok.
- [ ] Çevrimdışı modda oyun eksiksiz oynanabiliyor.
- [ ] Reklam SDK kurulumu için kullanıcı onayı alındı.

## Yararlı GitHub Repoları
- [poingstudios/godot-admob-plugin](https://github.com/poingstudios/godot-admob-plugin) (★ 660, MIT, Bağımlılık) — Godot AdMob (Android/iOS)
- [godot-sdk-integrations/godot-google-play-billing](https://github.com/godot-sdk-integrations/godot-google-play-billing) (★ 272, MIT, Bağımlılık) — resmi Google Play IAP
- [godot-sdk-integrations/godot-ios-plugins](https://github.com/godot-sdk-integrations/godot-ios-plugins) (★ 199, MIT, Bağımlılık) — resmi iOS In-App Store ve Game Center
- [capacitor-community/admob](https://github.com/capacitor-community/admob) (★ 304, MIT, Bağımlılık) — HTML5+Capacitor yolu için AdMob

Tam liste ve lisans notları: `github-resource-catalog` becerisi. Bağımlılık türündekiler için önce kullanıcı onayı al.

## Çıktı
- Güncellenen dosya: `games/<slug>/docs/GDD.md`
