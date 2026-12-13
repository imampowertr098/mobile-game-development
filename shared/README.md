# Paylaşılan Modüller ve Varlıklar (`shared/`)

Bu klasör, stüdyodaki **2 veya daha fazla oyunda** ortak kullanılan küçük, bağımsız yardımcı modüller ve lisanslı ortak varlıklar içindir.

## Kurallar
1. **Erken Soyutlama Yapma:** Tek bir oyunda kullanılan kodu buraya taşıma. Önce oyun klasöründe (`games/<slug>/src/`) kanıtla; gerçekten ikinci bir oyunda ihtiyaç duyulduğunda buraya çıkar.
2. **Küçük ve Bağımlılıksız Tut:** Buradaki modüller ağır çerçeveler değil, küçük tek amaçlı yardımcılar olmalıdır (ör. basit kayıt/save yardımcısı, ses yöneticisi, ekran sarsıntısı yardımcısı).
3. **Lisans Zorunluluğu:** `shared/assets/` altına yalnızca ticari kullanım hakkı kesin olan (CC0, açık lisans veya kendi üretiminiz) ses, UI ve font dosyaları konur; kaynak/lisans notu yanında tutulur.

## Alt Klasörler
- `code/`: Oyunlar arası ortak kod parçacıkları.
- `assets/sfx/`: Tekrar kullanılabilir genel UI/etkileşim ses efektleri.
- `assets/ui/`: Ortak basit ikonlar, buton çerçeveleri.
- `assets/fonts/`: Ticari lisansı doğrulanmış (ör. SIL OFL) hafif fontlar.
