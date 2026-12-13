# Mobile Game Development Studio

Basit ama bağlayıcı, ağır bağımlılıklar içermeyen mobil oyunlar geliştirmek ve yayınlamak için düzenlenmiş stüdyo çalışma alanı.

> **Yapay Zekâ Ajanı İçin Başlangıç Noktası:** Çalışmaya başlamadan önce [`AGENTS.md`](AGENTS.md) dosyasını okuyun. Tüm stüdyo kuralları, iş akışı ve beceriler orada tanımlıdır.

## Klasör Yapısı

- **`AGENTS.md`**: Yapay zekâ ajanları için ana çalışma rehberi ve kurallar.
- **`.agents/skills/`**: Oyun geliştirme ve yayınlama süreçleri için adım adım beceri rehberleri (`SKILL.md`).
- **`games/`**: Her oyunun kendi klasöründe (`games/<slug>/`) yaşadığı ana proje dizini.
  - **`games/_template/`**: Yeni oyunlar için kopyalanan standart başlangıç şablonu.
- **`studio/`**: Stüdyo vizyonu, tasarım ilkeleri, teknoloji politikası, yol haritası ve fikir havuzu.
- **`shared/`**: Birden fazla oyunda kullanılan ortak kod modülleri ve lisanslı ses/UI/font varlıkları.
- **`marketing/`**: Stüdyo marka dosyaları, basın kiti ve sosyal medya içerikleri.
- **`legal/`**: Mağaza yayınları için gizlilik politikası ve kullanım şartları şablonları.
- **`tools/scripts/`**: Üretim ve paketleme işlerini kolaylaştıran yardımcı betikler.
- **`archive/`**: İptal edilen veya beklemeye alınan prototipler.

## Hızlı Başlangıç

1. Fikir eklemek veya seçmek için [`studio/ideas/ideas-backlog.md`](studio/ideas/ideas-backlog.md) dosyasını açın.
2. Yeni bir oyun başlatmak için `games/_template/` klasörünü `games/<oyun-slug>/` adıyla kopyalayın (veya ajandan `new-game-setup` becerisini çalıştırmasını isteyin).
3. Stüdyo durumunu [`studio/roadmap.md`](studio/roadmap.md) üzerinden takip edin.
