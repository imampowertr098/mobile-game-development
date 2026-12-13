# Oyun Tasarım Belgesi (GDD) — [Oyun Adı]

## 1. Tek Cümlelik Pitch
> [Oyunu hiçbir teknik terim kullanmadan tek cümleyle anlatın.]

## 2. Hedef Kitle ve Deneyim
- **Kimler oynar?** [Örn. otobüste/molada 2 dakikalık hızlı heyecan arayan herkes]
- **Temel duygu:** [Örn. ritmik akış, kıl payı kurtulma heyecanı, tatmin edici yıkım]

## 3. Çekirdek Döngü (Core Loop)
1. **Eylem:** Oyuncu ne yapar?
2. **Sonuç / Ödül:** Eylem anında ne üretir?
3. **Gerilim / Tekrar:** Neden risk alır ve kaybedince neden tekrar dener?

### Bağlayıcılık Kancaları
- **3 Saniye Kancası:** İlk ekranda anlatım olmadan ne anlaşılıyor?
- **30 Saniye Kancası:** İlk keyifli zirve anı nedir?
- **3 Dakika Kancası:** "Bir tur daha" dedirten hedef / rekor / açılabilir unsur nedir?

## 4. Mekanikler
- [Ana mekanik 1]
- [Destekleyici kural veya engel tipi]
- [Bitiş / kaybetme koşulu (adil ve net)]

## 5. Kontroller (Mobil Öncelikli)
- **Ekran Yönü:** Dikey (Portrait)
- **Kontrol Şeması:** Tek başparmak (`Dokun` / `Basılı Tut` / `Kaydır`)
- **UI Yerleşimi:** Güvenli alan (notch / alt çubuk) uyumlu, başparmağın kolay eriştiği alt bölge.

## 6. İlerleme ve Zorluk Eğrisi
- Başlangıç temposu vs. tempo artışı nasıl sağlanıyor?
- Kalıcı ilerleme (en yüksek skor, seviye, açılabilir tema vb.) nedir?

## 7. Monetizasyon Planı
- **Reklam Formatları:** [Örn. Alt banner + her 2-3 turda bir geçiş (interstitial) + isteğe bağlı ödüllü reklam (Devam Et / 2x Ödül)]
- **IAP (Varsa):** [Örn. Reklam Kaldırma (No-Ads) tek seferlik satın alma / kozmetik]
- **Politika Notu:** Test reklam ID'leri ile geliştirilir; banner butonlardan güvenli mesafede tutulur; internet yokken oyun kesintisiz devam eder.

## 8. Sanat ve Ses Yönü
- **Görsel Stil:** [Minimal, yüksek kontrastlı, temiz şekiller, renk paleti]
- **Ses / Haptik:** [Kısa keskin SFX, combo pitch artışı, hafif titreşim]

## 9. Kapsam (Scope)
### MVP (İlk Oynanabilir / Yayın Hedefi)
- [ ] [Çekirdek mekanik]
- [ ] [Skor / rekor kaydı]
- [ ] [Anında yeniden başlatma]

### Sonra (Post-Launch / Ertelenenler)
- [ ] [Ek modlar, yeni temalar, liderlik tablosu vb.]

## 10. Teknik Tercih ve Riskler
- **Motor:** [Godot 4 (GDScript) / HTML5 + Capacitor / ...]
- **Bağımlılıklar:** [Yok veya yalnızca onaylı SDK'lar]
- **Başlıca Riskler:** [Örn. zorluk çok hızlı artarsa ilk turda bırakılabilir]
