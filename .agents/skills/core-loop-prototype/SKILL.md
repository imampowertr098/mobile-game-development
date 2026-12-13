---
name: core-loop-prototype
description: Bir oyun fikrinin gerçekten eğlenceli olup olmadığını test etmek için 1-3 gün içinde sıfır veya minimum bağımlılıkla gri kutu (greybox) prototip geliştirir. GDD onaylandıktan hemen sonra ilk oynanabilir sürümü çıkarmak için kullanılır.
---

# Çekirdek Döngü Prototipi

Güzel grafikler veya menüler sıkıcı bir oyunu kurtaramaz. Bu beceri, en hızlı şekilde yalnızca eğlenceyi test etmeyi hedefler.

## Ne zaman kullanılır
- `games/<slug>/docs/GDD.md` içindeki MVP ve core loop netleştiğinde.
- Bir fikrin oynanabilir durumda nasıl hissettirdiğini görmek gerektiğinde.

## Adımlar
1. `games/<slug>/docs/GDD.md` dosyasını oku; yalnızca **Çekirdek Döngü** ve **MVP** maddelerini hedef al.
2. `games/<slug>/src/` içinde seçilen motorla (ör. Godot 4 veya HTML5 Canvas) en sade proje iskeletini kur. Dış kütüphane veya eklenti ekleme; sadece motorun yerleşik düğümlerini ve basit geometrik şekilleri (kare, daire, çizgi) kullan.
3. Yalnızca şu 3 durumu kodla:
   - Açılışta doğrudan oynanış (veya tek "Dokun ve Başla" ekranı).
   - Çekirdek mekanik + skor / ilerleme göstergesi + adil kaybetme/kazanma koşulu.
   - Anında yeniden başlatma (Game Over -> tek dokunuşla yeni tur).
4. Mağaza, reklam, analitik, ayarlar menüsü, karmaşık sesler veya nihai sanat varlıkları **ekleme**.
5. Prototipi çalıştır ve en az 5 dakika bizzat oyna; ilk izlenimi `games/<slug>/docs/playtest-notes.md` dosyasına yaz.
6. Eğlence testi kararı ver:
   - Çekirdek his iyi değilse önce mekanik parametrelerini (hız, zamanlama, zorluk) değiştir.
   - 3 iterasyona rağmen bağlayıcı değilse kullanıcıya durumu raporla ve onay sonrası projeyi `archive/` altına taşı.

## Kontrol listesi
- [ ] Prototip 1–3 gün kapsamına sığacak kadar sade.
- [ ] Harici SDK veya ağır bağımlılık eklenmedi.
- [ ] Oyun açıldıktan 3 saniye sonra oynanabiliyor ve anında yeniden başlıyor.
- [ ] `games/<slug>/README.md` içinde nasıl çalıştırılacağı yazıldı.

## Yararlı GitHub Repoları
- [godotengine/godot](https://github.com/godotengine/godot) (★ 122k, MIT, Motor) — stüdyo varsayılanı
- [godotengine/godot-demo-projects](https://github.com/godotengine/godot-demo-projects) (★ 9.9k, MIT, Referans) — resmi 2D/mobil girdi örnekleri
- [kaplayjs/kaplay](https://github.com/kaplayjs/kaplay) (★ 1.9k, MIT, Bağımlılık) — en hızlı HTML5 prototip (Kaboom'un devamı)
- [phaserjs/phaser](https://github.com/phaserjs/phaser) (★ 41k, MIT, Bağımlılık) — HTML5 yolu için tam 2D oyun çerçevesi
- [liabru/matter-js](https://github.com/liabru/matter-js) (★ 19k, MIT, Bağımlılık) — yalnızca HTML5 2D fizik gerekirse (Godot'da gerekmez)

Tam liste ve lisans notları: `github-resource-catalog` becerisi. Bağımlılık türündekiler için önce kullanıcı onayı al.

## Çıktı
- Çalışan prototip kodu: `games/<slug>/src/`
- Güncellenen dosyalar: `games/<slug>/README.md`, `games/<slug>/docs/CHANGELOG.md`, `games/<slug>/docs/playtest-notes.md`
