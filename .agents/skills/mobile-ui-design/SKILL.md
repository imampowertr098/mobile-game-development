---
name: mobile-ui-design
description: Basit ama bağlayıcı mobil oyunlar için HUD, menü, Game Over ve ayarlar ekranlarını başparmak bölgesi, dokunma hedefi, güvenli alan, okunabilirlik ve erişilebilirlik kurallarına göre tasarlar; ikon seti, font ve renk paleti seçer. Prototip sonrası arayüz tasarlanırken veya UI okunabilirlik/kullanılabilirlik sorunu çıktığında kullanılır.
---

# Mobil UI/UX Tasarımı

Arayüz oyunu yönetmez, oyuncuyu oyuna en az sürtünmeyle sokar.

## Ne zaman kullanılır
- Gri kutu prototip playtest'te eğlenceli bulunduktan sonra gerçek arayüze geçerken.
- Oyun için ikon seti, tipografi (font) ve renk paleti seçerken.
- Playtest sırasında yanlış dokunma, başparmakla erişememe veya okunamayan metin tespit edildiğinde.

## Adımlar
1. **Ekran envanteri çıkar:** Minimum ekran setini tanımla: Oyun (HUD), Duraklat, Game Over / Sonuç (tek dokunuşla yeniden başlat), Ayarlar (ses/müzik/titreşim) ve varsa ödüllü reklam teklifi. Ağır ana menüler yerine "Dokun ve Başla" akışını tercih et; oyuncu 1 dokunuşta oyuna girmelidir.
2. **Wireframe çiz:** Excalidraw veya Penpot ile `1080x1920` (9:16) dikey çerçevede kaba akışı ve yerleşimi tasarla; `20:9` ince uzun telefon ve `4:3` tablet en-boy oranlarında kırpılma olup olmadığını kontrol et. Çıktıları `games/<slug>/docs/ui/` altına kaydet (klasör yoksa oluştur).
3. **Başparmak bölgesi:** Birincil eylemleri (Oyna, Tekrar Dene, Devam Et, alt kontrol butonları) ekranın alt 1/3'üne yerleştir; üst köşeleri yalnızca pasif bilgi (skor) ve nadir eylemlere (duraklat) ayır.
4. **Dokunma hedefi boyutu:** Tüm etkileşimli butonları en az `48x48 dp` (Android) / `44x44 pt` (iOS) yap ve iki buton arasında en az `8 dp` boşluk bırak.
5. **Tipografi seç:** En fazla 2 font kullan (1 başlık + 1 gövde), `google/fonts` üzerinden ticari kullanıma açık (OFL-1.1) fontları seç. Gövde metnini okunabilir boyutta (`>= 14 sp`), skoru büyük ve yüksek kontrastlı tut; Türkçe karakterleri (`ş, ğ, ı, İ, ö, ç, ü`) mutlaka test et.
6. **Renk paleti ve erişilebilirlik:** 1 ana renk + 1 vurgu rengi + nötr tonlar belirle. Metin kontrastını WCAG AA standardına göre doğrula (normal metin >= 4.5:1, büyük metin >= 3:1). Bilgiyi yalnızca renkle verme; renk körlüğü için şekil veya ikon desteği ekle. Palet üretimi ve kontrast hesabı için `chroma.js` veya `material-color-utilities` kullan.
7. **İkon seti:** Tutarlılık için tüm oyunda tek bir ikon seti kullan; SVG ikonları `svgo` ile optimize et. `game-icons/icons` (CC BY 3.0) seçilirse atıfı oyunun credits ekranına ve mağaza açıklamasına ekle.
8. **Güvenli alan ve çözünürlük (Godot 4):** Project Settings içinde `display/window/stretch/mode = canvas_items` ve `display/window/stretch/aspect = expand` ayarla. HUD kenar boşluklarını `DisplayServer.get_display_safe_area()` ile hesapla; sabit piksel konum yerine `Anchor` ve `Container` düğümlerini kullan. Tüm UI stilini tek bir `Theme` kaynağında topla (ör. `games/<slug>/assets/art/ui/theme.tres`).
9. **UI animasyonu:** Menü ve panel geçişlerini `<= 300 ms` tut; buton basma ezilmesi ve dokunma geri bildirimi için `game-feel-juice` becerisini uygula.
10. **Belgele:** Seçilen renk hex kodlarını, fontları, ikon setini ve lisans/atıf bilgilerini `games/<slug>/docs/GDD.md` içindeki "Sanat ve Ses Yönü" bölümüne yaz; mağaza ekran görüntüleriyle görsel tutarlılık için `aso-store-listing` becerisine referans ver.

## Kontrol listesi
- [ ] Birincil butonlar ekranın alt 1/3 başparmak bölgesinde.
- [ ] Tüm dokunma hedefleri >= 48 dp / 44 pt ve aralarında >= 8 dp boşluk var.
- [ ] Çentik (notch), kamera deliği ve alt gezinme çubuğu hiçbir UI öğesini kesmiyor.
- [ ] Metin ve arka plan kontrastı en az WCAG AA seviyesinde.
- [ ] En fazla 2 font ve tek bir ikon seti kullanıldı; Türkçe karakterler (`ş, ğ, ı, İ, ö, ç, ü`) sorunsuz.
- [ ] Tüm font ve ikonların lisans/atıf bilgileri `GDD.md` içinde not edildi.
- [ ] Game Over ekranından yeni tura dönüş tek dokunuşla gerçekleşiyor.

## Yararlı GitHub Repoları
- [excalidraw/excalidraw](https://github.com/excalidraw/excalidraw) (★ 137k, MIT, Araç) — hızlı wireframe ve ekran akışı çizimi
- [penpot/penpot](https://github.com/penpot/penpot) (★ 63k, MPL-2.0, Araç) — UI mockup ve mağaza görseli tasarımı
- [google/fonts](https://github.com/google/fonts) (★ 21k, Çoğu OFL-1.1, Varlık) — ticari kullanıma açık fontlar (Inter dahil)
- [lucide-icons/lucide](https://github.com/lucide-icons/lucide) (★ 26k, ISC, Varlık) — temiz çizgi ikon seti
- [tabler/tabler-icons](https://github.com/tabler/tabler-icons) (★ 23k, MIT, Varlık) — 5000+ tutarlı çizgi ikon
- [game-icons/icons](https://github.com/game-icons/icons) (★ 1.4k, CC BY 3.0, Varlık) — 4000+ oyun ikonu (atıf zorunlu)
- [svg/svgo](https://github.com/svg/svgo) (★ 23k, MIT, Araç) — SVG ikon optimizasyonu
- [gka/chroma.js](https://github.com/gka/chroma.js) (★ 11k, BSD-3-Clause, Araç) — palet üretme ve WCAG kontrast hesaplama
- [material-foundation/material-color-utilities](https://github.com/material-foundation/material-color-utilities) (★ 2.3k, Apache-2.0, Araç) — tek renkten uyumlu palet oluşturma
- [godotengine/godot-docs](https://github.com/godotengine/godot-docs) (★ 6k, CC-BY-3.0, Referans) — "Multiple resolutions" ve GUI/Theme dokümantasyonu

Tam liste ve lisans notları: `github-resource-catalog` becerisi. Bağımlılık türündekiler için önce kullanıcı onayı al.

## Çıktı
- Wireframe dosyaları: `games/<slug>/docs/ui/`
- Güncellenen UI stil notları: `games/<slug>/docs/GDD.md`
- UI Theme ve görsel varlıkları: `games/<slug>/assets/art/ui/`
