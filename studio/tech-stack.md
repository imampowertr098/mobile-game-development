# Teknoloji Politikası (`tech-stack.md`)

Stüdyo **hafiflik ve düşük bağımlılık** ilkesini benimser. Motor veya araç seçimi **değiştirilebilir** olup her oyun için `games/<slug>/docs/GDD.md` içinde belirlenir.

## 1. Varsayılan Öneri: Godot 4 (GDScript)
- **Neden:** Ücretsiz, açık kaynak, düşük disk/RAM tüketimi, hızlı açılış, yerleşik 2D/3D fizik ve animasyon (Tween) araçları, temiz Android (`.aab`/`.apk`) ve iOS export desteği.
- **Bağımlılık Kuralı:** Mümkün olan her şey Godot'nun yerleşik düğümleriyle çözülür; harici eklenti gerekmedikçe kurulmaz.

## 2. Alternatif (Çok Hafif / Web Tabanlı): HTML5 Canvas / TypeScript + Capacitor
- **Ne Zaman:** Motor kurulumu bile gerektirmeyecek kadar sade 2D bulmaca, kelime veya minimalist arcade oyunlar için.
- **Avantaj:** Anında tarayıcıda test, çok küçük çekirdek kod.
- **Kural:** Ağır JS framework'leri (React, Redux vb.) oyun döngüsüne sokulmaz; saf Canvas + minimal DOM UI tercih edilir.

## 3. Ağır Motorlar (Unity, Unreal vb.)
- Yalnızca projenin gerçekten ihtiyaç duyduğu somut, belgelenmiş bir gerekçe (ör. belirli bir 3D pipeline veya özel SDK zorunluluğu) varsa tercih edilir.

## 4. SDK ve Paket Sınırları
- **Reklam:** En fazla 1 reklam SDK'sı (ör. AdMob), yalnızca `monetization-design` planı onaylandıktan sonra eklenir.
- **Analitik:** En fazla 1 hafif analitik veya mağaza yerleşik metrikleri; gereksiz izleme kütüphanesi eklenmez.
- **Onay Kuralı:** Projeye herhangi bir yeni dış paket/eklenti eklemeden önce kullanıcı onayı alınır.
