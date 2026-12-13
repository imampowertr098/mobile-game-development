# Oyunlar (`games/`)

Her oyun, bu dizin altında kendi kendine yeten bir klasörde (`games/<slug>/`) geliştirilir.

## Kurallar
- Klasör adları küçük harfli ve tireli (`kebab-case`) olmalıdır (ör. `tap-tower`, `orbit-dash`).
- Yeni bir oyun başlatırken `games/_template/` klasörünü kopyalayın (veya `new-game-setup` becerisini kullanın).
- Bir oyunun kaynak kodları başka bir oyunun klasörüne doğrudan bağımlı olamaz. Birden fazla oyunda ortak kullanılan küçük modüller yalnızca ihtiyaç doğduğunda `shared/` klasörüne taşınır.
- Geliştirilmesi durdurulan prototipler `archive/` klasörüne taşınır.
