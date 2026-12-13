---
name: new-game-setup
description: Yeni bir mobil oyun projesini games/_template şablonundan başlatır, GDD ve CHANGELOG dosyalarını hazırlar ve stüdyo yol haritasına ekler. Kullanıcı yeni bir oyun başlatmak veya fikir havuzundan bir fikri projeye dönüştürmek istediğinde kullanılır.
---

# Yeni Oyun Kurulumu

Bu beceri, her oyunun kendi kendine yeten ve standart bir klasör yapısında başlamasını sağlar.

## Ne zaman kullanılır
- Kullanıcı "yeni bir oyun başlatalım" dediğinde.
- `studio/ideas/ideas-backlog.md` içindeki bir fikir prototip aşamasına seçildiğinde.

## Adımlar
1. Oyun için küçük harfli, tireli (`kebab-case`) bir `slug` belirle (ör. `tap-tower`).
2. `games/<slug>/` klasörünün zaten var olmadığını kontrol et; varsa üzerine yazma, kullanıcıya sor.
3. `games/_template/` klasörünü tüm alt klasör ve dosyalarıyla `games/<slug>/` olarak kopyala (veya `.\tools\scripts\new-game.ps1 -Slug "<slug>" -Title "<Oyun Adı>"` betiğini çalıştır).
4. `games/<slug>/src/` içinde özellik odaklı (feature-driven) yapıyı koru: `autoload/` (yalnızca hafif tekil yöneticiler: `SaveManager`, `AudioManager`, `AdManager`), `features/` (oynanış mekanikleri) ve `ui/` (HUD, Duraklat, Game Over, Ayarlar).
5. `games/<slug>/localization/strings.csv` dosyasını aç ve oyuna özel EN/TR metin anahtarlarını hazırla.
6. `games/<slug>/README.md` dosyasını aç; oyun adını, başlangıç durumunu (`idea` veya `prototype`), seçilen motoru ve çalıştırma notlarını doğrula.
5. `games/<slug>/docs/GDD.md` dosyasındaki ilk başlıkları (oyun adı, tek cümlelik pitch, motor) doldur.
6. `games/<slug>/docs/CHANGELOG.md` dosyasına başlangıç tarihli ilk kaydı ekle.
7. `studio/roadmap.md` tablosuna yeni oyun için bir satır ekle (`Durum: idea` veya `prototype`).
8. Fikir `studio/ideas/ideas-backlog.md` dosyasından alındıysa oradaki durumunu "Projeye dönüştürüldü: `games/<slug>`" şeklinde işaretle.

## Kontrol listesi
- [ ] Klasör adı `kebab-case` formatında ve `games/` altında benzersiz.
- [ ] `games/<slug>/` içinde başka oyuna bağımlılık veya kopya kod yok.
- [ ] Ağır SDK veya ek paket kurulumu yapılmadı.
- [ ] `README.md`, `GDD.md`, `CHANGELOG.md` ve `studio/roadmap.md` güncel.

## Yararlı GitHub Repoları
- [godotengine/godot-demo-projects](https://github.com/godotengine/godot-demo-projects) (★ 9.9k, MIT, Referans) — benzer mekanik ve mobil girdi örnekleri bul
- [Calinou/awesome-godot](https://github.com/Calinou/awesome-godot) (★ 11k, CC-BY-4.0, Referans) — Godot eklenti/araç listesi
- [ellisonleao/magictools](https://github.com/ellisonleao/magictools) (★ 18k, MIT, Referans) — genel oyun geliştirme araç ve varlık listesi
- HTML5 yolu seçildiyse: [kaplayjs/kaplay](https://github.com/kaplayjs/kaplay) (★ 1.9k, MIT, Bağımlılık) veya [phaserjs/phaser](https://github.com/phaserjs/phaser) (★ 41k, MIT, Bağımlılık) + [ionic-team/capacitor](https://github.com/ionic-team/capacitor) (★ 17k, MIT, Bağımlılık)

Tam liste ve lisans notları: `github-resource-catalog` becerisi. Bağımlılık türündekiler için önce kullanıcı onayı al.

## Çıktı
- Oluşturulan proje klasörü: `games/<slug>/`
- Güncellenen dosyalar: `games/<slug>/README.md`, `games/<slug>/docs/GDD.md`, `games/<slug>/docs/CHANGELOG.md`, `studio/roadmap.md`
