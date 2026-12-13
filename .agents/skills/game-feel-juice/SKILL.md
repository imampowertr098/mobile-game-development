---
name: game-feel-juice
description: Basit bir mobil oyunun dokunma hissini, görsel geri bildirimini ve bağlayıcılığını artırmak için tween, ekran sarsıntısı, partikül, ses ve haptik (titreşim) cilası uygular. Prototip mekanik olarak eğlenceli bulunduktan sonra cila aşamasında kullanılır.
---

# Oyun Hissi ve Cila (Game Feel / Juice)

Basit bir oyunu "sıradan" olmaktan çıkarıp "bırakılamaz" yapan şey her dokunuşta verdiği net ve tatmin edici tepkidir.

## Ne zaman kullanılır
- Gri kutu prototip playtest'te eğlenceli bulunduğunda.
- Kontroller "kuru", tepkisiz veya skor artışları sönük hissettirdiğinde.

## Adımlar
1. `games/<slug>/docs/GDD.md` içindeki çekirdek eylemleri (dokunma, çarpışma, puan alma, combo, kaybetme) listele.
2. Her önemli eylem için ek paket kurmadan motorun yerleşik araçlarıyla şu katmanları değerlendir:
   - **Animasyon / Tween:** Buton basma ezilmesi (squash & stretch), skor sayacı büyümesi, kart/nesne yumuşak geçişleri (`ease_out`).
   - **Zamanlama (Hit-stop):** Kritik vuruş veya rekor kırılmasında 30–60 ms mikro duraklama.
   - **Kamera Tepkisi:** Çarpışma veya hatada kısa, kontrollü ve azalan ekran sarsıntısı (screen shake); aşırıya kaçma.
   - **Partiküller:** Puan toplama ve patlamalarda düşük sayıda (performans dostu) basit şekilli partikül patlaması.
   - **Ses Tasarımı:** Her eylem için kısa, keskin SFX; art arda combo'larda perde (pitch) yükselmesi.
   - **Haptik (Titreşim):** Mobilde yalnızca anlamlı anlarda (büyük başarı, çarpma) hafif titreşim; ayarlarda kapatılabilir olmalı.
3. Eklenen her efektin okunabilirliği bozmadığını ve 60 FPS hedefini düşürmediğini kontrol et.
4. Yapılan cila iyileştirmelerini `games/<slug>/docs/CHANGELOG.md` dosyasına kaydet.

## Kontrol listesi
- [ ] Oyuncunun her dokunuşuna 100 ms içinde görsel veya işitsel tepki veriliyor.
- [ ] Efektler oynanış alanını ve engelleri kapatmıyor.
- [ ] Combo veya artışlarda ses perdesi / görsel vurgu yükseliyor.
- [ ] Performans 60 FPS altında kalmıyor.

## Yararlı GitHub Repoları
Önce Godot yerleşikleri: `Tween`, `GPUParticles2D`/`CPUParticles2D`, `Input.vibrate_handheld()`.
- [ramokz/phantom-camera](https://github.com/ramokz/phantom-camera) (★ 3.7k, MIT, Bağımlılık - Godot eklentisi) — kamera takip, sarsıntı, geçiş
- [gdquest-demos/godot-shaders](https://github.com/gdquest-demos/godot-shaders) (★ 4.3k, Karma, Referans) — 2D/3D shader örnekleri (lisansı dosya bazında kontrol et)
- [chr15m/jsfxr](https://github.com/chr15m/jsfxr) (★ 0.5k, Unlicense, Araç) — tarayıcıda telifsiz retro SFX üretimi
- HTML5 yolu için: [tweenjs/tween.js](https://github.com/tweenjs/tween.js) (★ 10k, MIT, Bağımlılık), [greensock/GSAP](https://github.com/greensock/GSAP) (★ 32k, GSAP Standard License - ücretsiz/lisansı oku, Bağımlılık), [goldfire/howler.js](https://github.com/goldfire/howler.js) (★ 25k, MIT, Bağımlılık)

Tam liste ve lisans notları: `github-resource-catalog` becerisi. Bağımlılık türündekiler için önce kullanıcı onayı al.

## Çıktı
- Güncellenen oyun kaynak dosyaları ve varlıkları: `games/<slug>/src/`, `games/<slug>/assets/`
- Güncellenen kayıt: `games/<slug>/docs/CHANGELOG.md`
