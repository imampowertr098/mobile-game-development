---
name: post-launch-analytics
description: Yayın sonrası D1/D7/D30 tutma (retention), oturum süresi, crash oranı ve ARPDAU metriklerini değerlendirerek odaklı güncelleme döngüsü planlar. Oyun mağazada yayınlandıktan sonraki izleme ve iyileştirme süreçlerinde kullanılır.
---

# Yayın Sonrası Analiz ve Güncelleme Döngüsü

Yayın bitiş değil, gerçek oyunculardan veri alarak küçük ve yüksek etkili iyileştirmeler yapma aşamasıdır.

## Ne zaman kullanılır
- Oyun Google Play veya App Store'da yayına çıktıktan sonraki ilk hafta ve düzenli güncellemelerde.
- Tutma (retention) düşüşü, olumsuz yorum artışı veya yeni içerik kararı gerektiğinde.

## Adımlar
1. Yalnızca temel, hafif metrikleri topla (gereksiz veri izleme yok):
   - **Teknik Sağlık:** Crash-free kullanıcı oranı (> %99.5 hedefi) ve ANR oranı.
   - **Tutma (Retention):** D1 (1. gün), D7 (7. gün) ve D30 (30. gün) dönüş oranları.
   - **Bağlılık:** Ortalama oturum süresi (hedef 1–3 dk turlar x birden fazla tur) ve günlük oturum sayısı.
   - **Gelir (varsa):** ARPDAU, ödüllü reklam izleme oranı ve No-Ads dönüşümü.
2. Metrikten teşhise git:
   - *D1 düşükse:* İlk 30 saniye / ilk tur sürtünmesi veya zorluk sıçraması var -> `playtest-feedback` ve `game-feel-juice` uygula.
   - *D7 düşükse:* İlerleme hedefi veya çeşitlilik yetersiz -> `GDD.md`'deki "Sonra" listesinden 1–2 küçük içerik ekle.
   - *Crash/ANR yüksekse:* Önce hata düzeltme (hotfix) çıkar; özellik ekleme.
3. Mağaza yorumlarını tara; tekrarlanan şikâyetleri kategorize et.
4. Bir sonraki yama kapsamını en fazla 1–3 somut iyileştirmeyle sınırla, uygula ve `games/<slug>/docs/CHANGELOG.md` ile `studio/roadmap.md` dosyalarını güncelle.

## Kontrol listesi
- [ ] Önce teknik kararlılık (crash/ANR), sonra eğlence/tutma, en son monetizasyon ele alındı.
- [ ] Yapılan her güncelleme küçük ve ölçülebilir bir hipoteze bağlı.
- [ ] `CHANGELOG.md` ve `studio/roadmap.md` yeni sürümle güncellendi.

## Yararlı GitHub Repoları
- [getsentry/sentry-godot](https://github.com/getsentry/sentry-godot) (★ 263, MIT, Bağımlılık) — resmi Sentry crash raporlama (Godot)
- [facundoolano/google-play-scraper](https://github.com/facundoolano/google-play-scraper) (★ 3k, MIT, Araç) — mağaza yorumlarını otomatik çekip analiz etme
- [godot-sdk-integrations/godot-play-game-services](https://github.com/godot-sdk-integrations/godot-play-game-services) (★ 285, MIT, Bağımlılık) — liderlik tablosu ve başarımlar ile D7 tutma artışı
- [JakeWharton/diffuse](https://github.com/JakeWharton/diffuse) (★ 2.2k, Apache-2.0, Araç) — yayın sonrası güncellemelerde önceki ve yeni APK/AAB arasındaki izin/boyut farkını denetleme
- [mjmirza/app-store-compliance](https://github.com/mjmirza/app-store-compliance) (★ 12k, Referans/Araç) — yeni Google Play / App Store politika değişiklikleri ve yasal son tarih takibi
- [RevylAI/greenlight](https://github.com/RevylAI/greenlight) (★ 2.5k, MIT, Araç) — her yama/güncelleme gönderimi öncesi hızlı uyumluluk taraması

Tam liste ve lisans notları: `github-resource-catalog` becerisi. Bağımlılık türündekiler için önce kullanıcı onayı al.

## Çıktı
- Güncellenen dosyalar: `games/<slug>/docs/CHANGELOG.md`, `games/<slug>/docs/playtest-notes.md`, `studio/roadmap.md`
