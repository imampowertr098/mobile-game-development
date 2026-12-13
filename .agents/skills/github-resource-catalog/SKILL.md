---
name: github-resource-catalog
description: Mobil oyun ve uygulama geliştirmede stüdyonun kullanabileceği, yüksek yıldızlı ve aktif bakımı olan GitHub repolarının seçilmiş kataloğu (motorlar, tween/ses, sanat araçları, mobil UI/UX tasarım (ikon, font, renk, wireframe), optimizasyon, reklam/IAP entegrasyonları, yayın otomasyonu, ASO, test). Bir iş için hazır araç, kütüphane veya örnek proje aranırken ve yeni bağımlılık önermeden önce kullanılır.
---

# GitHub Kaynak Kataloğu

Son doğrulama: **2026-12-13** (GitHub API, yıldız sayıları yuvarlanmıştır).  
Seçim ölçütü: genelde ≥1k yıldız (resmi veya tek seçenek olan entegrasyonlar istisna), son 12 ayda güncellenmiş, arşivlenmemiş, hafif.  
*Not:* GitHub genel olarak indirme sayısını sunmadığı için popülerlik ve güvenilirlik ölçütü olarak yıldız sayısı + aktif bakım + lisans alınmıştır.

## Kullanım kuralları

1. **Tür etiketleri:**
   - **Araç:** Yalnızca geliştirici makinesinde çalışır, oyunun içine girmez.
   - **Referans:** Okunur, örnek veya fikir alınır.
   - **Varlık:** Oyuna giren görsel/font/ikon dosyası → lisans ve atıf şartı GDD'ye yazılır.
   - **Bağımlılık:** Oyunun içine girer → `AGENTS.md` gereği kurulum/ekleme öncesi **kullanıcı onayı şarttır**.
2. **Lisans:** MIT / Apache-2.0 / BSD / Unlicense serbesttir. GPL / AGPL lisanslı projeler **yalnızca araç** olarak kullanılır, kodu oyuna kopyalanmaz. Özel lisanslılar Not sütununda belirtilmiştir.
3. **Yerleşik önceliği:** Önce motorun kendi yerleşik özellikleri kullanılır; dış repo yalnızca gerçek bir ihtiyaç varsa eklenir.
4. **Katalog güncelleme yöntemi:** `Invoke-RestMethod https://api.github.com/repos/<owner>/<repo>` ile `stargazers_count`, `license`, `pushed_at` ve `archived` alanlarını kontrol et; arşivlenen veya 12+ aydır güncellenmeyenleri çıkarıp doğrulama tarihini güncelle.

---

## 1. Motorlar ve çerçeveler

| Repo | ★ | Lisans | Tür | Ne için / Not |
| :--- | :--- | :--- | :--- | :--- |
| [godotengine/godot](https://github.com/godotengine/godot) | 122k | MIT | Motor | Stüdyo varsayılanı |
| [godotengine/godot-demo-projects](https://github.com/godotengine/godot-demo-projects) | 9.9k | MIT | Referans | Resmi örnekler: mobil girdi, 2D fizik, UI |
| [Maaack/Godot-Game-Template](https://github.com/Maaack/Godot-Game-Template) | 1.8k | MIT | Referans | Hazır ana menü, ayarlar, duraklatma, credits ve sahne yükleyici şablonu |
| [crystal-bit/godot-game-template](https://github.com/crystal-bit/godot-game-template) | 1k | MIT | Referans | Genel Godot proje yapısı ve düzen referansı |
| [Calinou/awesome-godot](https://github.com/Calinou/awesome-godot) | 11k | CC-BY-4.0 | Referans | Godot eklenti/araç listesi |
| [phaserjs/phaser](https://github.com/phaserjs/phaser) | 41k | MIT | Bağımlılık | HTML5 yolu için tam 2D oyun çerçevesi |
| [pixijs/pixijs](https://github.com/pixijs/pixijs) | 49k | MIT | Bağımlılık | Yalnızca hızlı 2D render; oyun mantığı sende |
| [kaplayjs/kaplay](https://github.com/kaplayjs/kaplay) | 1.9k | MIT | Bağımlılık | En hızlı HTML5 prototip (Kaboom'un devamı) |
| [excaliburjs/Excalibur](https://github.com/excaliburjs/Excalibur) | 2.4k | BSD-2-Clause | Bağımlılık | TypeScript odaklı 2D motor |
| [ionic-team/capacitor](https://github.com/ionic-team/capacitor) | 17k | MIT | Bağımlılık | HTML5 oyunu Android/iOS'a paketleme |
| [defold/defold](https://github.com/defold/defold) | 6.5k | Defold License | Motor (alternatif) | Çok küçük build boyutu, mobil odaklı Lua motoru |
| [libgdx/libgdx](https://github.com/libgdx/libgdx) | 26k | Apache-2.0 | Motor (alternatif) | Java/Kotlin |
| [flame-engine/flame](https://github.com/flame-engine/flame) | 11k | MIT | Motor (alternatif) | Flutter tabanlı |

Alternatif motorlar yalnızca GDD'de gerekçe yazılarak seçilir.

---

## 2. Fizik, tween, ses ve oyun hissi

| Repo | ★ | Lisans | Tür | Ne için / Not |
| :--- | :--- | :--- | :--- | :--- |
| [liabru/matter-js](https://github.com/liabru/matter-js) | 19k | MIT | Bağımlılık | HTML5 2D fizik (Godot'da gerekmez) |
| [tweenjs/tween.js](https://github.com/tweenjs/tween.js) | 10k | MIT | Bağımlılık | Hafif tween (HTML5) |
| [greensock/GSAP](https://github.com/greensock/GSAP) | 32k | GSAP Standard License (ücretsiz) | Bağımlılık | Güçlü animasyon; lisans metnini oku |
| [goldfire/howler.js](https://github.com/goldfire/howler.js) | 25k | MIT | Bağımlılık | HTML5 ses; mobil ses kilidi çözümü |
| [chr15m/jsfxr](https://github.com/chr15m/jsfxr) | 0.5k | Unlicense | Araç | Tarayıcıda telifsiz retro SFX üretimi |
| [ramokz/phantom-camera](https://github.com/ramokz/phantom-camera) | 3.7k | MIT | Bağımlılık (Godot eklentisi) | Kamera takip, sarsıntı, geçiş |
| [gdquest-demos/godot-shaders](https://github.com/gdquest-demos/godot-shaders) | 4.3k | Karma (dosya bazında kontrol et) | Referans | 2D/3D shader örnekleri |

---

## 3. Sanat ve seviye araçları

| Repo | ★ | Lisans | Tür | Ne için / Not |
| :--- | :--- | :--- | :--- | :--- |
| [Orama-Interactive/Pixelorama](https://github.com/Orama-Interactive/Pixelorama) | 11k | MIT | Araç | Ücretsiz piksel sanat/animasyon editörü |
| [aseprite/aseprite](https://github.com/aseprite/aseprite) | 42k | EULA (ücretli) | Araç | Sektör standardı; kaynağı açık ama ücretsiz değil |
| [LibreSprite/LibreSprite](https://github.com/LibreSprite/LibreSprite) | 9k | GPL-2.0 | Araç | Aseprite'ın ücretsiz çatalı |
| [mapeditor/tiled](https://github.com/mapeditor/tiled) | 13k | GPL-2.0 (editör) | Araç | Tile seviye editörü; ürettiğin haritalar serbest |
| [deepnight/ldtk](https://github.com/deepnight/ldtk) | 5.2k | MIT | Araç | Modern 2D seviye editörü |
| [odrick/free-tex-packer](https://github.com/odrick/free-tex-packer) | 1.3k | MIT | Araç | Sprite atlas (draw call azaltma) |

---

## 4. Optimizasyon ve paket boyutu

| Repo | ★ | Lisans | Tür | Ne için / Not |
| :--- | :--- | :--- | :--- | :--- |
| [GoogleChromeLabs/squoosh](https://github.com/GoogleChromeLabs/squoosh) | 26k | Apache-2.0 | Araç | Görsel sıkıştırma (WebP/AVIF/PNG) |
| [kornelski/pngquant](https://github.com/kornelski/pngquant) | 5.8k | GPL-3.0 | Araç | Kayıplı PNG sıkıştırma |
| [oxipng/oxipng](https://github.com/oxipng/oxipng) | 4.4k | MIT | Araç | Kayıpsız PNG optimizasyonu |
| [google/bundletool](https://github.com/google/bundletool) | 4.1k | Apache-2.0 | Araç | AAB → cihaz başı indirme boyutu (`bundletool get-size total`) |

---

## 5. Monetizasyon ve platform servisleri

Resmi/tek seçenek oldukları için düşük yıldız kabul edildi.

| Repo | ★ | Lisans | Tür | Ne için / Not |
| :--- | :--- | :--- | :--- | :--- |
| [poingstudios/godot-admob-plugin](https://github.com/poingstudios/godot-admob-plugin) | 660 | MIT | Bağımlılık | Godot AdMob (Android/iOS) |
| [godot-sdk-integrations/godot-google-play-billing](https://github.com/godot-sdk-integrations/godot-google-play-billing) | 272 | MIT | Bağımlılık | Resmi Google Play IAP |
| [godot-sdk-integrations/godot-ios-plugins](https://github.com/godot-sdk-integrations/godot-ios-plugins) | 199 | MIT | Bağımlılık | Resmi iOS: In-App Store, Game Center |
| [godot-sdk-integrations/godot-play-game-services](https://github.com/godot-sdk-integrations/godot-play-game-services) | 285 | MIT | Bağımlılık | Liderlik tablosu, başarımlar |
| [capacitor-community/admob](https://github.com/capacitor-community/admob) | 304 | MIT | Bağımlılık | HTML5+Capacitor yolu için AdMob |

---

## 6. Yayın, CI ve otomasyon

| Repo | ★ | Lisans | Tür | Ne için / Not |
| :--- | :--- | :--- | :--- | :--- |
| [fastlane/fastlane](https://github.com/fastlane/fastlane) | 43k | MIT | Araç | Build, imzalama, metadata/ekran görüntüsü yükleme (`supply`/`deliver`), `frameit` |
| [abarichello/godot-ci](https://github.com/abarichello/godot-ci) | 1.2k | MIT | Araç | Godot export için Docker + GitHub Actions şablonu |
| [firebelley/godot-export](https://github.com/firebelley/godot-export) | 656 | MIT | Araç | GitHub Actions ile otomatik Godot export |

---

## 7. ASO, yasal ve yayın sonrası

| Repo | ★ | Lisans | Tür | Ne için / Not |
| :--- | :--- | :--- | :--- | :--- |
| [facundoolano/google-play-scraper](https://github.com/facundoolano/google-play-scraper) | 3k | MIT | Araç | Rakip analizi, anahtar kelime, yorum çekme (Node) |
| [facundoolano/app-store-scraper](https://github.com/facundoolano/app-store-scraper) | 1.5k | MIT | Araç | App Store karşılığı (son güncelleme 2025-07; çalıştığını kontrol et) |
| [nisrulz/app-privacy-policy-generator](https://github.com/nisrulz/app-privacy-policy-generator) | 5k | AGPL-3.0 | Araç | Gizlilik politikası/şart üretici; yalnızca çıktısını kullan |
| [getsentry/sentry-godot](https://github.com/getsentry/sentry-godot) | 263 | MIT | Bağımlılık | Resmi Sentry crash raporlama (Godot) |

---

## 8. Test

| Repo | ★ | Lisans | Tür | Ne için / Not |
| :--- | :--- | :--- | :--- | :--- |
| [bitwes/Gut](https://github.com/bitwes/Gut) | 2.8k | MIT | Araç (geliştirme) | Godot birim testi |
| [godot-gdunit-labs/gdUnit4](https://github.com/godot-gdunit-labs/gdUnit4) | 1.3k | MIT | Araç (geliştirme) | Godot birim + sahne testleri |

---

## 9. Genel kaynak listeleri

| Repo | ★ | Lisans | Tür | Ne için / Not |
| :--- | :--- | :--- | :--- | :--- |
| [ellisonleao/magictools](https://github.com/ellisonleao/magictools) | 18k | MIT | Referans | Oyun geliştirme kaynak listesi (asset, ses, araç) |
| [Calinou/awesome-gamedev](https://github.com/Calinou/awesome-gamedev) | 3.3k | CC-BY-SA-4.0 | Referans | Ücretsiz/açık kaynak gamedev araçları |

---

## 10. Mobil UI/UX tasarım

### 10.1 Tasarım ve wireframe araçları

| Repo | ★ | Lisans | Tür | Ne için / Not |
| :--- | :--- | :--- | :--- | :--- |
| [excalidraw/excalidraw](https://github.com/excalidraw/excalidraw) | 137k | MIT | Araç | Hızlı wireframe ve ekran akışı çizimi |
| [penpot/penpot](https://github.com/penpot/penpot) | 63k | MPL-2.0 | Araç | Açık kaynak Figma alternatifi; UI mockup, mağaza görseli |
| [GraphiteEditor/Graphite](https://github.com/GraphiteEditor/Graphite) | 28k | Apache-2.0 | Araç | Vektör/raster editör (aktif geliştirmede, alpha) |
| [KDE/krita](https://github.com/KDE/krita) | 11k | GPL-3.0 | Araç | Dijital boyama; arka plan, ikon, illüstrasyon |
| [evolus/pencil](https://github.com/evolus/pencil) | 9.9k | GPL-2.0 | Araç | Mobil şablonlu (stencil) mockup aracı |

### 10.2 İkon setleri

| Repo | ★ | Lisans | Tür | Ne için / Not |
| :--- | :--- | :--- | :--- | :--- |
| [google/material-design-icons](https://github.com/google/material-design-icons) | 54k | Apache-2.0 | Varlık | Kapsamlı sistem ikonları |
| [lucide-icons/lucide](https://github.com/lucide-icons/lucide) | 26k | ISC | Varlık | Temiz çizgi ikonlar (Feather'ın aktif devamı) |
| [tabler/tabler-icons](https://github.com/tabler/tabler-icons) | 23k | MIT | Varlık | 5000+ tutarlı çizgi ikon |
| [ionic-team/ionicons](https://github.com/ionic-team/ionicons) | 18k | MIT | Varlık | iOS/Android stili ikonlar |
| [Remix-Design/RemixIcon](https://github.com/Remix-Design/RemixIcon) | 8.5k | Remix Icon License | Varlık | Ürün içinde serbest; ikon paketi olarak satılamaz |
| [game-icons/icons](https://github.com/game-icons/icons) | 1.4k | CC BY 3.0 | Varlık | 4000+ oyun ikonu (kılıç, kalkan, iksir…); atıf zorunlu; oyun odaklı tek kapsamlı kaynak olduğu için düşük yıldız kabul |
| [iconify/iconify](https://github.com/iconify/iconify) | 6.4k | MIT | Araç | 200k+ ikonu tek yerden arama; her setin lisansı ayrı |

### 10.3 Font ve emoji

| Repo | ★ | Lisans | Tür | Ne için / Not |
| :--- | :--- | :--- | :--- | :--- |
| [google/fonts](https://github.com/google/fonts) | 21k | Font başına (çoğu OFL-1.1) | Varlık | Ticari kullanıma açık fontlar (Inter dahil) |
| [twitter/twemoji](https://github.com/twitter/twemoji) | 18k | Kod MIT / grafik CC-BY-4.0 | Varlık | Emoji grafikleri; atıf gerekir |
| [microsoft/fluentui-emoji](https://github.com/microsoft/fluentui-emoji) | 10k | MIT | Varlık | Renkli/3D emoji seti |
| [googlefonts/noto-emoji](https://github.com/googlefonts/noto-emoji) | 5.2k | OFL-1.1 / Apache-2.0 | Varlık | Noto emoji fontu ve görselleri |

### 10.4 Renk, erişilebilirlik ve optimizasyon

| Repo | ★ | Lisans | Tür | Ne için / Not |
| :--- | :--- | :--- | :--- | :--- |
| [gka/chroma.js](https://github.com/gka/chroma.js) | 11k | BSD-3-Clause | Araç | Palet üretme, kontrast hesaplama |
| [material-foundation/material-color-utilities](https://github.com/material-foundation/material-color-utilities) | 2.3k | Apache-2.0 | Araç | Tek renkten uyumlu palet (Material You algoritması) |
| [svg/svgo](https://github.com/svg/svgo) | 23k | MIT | Araç | SVG ikon optimizasyonu |

### 10.5 UI animasyon

| Repo | ★ | Lisans | Tür | Ne için / Not |
| :--- | :--- | :--- | :--- | :--- |
| [airbnb/lottie-android](https://github.com/airbnb/lottie-android) | 36k | Apache-2.0 | Bağımlılık | Native Android uygulama yolu için Lottie animasyonları |
| [LottieFiles/dotlottie-web](https://github.com/LottieFiles/dotlottie-web) | 978 | MIT | Bağımlılık | Resmi Lottie web oynatıcısı (HTML5 yolu); resmi olduğu için düşük yıldız kabul |

Godot'da UI animasyonu için önce yerleşik `Tween` ve `AnimationPlayer`.

### 10.6 Rehber ve listeler

| Repo | ★ | Lisans | Tür | Ne için / Not |
| :--- | :--- | :--- | :--- | :--- |
| [bradtraversy/design-resources-for-developers](https://github.com/bradtraversy/design-resources-for-developers) | 68k | MIT | Referans | Geniş tasarım kaynak listesi (renk, font, ikon, mockup) |
| [alexpate/awesome-design-systems](https://github.com/alexpate/awesome-design-systems) | 27k | Unlicense | Referans | Tasarım sistemi örnekleri |
| [godotengine/godot-docs](https://github.com/godotengine/godot-docs) | 6k | CC-BY-3.0 (doküman) | Referans | "Multiple resolutions" ve GUI/Theme sayfaları |

---

## 11. Mağaza uyumluluk, red önleme ve güvenlik denetimi

Google Play ve App Store incelemesinden geçmek, politika/gizlilik ihlallerini önlemek ve yayın sonrası güncellemelerde istenmeyen izin/SDK sızıntılarını yakalamak için kullanılan denetim araçları.

| Repo | ★ | Lisans | Tür | Ne için / Not |
| :--- | :--- | :--- | :--- | :--- |
| [mjmirza/app-store-compliance](https://github.com/mjmirza/app-store-compliance) | 12k | Depodaki lisansı kontrol et | Referans / Araç | 128 App Store & Google Play red kalıbı, Privacy Manifest, Data Safety, yasal son tarihler (COPPA/DSA/yaş yasaları) |
| [RevylAI/greenlight](https://github.com/RevylAI/greenlight) | 2.5k | MIT | Araç | Çevrimdışı pre-submission tarayıcı: kod, Privacy Manifest, AndroidManifest, IPA/APK/AAB denetimi |
| [fastlane/fastlane](https://github.com/fastlane/fastlane) | 43k | MIT | Araç | `fastlane precheck` ile gönderim öncesi App Store metadata red kontrolü (kırık URL, yasaklı ifade vb.) |
| [MobSF/Mobile-Security-Framework-MobSF](https://github.com/MobSF/Mobile-Security-Framework-MobSF) | 23k | GPL-3.0 | Araç | Android/iOS kapsamlı statik & dinamik güvenlik, izin, manifest ve tracker denetimi (yalnızca araç) |
| [skylot/jadx](https://github.com/skylot/jadx) | 52k | Apache-2.0 | Araç | Son APK/AAB içindeki izinleri, manifest'i ve gömülü SDK'ları doğrulama |
| [iBotPeaches/Apktool](https://github.com/iBotPeaches/Apktool) | 28k | Apache-2.0 | Araç | APK manifest ve paket kaynaklarını inceleme |
| [JakeWharton/diffuse](https://github.com/JakeWharton/diffuse) | 2.2k | Apache-2.0 | Araç | İki sürüm arası APK/AAB fark raporu (güncellemelerde istenmeyen yeni izin veya boyut artışı yakalama) |
| [Exodus-Privacy/exodus](https://github.com/Exodus-Privacy/exodus) | 831 | AGPL-3.0 | Araç | Android APK içindeki 3. parti tracker denetimi (Google Play Data Safety uyumu; yalnızca araç) |
| [MobSF/mobsfscan](https://github.com/MobSF/mobsfscan) | 815 | LGPL-3.0 | Araç | CI hattında hafif Android/iOS statik güvenlik taraması (yalnızca araç) |
| [safaiyeh/app-store-review-skill](https://github.com/safaiyeh/app-store-review-skill) | 528 | MIT | Referans | Kod tabanını Apple App Review Guidelines'a göre doğrulayan ajan becerisi |

---

## Bilerek dışarıda bırakılanlar

- **Kavex/GameDev-Resources:** Arşivlendi.
- **tauri-apps/tauri:** Uygulama/masaüstü odaklı, mobil oyun için gereksiz.
- **dialogic / beehave / limboai:** Basit ve bağlayıcı oyun kapsamı için fazla karmaşık.
- **love2d/love:** Mobil export desteği zayıf.
- **goabstract/Awesome-Design-Tools:** 42k yıldız ama 2024-07'den beri güncellenmiyor.
- **feathericons/feather:** 2025-03'ten beri güncellenmiyor; aktif devamı Lucide.
- **airbnb/lottie-web:** 2025-09'dan beri güncellenmiyor; dotlottie-web tercih edildi.
- **tldraw/tldraw:** SDK ticari kullanımda lisans gerektiriyor; Excalidraw yeterli.
- **rsms/inter:** Inter zaten `google/fonts` içinde.
- **NES.css / 98.css / marvelapp/devices.css / akiraux/Akira:** Web odaklı, eski veya tamamlanmamış.
- **zhichengfalv/Solve-App-Store-Review-Problem / linkedin/qark / Wooder/ios_17_required_reason_api_scanner / stelabouras/privacy-manifest:** 2019–2024'ten beri güncellenmiyor; güncel karşılık olarak `RevylAI/greenlight` ve `mjmirza/app-store-compliance` eklendi.
