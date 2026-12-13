---
name: monetization-design
description: Mobil oyunlar için banner, geçiş (interstitial) ve ödüllü (rewarded) reklam yerleşimleri ile isteğe bağlı reklam kaldırma (No-Ads) IAP ve kozmetik gelir modelini tasarlar. Oyuna reklam veya uygulama içi satın alma planlanırken kullanılır.
---

# Reklam ve Monetizasyon Tasarımı

Basit ve bağlayıcı mobil oyunlarda ana gelir kanalı reklamlar (banner, geçiş, ödüllü) ile isteğe bağlı reklam kaldırma (No-Ads) satın alımıdır. Amaç hem geliri maksimize etmek hem de Google Play / App Store reklam politikalarına tam uyum sağlayarak red veya hesap askısı riskini sıfırlamaktır.

## Ne zaman kullanılır
- Çekirdek döngü ve oyun hissi kanıtlandıktan sonra (asla gri kutu aşamasından önce değil).
- Oyuna reklam yerleşimi veya uygulama içi satın alma (IAP) planlanırken.

## Adımlar
1. `AGENTS.md` kuralını hatırla: **En fazla 1 reklam SDK'sı** (ör. AdMob) ve mümkünse sıfır ekstra şişkinlik; eklemeden önce kullanıcı onayını al.
2. Oyunun akışına uygun reklam ve gelir katmanlarını belirle:
   - **Banner Reklam:** Ekranın alt veya üst güvenli alanında sabit; oynanış butonlarıyla arasında yeterli boşluk bırak (yanlış tıklama ve AdMob politika ihlali önleme).
   - **Geçiş Reklamı (Interstitial):** Yalnızca doğal duraklama anlarında (tur/bölüm sonu, yeniden başlatma geçişi) ve belirli sıklıkla (ör. her 2–3 turda bir veya minimum bekleme süresiyle) göster; asla oynanışın ortasında açma.
   - **Ödüllü Reklam (Rewarded Video):** Oyuncunun isteğiyle başlattığı yüksek getirili yerleşimler ("Devam Et", "2x Ödül", "Ücretsiz İpucu / Hak").
   - **Reklam Kaldırma IAP (No Ads):** Tek seferlik satın alma ile zorunlu reklamları (banner + interstitial) kaldırır; ödüllü reklamlar isteğe bağlı olarak kalabilir.
   - **Kozmetik IAP (İsteğe Bağlı):** Tema, renk paleti, karakter görünümü.
3. **Mağaza ve AdMob Politika Kontrolleri (Red Önleme):**
   - Geliştirme ve test sırasında mutlaka **resmi test reklam kimliklerini** kullan; gerçek ID'lerle kendi cihazında tıklama yapma.
   - Reklam yüklenmeden önce ekranı kilitleme; internet yoksa oyun akışı sessizce devam etsin.
   - Avrupa/İngiltere (EEA/UK) kullanıcıları için UMP / GDPR rıza (consent) penceresini ve iOS için ATT iznini (gerekiyorsa) planla.
   - Sahte kapatma butonu veya oyuncuyu yanlış tıklamaya iten yerleşimler kullanma.
4. Seçilen reklam formatlarını, sıklık (cooldown) ayarlarını ve yerleşim noktalarını `games/<slug>/docs/GDD.md` içindeki "Monetizasyon" bölümüne yaz.

## Kontrol listesi
- [ ] Banner reklam, etkileşimli oyun butonlarından güvenli mesafede.
- [ ] Geçiş reklamı (interstitial) yalnızca doğal geçiş anlarında ve makul sıklıkla tetikleniyor.
- [ ] Geliştirme sürecinde yalnızca test reklam ID'leri kullanılıyor.
- [ ] İnternet yokken reklam başarısız olsa bile oyun kilitlenmiyor.
- [ ] Reklam SDK kurulumu için kullanıcı onayı alındı.

## Yararlı GitHub Repoları
- [poingstudios/godot-admob-plugin](https://github.com/poingstudios/godot-admob-plugin) (★ 660, MIT, Bağımlılık) — Godot AdMob (Android/iOS)
- [godot-sdk-integrations/godot-google-play-billing](https://github.com/godot-sdk-integrations/godot-google-play-billing) (★ 272, MIT, Bağımlılık) — resmi Google Play IAP
- [godot-sdk-integrations/godot-ios-plugins](https://github.com/godot-sdk-integrations/godot-ios-plugins) (★ 199, MIT, Bağımlılık) — resmi iOS In-App Store ve Game Center
- [capacitor-community/admob](https://github.com/capacitor-community/admob) (★ 304, MIT, Bağımlılık) — HTML5+Capacitor yolu için AdMob

Tam liste ve lisans notları: `github-resource-catalog` becerisi. Bağımlılık türündekiler için önce kullanıcı onayı al.

## Çıktı
- Güncellenen dosya: `games/<slug>/docs/GDD.md`
