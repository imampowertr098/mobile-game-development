---
name: aso-store-listing
description: Google Play ve App Store için oyun başlığı, kısa/uzun açıklama, anahtar kelimeler, ikon ve ekran görüntüsü planını hazırlayıp games/<slug>/store/listing.md dosyasına yazar. Yayın öncesi mağaza sayfası hazırlanırken veya ASO iyileştirmesi yapılırken kullanılır.
---

# Mağaza Listeleme ve ASO (App Store Optimization)

Basit bir oyunun mağazada dikkat çekmesi, ilk 2 saniyede "bu oyun nasıl oynanıyor" sorusunu görsel ve metinle yanıtlamasına bağlıdır.

## Ne zaman kullanılır
- Oyun yayın aşamasına yaklaştığında (`store-release` öncesinde).
- Mağaza dönüşüm oranını artırmak için başlık, açıklama veya görseller yenileneceğinde.

## Adımlar
1. `games/<slug>/docs/GDD.md` dosyasını okuyarak oyunun çekirdek fantezisini ve en güçlü kancasını çıkar.
2. `games/<slug>/store/listing.md` dosyasını şu başlıklarla doldur:
   - **Uygulama Adı (Title):** Akılda kalıcı oyun adı + gerekirse 1–2 kelimelik net tür ipucu (karakter sınırlarına uy: Play 30, iOS 30).
   - **Kısa Açıklama / Alt Başlık:** Oyuncuya doğrudan vaadi veren 1 cümle (Play 80 karakter / iOS alt başlık 30 karakter).
   - **Uzun Açıklama:** İlk 3 satırda özeti ver; ardından 3–5 maddelik kısa özellik listesi; anahtar kelimeleri doğal şekilde yerleştir, keyword stuffing yapma.
   - **Anahtar Kelimeler (iOS / Arama):** Tür, mekanik ve hedef duyguyu yansıtan 10–15 kelime/ifade.
3. Görsel varlık planını oluştur ve dosyaları kaydet:
   - **İkon (`games/<slug>/store/icons/`):** Küçük boyutta bile okunan, yüksek kontrastlı, yazısız veya tek sembollü ikon (512x512 / 1024x1024).
   - **Ekran Görüntüleri (`games/<slug>/store/screenshots/`):** İlk 3 görsel en kritik olanlar; her birinde gerçek oynanış ve en fazla 3–5 kelimelik büyük başlık.
   - **Öne Çıkan Görsel (Feature Graphic - 1024x500):** Google Play için temiz marka/oynanış görseli.
4. Gerekiyorsa Türkçe ve İngilizce mağaza metinlerini ayrı alt bölümler halinde hazırla.

## Kontrol listesi
- [ ] Mağaza başlığı ve kısa açıklama karakter sınırları içinde.
- [ ] Ekran görüntüleri gerçek oynanışı gösteriyor, yanıltıcı değil.
- [ ] İkon 48px küçüklükte bile net ayırt ediliyor.
- [ ] `games/<slug>/store/listing.md` dosyası güncel ve eksiksiz.

## Yararlı GitHub Repoları
- [facundoolano/google-play-scraper](https://github.com/facundoolano/google-play-scraper) (★ 3k, MIT, Araç) — rakip analizi, anahtar kelime ve yorum çekme (Node)
- [facundoolano/app-store-scraper](https://github.com/facundoolano/app-store-scraper) (★ 1.5k, MIT, Araç) — App Store karşılığı (son güncelleme 2025-07; çalıştığını kontrol et)
- [fastlane/fastlane](https://github.com/fastlane/fastlane) (★ 43k, MIT, Araç) — `frameit` ile çerçeveli ekran görüntüsü, `deliver`/`supply` ile metadata yükleme
- [penpot/penpot](https://github.com/penpot/penpot) (★ 63k, MPL-2.0, Araç) — ekran görüntüsü başlıkları ve feature graphic (1024x500) tasarımı

Tam liste ve lisans notları: `github-resource-catalog` becerisi. Bağımlılık türündekiler için önce kullanıcı onayı al.

## Çıktı
- Güncellenen dosya: `games/<slug>/store/listing.md`
- Hazırlanan varlık klasörleri: `games/<slug>/store/icons/`, `games/<slug>/store/screenshots/`
