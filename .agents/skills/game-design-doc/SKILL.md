---
name: game-design-doc
description: Basit ama bağlayıcı mobil oyunlar için kısa, net ve uygulanabilir bir Oyun Tasarım Belgesi (GDD) yazar veya günceller. Tek cümlelik pitch, çekirdek döngü, 3 saniye/30 saniye/3 dakika kancaları ve MVP kapsamını netleştirmek gerektiğinde kullanılır.
---

# Oyun Tasarım Belgesi (GDD)

Stüdyonun amacı devasa dokümanlar yazmak değil, geliştirme sırasında kararları netleştiren canlı ve kısa bir referans oluşturmaktır.

## Ne zaman kullanılır
- Yeni oyun kurulumunun hemen ardından (`new-game-setup` sonrası).
- Prototip veya playtest sonrası mekanikler değiştiğinde.
- Projeye yeni bir özellik eklenmek istendiğinde (önce kapsam kontrolü için).

## Adımlar
1. `studio/design-principles.md` dosyasını gözden geçirerek stüdyo kısıtlarını hatırla.
2. `games/<slug>/docs/GDD.md` dosyasını aç ve şu bölümleri eksiksiz ama öz şekilde doldur:
   - **Tek Cümlelik Pitch:** Oyunu teknik terim olmadan, herkesin anlayacağı bir cümleyle anlat.
   - **Çekirdek Döngü (Core Loop):** Oyuncu ne yapar -> ne kazanır/ilerler -> neden tekrar dener?
   - **Bağlayıcılık Kancaları:**
     - *3 Saniye:* İlk ekranda oyuncu ne görüp neye dokunur? (Tutorial olmadan anlaşılmalı.)
     - *30 Saniye:* İlk tatmin anı ve risk-ödül gerilimi nerede doğar?
     - *3 Dakika:* Tur bitince "bir tur daha" dedirten hedef veya rekor hissi nedir?
   - **Kontroller:** Varsayılan dikey ekran ve tek başparmak kuralına nasıl uyuyor?
   - **İlerleme ve Zorluk Eğrisi:** Başarısızlık adil mi, yeniden başlama tek dokunuş mu?
   - **Kapsam (MVP vs Sonra):** İlk oynanabilir sürümde olacaklar (en fazla 3–5 madde) ve bilinçli olarak ertelenen özellikler.
   - **Motor ve Teknik Not:** Hangi hafif motor seçildi (varsayılan Godot 4 veya HTML5+Capacitor) ve neden yeterli?
3. Belgede "olsa güzel olur" cinsinden ağır sistemler (çoklu karakter ağacı, karmaşık envanter, sunucu gereksinimi) varsa "Sonra" listesine taşı.

## Kontrol listesi
- [ ] Oyun 3 saniyede anlatılabiliyor mu?
- [ ] Çekirdek döngü tek başparmakla ve internetsiz çalışıyor mu?
- [ ] MVP kapsamı 1–3 günde prototiplenebilecek kadar küçük mü?
- [ ] Kapsam dışı özellikler "Sonra" bölümüne ayrıldı mı?

## Yararlı GitHub Repoları
- [ellisonleao/magictools](https://github.com/ellisonleao/magictools) (★ 18k, MIT, Referans) — oyun geliştirme kaynak listesi
- [Calinou/awesome-gamedev](https://github.com/Calinou/awesome-gamedev) (★ 3.3k, CC-BY-SA-4.0, Referans) — ücretsiz/açık kaynak gamedev araçları
- [godotengine/godot-demo-projects](https://github.com/godotengine/godot-demo-projects) (★ 9.9k, MIT, Referans) — mekanik ve kontrol referansı

Tam liste ve lisans notları: `github-resource-catalog` becerisi. Bağımlılık türündekiler için önce kullanıcı onayı al.

## Çıktı
- Güncellenen dosya: `games/<slug>/docs/GDD.md`
