---
name: playtest-feedback
description: Yapılandırılmış playtest oturumu planlar, oyuncu davranışlarını ve sürtünme noktalarını gözlemleyip games/<slug>/docs/playtest-notes.md dosyasına kaydeder ve somut aksiyon kararı çıkarır. Prototip sonrası ve yayın öncesi her iterasyonda kullanılır.
---

# Playtest ve Geri Bildirim

Geliştiricinin kendi oyununa körleşmesini önlemek için düzenli, kısa ve dürüst gözlem şarttır.

## Ne zaman kullanılır
- İlk gri kutu prototip çalıştığında.
- Büyük bir mekanik, zorluk ayarı veya cila güncellemesi yapıldığında.
- Mağaza yayını öncesi son doğrulamada.

## Adımlar
1. Test amacını 1 cümleyle belirle (ör. "Oyuncu anlatım olmadan ilk 5 saniyede ne yapacağını anlıyor mu?").
2. Test senaryosunu hazırla: Test edene oyunu açıklama, sadece cihazı ver ve izle.
3. Şu 5 kritik sinyali gözlemle ve not al:
   - **İlk 3 Saniye:** Tereddüt veya yanlış yere dokunma oldu mu?
   - **Kontrol Rahatlığı:** Tek başparmakla erişilemeyen UI veya kayan parmak sorunu var mı?
   - **Zorluk ve Adalet:** Oyuncu "benim hatamdı" mı diyor, yoksa "saçma / adaletsiz öldüm" mü diyor?
   - **Tekrar İsteği:** Tur bitince sormadan tekrar "Oyna"ya basıyor mu?
   - **Teknik Aksaklık:** Takılma, okunmayan yazı, çentik altında kalan buton var mı?
4. Bulguları `games/<slug>/docs/playtest-notes.md` dosyasına tarih, sürüm ve test cihazı bilgisiyle ekle.
5. Her gözlemi tek bir net karara bağla: **Düzelt (hemen)**, **Ertelenen İyileştirme (Sonra)** veya **Projeyi Durdur/Arşivle**.

## Kontrol listesi
- [ ] Test sırasında oyuncuya sözlü ipucu verilmedi.
- [ ] Gerçek mobil cihaz (veya mobil dokunmatik emülasyonu + ekran boyutu) test edildi.
- [ ] Notlar somut gözlem içeriyor ("beğenmedi" yerine "3. engelde kontrol gecikmesi yüzünden takıldı").
- [ ] En yüksek etkili en fazla 3 düzeltme bir sonraki adıma alındı.

## Yararlı GitHub Repoları
- [bitwes/Gut](https://github.com/bitwes/Gut) (★ 2.8k, MIT, Araç - geliştirme) — Godot birim testi
- [godot-gdunit-labs/gdUnit4](https://github.com/godot-gdunit-labs/gdUnit4) (★ 1.3k, MIT, Araç - geliştirme) — playtest'te bulunan hataları regresyon testine çevirmek için birim + sahne testleri
- [getsentry/sentry-godot](https://github.com/getsentry/sentry-godot) (★ 263, MIT, Bağımlılık) — test kullanıcılarından otomatik crash raporu

Tam liste ve lisans notları: `github-resource-catalog` becerisi. Bağımlılık türündekiler için önce kullanıcı onayı al.

## Çıktı
- Güncellenen dosya: `games/<slug>/docs/playtest-notes.md`
