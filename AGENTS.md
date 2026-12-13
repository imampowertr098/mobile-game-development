# Mobile Game Development — Ajan Rehberi (`AGENTS.md`)

Bu depo, **basit ama bağlayıcı** mobil oyunlar geliştiren ve yayınlayan bağımsız bir mobil oyun stüdyosunun ana çalışma alanıdır. Stüdyoda çalışan tüm yapay zekâ ajanları göreve başlamadan önce bu dosyayı okumalı ve buradaki kurallara uymalıdır.

---

## 1. Stüdyo Kimliği ve Felsefe

- **Odak:** Öğrenmesi 3 saniye süren, "bir tur daha" hissi veren, tek elle/kolayca oynanabilen mobil oyunlar.
- **Kapsam:** Küçük ve net tutulan projeler, hızlı prototipleme, erken playtest ve acımasız eleme (eğlenceli değilse arşive kaldır).
- **Hafiflik:** Ağır bağımlılıklar, şişkin SDK'lar ve gereksiz soyutlamalar yasaktır. Her araç ve kütüphane performans ve paket boyutuna olan maliyetiyle haklı çıkarılmalıdır.

---

## 2. Klasör Haritası

| Klasör / Dosya | Amaç |
| :--- | :--- |
| `AGENTS.md` | Ajanların uyması gereken ana kurallar, iş akışı ve teknik standartlar. |
| `README.md` | Stüdyo çalışma alanının insanlar için kısa özeti ve klasör haritası. |
| `.gitignore` | Build çıktıları, imzalama anahtarları, motor önbellekleri ve gizli dosyaları dışlar. |
| `.agents/skills/` | Stüdyo iş akışına özel Antigravity ajan becerileri (`SKILL.md`). |
| `games/` | Tüm oyun projeleri (`games/<slug>/` altında kendi kendine yeten klasörler). |
| `games/_template/` | Yeni bir oyun başlatılırken kopyalanan standart proje şablonu. |
| `studio/` | Stüdyo vizyonu, tasarım ilkeleri, teknoloji politikası, yol haritası ve fikir havuzu. |
| `shared/` | 2 veya daha fazla oyunda ortak kullanılan küçük kod modülleri ve lisanslı asset'ler. |
| `marketing/` | Stüdyo marka kimliği, basın kiti ve sosyal medya varlıkları. |
| `legal/` | Gizlilik politikası ve kullanım şartları şablonları. |
| `tools/scripts/` | Tekrarlayan işleri kolaylaştıran yardımcı betikler (ör. `new-game.ps1`). |
| `.github/workflows/` | Gizli anahtar ve beceri şeması doğrulayan hafif CI iş akışları. |
| `archive/` | İptal edilen veya beklemeye alınan prototiplerin taşındığı arşiv klasörü. |

---

## 3. Uçtan Uca İş Akışı ve Beceriler

Her oyun projesi aşağıdaki aşamalardan geçer. İlgili aşamaya geldiğinde karşısındaki `.agents/skills/<beceri>/SKILL.md` dosyasını oku ve uygula:

1. **Fikir Havuzu (`studio/ideas/ideas-backlog.md`):** Fikirleri kaydet, puanla ve en güçlü çekirdek döngüyü (core loop) seç.
2. **Yeni Oyun Kurulumu (`new-game-setup`):** `games/_template/` klasörünü `games/<slug>/` olarak kopyala, `GDD.md` ve `studio/roadmap.md` kayıtlarını aç.
3. **Oyun Tasarım Belgesi (`game-design-doc`):** Tek cümlelik pitch, core loop, 3 sn / 30 sn / 3 dk kancaları, kontroller ve MVP kapsamını netleştir.
4. **Çekirdek Prototip (`core-loop-prototype`):** 1–3 gün içinde gri kutu (greybox) prototip çıkar. Eğlenceli değilse `archive/` altına taşı.
5. **Playtest ve Geri Bildirim (`playtest-feedback`):** Gerçek cihazda test et, gözlemleri `docs/playtest-notes.md`'ye kaydet ve devam/revizyon/iptal kararı ver.
6. **Arayüz, Oyun Hissi ve Performans Cilası (`mobile-ui-design`, `game-feel-juice`, `mobile-performance`):** HUD ve menüleri başparmak bölgesi, güvenli alan ve okunabilirlik kurallarına göre tasarla; tween, ekran sarsıntısı, partikül, ses ve haptik ekle; 60 FPS ve <50 MB bütçesini doğrula.
7. **Monetizasyon Tasarımı (`monetization-design`):** Banner, geçiş (interstitial) ve ödüllü (rewarded) reklam yerleşimleri ile isteğe bağlı reklam kaldırma (No-Ads) IAP planını mağaza politikalarına uygun şekilde kur.
8. **Mağaza Listeleme ve Yayın (`aso-store-listing`, `store-release`):** Mağaza metinlerini, görselleri, imzalama ve gizlilik kontrollerini tamamlayıp iç testten yayına çık.
9. **Yayın Sonrası Analiz (`post-launch-analytics`):** D1/D7/D30 tutma (retention), oturum süresi ve ARPDAU metriklerine göre küçük güncellemeler planla.

---

## 4. Zorunlu Çalışma Kuralları

1. **İzolasyon:** Bir oyun üzerinde çalışırken yalnızca `games/<slug>/` içinde değişiklik yap; başka bir oyunun klasörüne dokunma.
2. **Paylaşılan Kod Kuralı:** Ortak kod veya asset'leri erken soyutlama. Bir modül yalnızca **2 veya daha fazla oyunda** gerçekten kullanıldığında `shared/` altına taşınır.
3. **Bağımlılık Disiplini:** Yeni bir kütüphane, eklenti veya SDK eklemeden önce **mutlaka kullanıcıya sor ve onay al**. Önce oyun motorunun yerleşik (built-in) özelliklerini kullan. Bir oyunda en fazla 1 reklam SDK'sı ve 1 analitik SDK'sı bulunabilir. Dış repo/araç önerileri önce `github-resource-catalog` becerisindeki doğrulanmış listeden seçilir.
4. **Dil ve İsimlendirme Standardı:**
   - Kod içindeki tüm dosya, klasör, sınıf, fonksiyon ve değişken adları **İngilizce** yazılır.
   - Dokümantasyon, yorumlar (gerektiğinde), GDD, yol haritası ve ajan becerileri **Türkçe** yazılır.
   - Oyun ve beceri klasör adları `kebab-case` olmalıdır (ör. `tap-tower`, `stack-bounce`).
5. **Güvenlik ve Gizli Bilgiler:** API anahtarları, imzalama dosyaları (`*.keystore`, `*.jks`), şifreler ve `.env` dosyaları asla metin dosyalarına yazılmaz veya depoya eklenmez.
6. **İzlenebilirlik:** Anlamlı her ilerlemede ilgili oyunun `games/<slug>/docs/CHANGELOG.md` dosyası ve stüdyo düzeyindeki `studio/roadmap.md` tablosu güncellenir.
7. **Kapsam Koruması (Scope Guard):** Yeni bir özellik fikri gelirse doğrudan kodlama. Önce oyunun `docs/GDD.md` dosyasındaki "Kapsam" bölümünü güncelle; MVP'de olmayan her şeyi "Sonra / Post-Launch" listesine yaz.
8. **Lisans Hijyeni:** `shared/` veya `games/<slug>/assets/` altına kaynağı ve ticari kullanım lisansı belirsiz hiçbir görsel, ses veya font koyma.

---

## 5. Mobil Kısıtlar ve Hedef Bütçeler

Aksi `GDD.md` içinde açıkça belirtilmedikçe tüm oyunlar şu varsayılan hedeflere uymalıdır:

- **Ekran Yönü:** Varsayılan **dikey (portrait)** ekran.
- **Kontrol Şeması:** Tek el / tek başparmak ile rahatça oynanabilir (dokun, basılı tut, kaydır).
- **Oturum Süresi:** 1–3 dakikalık kısa, tamamlanabilir turlar; anında yeniden başlatma (instant retry).
- **Kare Hızı:** Sabit **60 FPS** hedefi; 2–3 yıllık giriş/orta seviye Android cihazlarda takılma olmadan çalışma.
- **Paket Boyutu:** Mağaza yüklemesi **< 50 MB** (tercihen < 30 MB).
- **Çevrimdışı Çalışma:** Çekirdek oyun deneyimi internet bağlantısı olmadan eksiksiz oynanabilir olmalıdır.
- **Güvenli Alan (Safe Area):** Çentik (notch), kamera deliği ve sistem gezinme çubukları için UI yerleşimi güvenli alan sınırlarına saygı göstermelidir.

---

## 6. Teknoloji Tercihi

Motor seçimi oyun bazında `games/<slug>/docs/GDD.md` içinde belirlenir ve değiştirilebilir; stüdyo tek bir motora kilitli değildir. Ancak hafiflik ilkesi gereği:

- **Varsayılan Öneri:** **Godot 4 (GDScript)** — ücretsiz, açık kaynak, düşük disk/RAM tüketimi, hızlı 2D/basit 3D geliştirme, temiz Android/iOS export.
- **Alternatif (Çok Hafif / Web Tabanlı):** Saf HTML5 Canvas / TypeScript + Capacitor (sıfır ağır motor bağımlılığı gereken hiper-basit 2D bulmaca/arcade oyunlar için).
- **Ağır Motorlar (Unity vb.):** Yalnızca projenin gerçekten ihtiyaç duyduğu somut ve belgelenmiş bir gerekçe varsa tercih edilir.

Ayrıntılar için [`studio/tech-stack.md`](studio/tech-stack.md) dosyasına bakın.

---

## 7. Bitti Tanımı (Definition of Done)

Bir oyun veya kilometre taşı "tamamlandı" sayılmadan önce şu 5 şartı sağlamalıdır:

1. Hedef platformda (en azından Android debug/test build) çalışır ve oynanabilir paket üretilmiştir.
2. En az bir playtest turu yapılmış ve bulgular `docs/playtest-notes.md` dosyasına işlenmiştir.
3. `docs/CHANGELOG.md` ve `studio/roadmap.md` günceldir.
4. Oyun 60 FPS, bellek ve <50 MB paket boyutu bütçeleri içindedir.
5. Bilinen çökme (crash), dondurucu hata (freeze) veya oyunu kilitleyen (soft-lock) durum yoktur.

---

## 8. Stüdyo Becerileri (Skills) Özeti

| Beceri (`/.agents/skills/`) | Ne Zaman Kullanılır |
| :--- | :--- |
| `new-game-setup` | Fikir havuzundan seçilen yeni bir oyunu başlatırken. |
| `game-design-doc` | Bir oyunun GDD'sini oluştururken veya kapsamını netleştirirken. |
| `core-loop-prototype` | 1–3 günlük gri kutu çekirdek mekanik prototipi geliştirirken. |
| `playtest-feedback` | Oyunu test edip gözlem notları ve sonraki adımları çıkarırken. |
| `mobile-ui-design` | HUD, menü ve ayar ekranlarını tasarlarken; ikon, font ve renk paleti seçerken. |
| `game-feel-juice` | Kontrolleri, vuruş hissini, animasyonları ve ses/haptik tepkileri cilalarken. |
| `mobile-performance` | FPS, draw call, bellek, pil ve paket boyutunu optimize ederken. |
| `monetization-design` | Oyuna banner, geçiş veya ödüllü reklam yerleşimi ile uygulama içi satın alma (IAP) tasarlarken. |
| `aso-store-listing` | Google Play / App Store başlık, açıklama, ikon ve ekran görüntüsü hazırlarken. |
| `store-release` | Mağaza yayını öncesi son teknik, yasal ve sürüm kontrollerini yaparken. |
| `post-launch-analytics` | Yayın sonrası retention ve oyuncu metriklerini değerlendirip güncelleme planlarken. |
| `github-resource-catalog` | Hazır araç, kütüphane veya örnek proje ararken ve yeni bağımlılık önermeden önce. |
