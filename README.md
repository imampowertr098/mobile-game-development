# Mobile Game Development Studio

**Basit ama bağlayıcı**, ağır bağımlılıklar içermeyen mobil oyunlar tasarlamak, hızlıca prototiplemek, cilalamak ve Google Play / Apple App Store'da yayınlamak için kurulmuş bağımsız oyun stüdyosu çalışma alanı (workspace).

> **Yapay Zekâ Ajanları İçin:** Herhangi bir göreve başlamadan önce [`AGENTS.md`](AGENTS.md) dosyasını okuyun. Stüdyo kuralları, iş akışı, teknoloji sınırları ve tüm beceri tetikleyicileri orada tanımlıdır.

---

## Stüdyo Felsefesi

1. **Önce Eğlence, Sonra Süs:** Mekanik gri kutularla (greybox) 1–3 günde eğlenceli olmuyorsa görsellerle kurtarılmaya çalışılmaz; erken elenip `archive/` klasörüne alınır.
2. **3 Saniyede Anlaşılır:** Uzun öğreticiler (tutorial) yerine açıldığı anda tek bakışta kavranan, tek başparmakla rahatça oynanan deneyimler.
3. **"Bir Tur Daha" Hissi:** 1–3 dakikalık kısa turlar, adil zorluk eğrisi ve kaybetme anından tek dokunuşla (`< 0.5 sn`) anında yeniden başlatma.
4. **Hafiflik ve Düşük Bağımlılık:** Şişkin SDK'lar ve gereksiz kütüphaneler yasaktır. Giriş/orta seviye Android cihazlarda bile sabit **60 FPS** ve **< 50 MB** paket boyutu hedeflenir.

---

## Klasör Yapısı

```text
Mobile Game Development/
├── AGENTS.md                        # Yapay zekâ ajanları için ana kurallar ve çalışma rehberi
├── README.md                        # Çalışma alanının ayrıntılı dokümantasyonu (bu dosya)
├── .gitignore                       # Build çıktıları, keystore/gizli anahtarlar ve motor önbellekleri
├── .gitattributes                   # Tek tip satır sonu (LF) ve ikili (binary) dosya kuralları
├── .editorconfig                    # Editör girinti ve UTF-8 kodlama standardı
├── .github/
│   └── workflows/
│       └── repo-check.yml           # Push/PR'da gizli anahtar ve beceri şeması doğrulaması
├── .agents/
│   └── skills/                      # Antigravity ajan becerileri (12 adet SKILL.md)
│       ├── new-game-setup/          # Yeni oyun projesi kurulumu
│       ├── game-design-doc/         # GDD yazma ve kapsam yönetimi
│       ├── core-loop-prototype/     # 1-3 günlük gri kutu prototip
│       ├── playtest-feedback/       # Playtest gözlemi ve karar süreci
│       ├── mobile-ui-design/        # Başparmak bölgesi, güvenli alan, tipografi ve ikonlar
│       ├── game-feel-juice/         # Tween, sarsıntı, partikül, ses ve haptik cilası
│       ├── mobile-performance/      # 60 FPS, bellek, pil ve <50 MB paket optimizasyonu
│       ├── monetization-design/     # Etik ödüllü reklam ve IAP tasarımı
│       ├── aso-store-listing/       # Mağaza başlık, açıklama, ikon ve ekran görüntüsü
│       ├── store-release/           # Yayın öncesi teknik, yasal ve red önleme denetimi
│       ├── post-launch-analytics/   # D1/D7/D30 retention, crash ve güncelleme döngüsü
│       └── github-resource-catalog/ # Doğrulanmış yüksek yıldızlı GitHub araç/repo kataloğu
├── games/
│   ├── README.md                    # Oyun klasörü izolasyon kuralları
│   └── _template/                   # Her yeni oyun için kopyalanan standart proje şablonu
│       ├── README.md                # Oyun özeti, durum, motor ve çalıştırma adımları
│       ├── docs/
│       │   ├── GDD.md               # Oyun Tasarım Belgesi şablonu
│       │   ├── CHANGELOG.md         # Sürüm ve kilometre taşı geçmişi
│       │   ├── playtest-notes.md    # Test oturumu gözlem kayıtları
│       │   └── release-checklist.md # Yayın öncesi teknik, reklam ve mağaza onay listesi
│       ├── localization/
│       │   └── strings.csv          # Godot 4 uyumlu EN / TR yerelleştirme şablonu
│       ├── src/                     # Özellik odaklı (feature-driven) kaynak kodları
│       │   ├── autoload/            # Hafif tekil yöneticiler (Save, Audio, Ad)
│       │   ├── features/            # Oynanış mekanikleri
│       │   └── ui/                  # HUD, Duraklat, Game Over, Ayarlar
│       ├── assets/                  # Oyuna özel görsel (art), ses (audio) ve fontlar
│       ├── store/                   # Mağaza metinleri (listing.md), ikonlar ve ekran görüntüleri
│       └── builds/                  # Yerel paket çıktıları (.gitignore ile hariç tutulur)
├── studio/
│   ├── vision.md                    # Stüdyo vizyonu ve temel ilkeler
│   ├── design-principles.md         # 6 çekirdek mobil tasarım ilkesi
│   ├── tech-stack.md                # Motor seçimi ve hafif bağımlılık politikası
│   ├── roadmap.md                   # Tüm oyunların durum takip tablosu
│   ├── metrics.md                   # Yayınlanan oyunların D1/D7, crash ve eCPM tablosu
│   └── ideas/
│       └── ideas-backlog.md         # Puanlamalı oyun fikir havuzu
├── shared/
│   ├── README.md                    # Ortak modül ve lisans kuralları
│   ├── code/                        # 2+ oyunda kullanılan küçük yardımcı kod modülleri
│   └── assets/                      # Ticari lisansı doğrulanmış ortak sfx, ui ve fontlar
├── marketing/
│   ├── brand/                       # Stüdyo logosu, renk paleti ve marka varlıkları
│   ├── press-kit/                   # Basın kiti materyalleri
│   └── social/                      # Sosyal medya tanıtım içerikleri
├── legal/
│   ├── privacy-policy-template.md   # Türkçe / İngilizce Gizlilik Politikası şablonu
│   └── terms-of-service-template.md # Türkçe / İngilizce Kullanım Şartları şablonu
├── tools/
│   └── scripts/
│       └── new-game.ps1             # Tek komutla yeni oyun oluşturan PowerShell betiği
└── archive/                         # İptal edilen veya beklemeye alınan prototipler
```

---

## Uçtan Uca Geliştirme İş Akışı

Her oyun projesi aşağıdaki 9 aşamadan geçer. Ajanlar ilgili aşamada karşılık gelen beceriyi (`.agents/skills/<beceri>/SKILL.md`) otomatik olarak takip eder:

```text
1. Fikir Havuzu (studio/ideas/ideas-backlog.md)
        │
2. Yeni Oyun Kurulumu (new-game-setup) ──► games/_template -> games/<slug>
        │
3. Tasarım Belgesi (game-design-doc) ──► Pitch, Core Loop, 3sn/30sn/3dk Kancaları, MVP
        │
4. Çekirdek Prototip (core-loop-prototype) ──► 1-3 gün gri kutu ──► Eğlenceli değilse archive/
        │
5. Playtest ve Karar (playtest-feedback) ──► Gerçek cihaz gözlemleri -> docs/playtest-notes.md
        │
6. Arayüz, Cila ve Performans (mobile-ui-design + game-feel-juice + mobile-performance)
        │
7. Monetizasyon (monetization-design) ──► Banner / Geçiş / Ödüllü Reklam + No-Ads IAP
        │
8. Mağaza Sayfası ve Yayın (aso-store-listing + store-release) ──► Red önleme + Internal Test -> Yayın
        │
9. Yayın Sonrası Analiz (post-launch-analytics) ──► D1/D7/D30, Crash, Güncelleme Fark Denetimi
```

---

## Ajan Becerileri (`.agents/skills/`)

Çalışma alanı, Antigravity'nin `.agents/skills/` klasöründen otomatik keşfettiği **12 uzman beceri** içerir:

| Beceri | Görev ve Kapsam |
| :--- | :--- |
| [`new-game-setup`](.agents/skills/new-game-setup/SKILL.md) | `games/_template/` şablonunu `games/<slug>/` olarak kopyalar, `GDD.md`, `CHANGELOG.md` ve `studio/roadmap.md` kayıtlarını açar. |
| [`game-design-doc`](.agents/skills/game-design-doc/SKILL.md) | Tek cümlelik pitch, core loop, bağlayıcılık kancaları ve MVP / Sonra kapsam ayrımını netleştirir. |
| [`core-loop-prototype`](.agents/skills/core-loop-prototype/SKILL.md) | Sıfır/minimum bağımlılıkla 1–3 günde oynanabilir gri kutu prototip çıkarır. |
| [`playtest-feedback`](.agents/skills/playtest-feedback/SKILL.md) | Yapılandırılmış test oturumu yürütür, bulguları `playtest-notes.md` dosyasına işleyip somut aksiyon çıkarır. |
| [`mobile-ui-design`](.agents/skills/mobile-ui-design/SKILL.md) | Başparmak bölgesi, `>= 48 dp / 44 pt` dokunma hedefleri, Godot güvenli alan, WCAG AA kontrast, font ve ikon seti tasarımını yönetir. |
| [`game-feel-juice`](.agents/skills/game-feel-juice/SKILL.md) | Tween, hit-stop, kontrollü ekran sarsıntısı, partikül, ses perdesi (pitch) artışı ve haptik geri bildirim ekler. |
| [`mobile-performance`](.agents/skills/mobile-performance/SKILL.md) | Sabit 60 FPS, bellek/GC hijyeni, görsel/ses sıkıştırma, sprite atlas ve `< 50 MB` paket boyutu denetimi yapar. |
| [`monetization-design`](.agents/skills/monetization-design/SKILL.md) | Banner, geçiş (interstitial) ve ödüllü reklam yerleşimleri ile isteğe bağlı No-Ads IAP / kozmetik gelir modeli kurar. |
| [`aso-store-listing`](.agents/skills/aso-store-listing/SKILL.md) | Google Play ve App Store başlık, kısa/uzun açıklama, anahtar kelime, ikon ve ekran görüntüsü planını hazırlar. |
| [`store-release`](.agents/skills/store-release/SKILL.md) | İmzalama, sürüm numarası, gizlilik politikası, Data Safety / Privacy Manifest, red önleme taraması ve iç test kontrol listesini yürütür. |
| [`post-launch-analytics`](.agents/skills/post-launch-analytics/SKILL.md) | Crash oranı, D1/D7/D30 tutma, mağaza yorumları ve güncellemeler arası APK/AAB izin-boyut farklarını değerlendirir. |
| [`github-resource-catalog`](.agents/skills/github-resource-catalog/SKILL.md) | 11 kategoride doğrulanmış, yüksek yıldızlı ve aktif GitHub araç/kütüphane/varlık/denetim kataloğu. |

---

## Teknoloji ve Mobil Bütçeler

Ayrıntılı teknik kurallar [`studio/tech-stack.md`](studio/tech-stack.md) ve [`AGENTS.md`](AGENTS.md) dosyalarındadır.

- **Varsayılan Motor Önerisi:** **Godot 4 (GDScript)** — ücretsiz, açık kaynak, hafif, yerleşik 2D/3D araçları ve temiz Android/iOS export. *(Oyun bazında `GDD.md` içinde değiştirilebilir.)*
- **Çok Hafif Alternatif:** Saf **HTML5 Canvas / TypeScript + Capacitor** (hiper-basit 2D bulmaca/arcade oyunlar için).
- **Bağımlılık Kuralı:** Önce motorun yerleşik özellikleri kullanılır. Her yeni kütüphane, eklenti veya SDK için **önce kullanıcı onayı** alınır. Bir oyunda en fazla **1 reklam SDK'sı** ve **1 analitik SDK'sı** bulunabilir.
- **Mobil Hedef Bütçeler:**
  - **Ekran Yönü & Kontrol:** Varsayılan dikey (portrait), tek başparmak.
  - **Performans:** 2–3 yıllık giriş/orta seviye Android cihazlarda sabit **60 FPS**.
  - **Paket Boyutu:** `< 50 MB` (tercihen `< 30 MB`).
  - **Çevrimdışı:** Çekirdek oynanış internetsiz kesintisiz çalışır.
  - **Güvenli Alan:** Çentik (notch), kamera deliği ve alt gezinme çubuğu uyumlu UI.

---

## Temel Çalışma Kuralları

- **Proje İzolasyonu:** Her oyun yalnızca `games/<slug>/` içinde çalışır (`kebab-case` adlandırma, ör. `tap-tower`). Başka oyunun klasörüne dokunulmaz.
- **Erken Soyutlama Yasağı:** Bir kod parçası veya asset yalnızca **2 veya daha fazla oyunda** gerçekten kullanıldığında `shared/` altına taşınır.
- **Dil Standardı:** Kod tanımlayıcıları ve klasör adları **İngilizce**; tasarım dokümanları, yol haritası, değişiklik geçmişi ve ajan becerileri **Türkçe** yazılır.
- **Güvenlik:** `.keystore`, `.jks`, `.p12`, `.env` ve API anahtarları asla depoya eklenmez (`.gitignore` ile korunur).
- **Lisans Hijyeni:** `assets/` ve `shared/` altına ticari lisansı belirsiz dosya konmaz; atıf gerektiren varlıklar (ör. `CC BY 3.0`) `GDD.md`, credits ekranı ve mağaza açıklamasına işlenir.
- **Bitti Tanımı (Definition of Done):** Çalışan test build'i + `playtest-notes.md` kaydı + güncel `CHANGELOG.md` ve `roadmap.md` + 60 FPS / `< 50 MB` bütçesi + sıfır bilinen crash/soft-lock.

---

## Hızlı Başlangıç

### 1. Çalışma Alanını Açın
Yapay zekâ ajanının [`AGENTS.md`](AGENTS.md) dosyasını ve `.agents/skills/` altındaki 12 beceriyi otomatik keşfetmesi için bu klasörü (`E:\Mobile Game Development`) doğrudan **aktif workspace** olarak açın.

### 2. İlk Fikri Ekleyin ve Oyunu Başlatın
1. Yeni fikrinizi [`studio/ideas/ideas-backlog.md`](studio/ideas/ideas-backlog.md) içine şablona göre ekleyin.
2. Projeye dönüştürmek için ajana şunu söyleyin:
   > *"`ideas-backlog.md` içindeki `<oyun-adı>` fikri için `new-game-setup` becerisiyle yeni oyun kur ve GDD'sini hazırla."*

### 3. Sürüm Takibi (Git)
Değişikliklerinizi kaydetmek ve GitHub'a göndermek için:

```powershell
git status
git add -A
git commit -m "feat(<slug>): kisa aciklama"
git push
```
