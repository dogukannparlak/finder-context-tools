[English](future.md) · **Türkçe**

# Finder sağ tık menüsü

Komutlar doğrudan Finder’ın ana sağ tık menüsünde görünür. **Yolu Kopyala** yalnızca tek öğe seçiliyken gösterilir. Komutların menüdeki konumu ve boş alanda görünmesi prototiple doğrulanacak.

## Klasör

[Referans ekran görüntüsü](docs/references/finder-folder-context-menu.png)

- **Şununla Aç ›** — Seçili klasörü açabilen uygulamaları ada göre listeler. **Diğer…** uygulama seçicisini açar. Seçilen uygulama klasörü açar.
- **Yolu Kopyala** — Seçili klasörün tam yolunu düz metin olarak panoya kopyalar.
- **Yeni Dosya…** — Sağ tıklanan klasörün içinde dosya oluşturur. [Dosya oluşturma penceresi](#dosya-oluşturma-penceresi) hedef klasörü gösterir.
- **İçinde Yeni Klasör…** — Hedef klasörü gösteren bir ad penceresi açar. **Oluştur** alt klasörü ekler ve pencereyi kapatır. Finder açık olan konumda kalır. Ad çakışırsa pencere açık kalır ve alanın altında uyarı görünür. Örneğin `Tasarım` klasörüne sağ tıklayıp `Taslaklar` adı girildiğinde `Tasarım/Taslaklar` oluşur.

## Boş Alan

[Referans ekran görüntüsü](docs/references/finder-background-context-menu.png)

- **Yeni Dosya…** — Boş alanına sağ tıklanan açık klasörde dosya oluşturur.
- **Terminal Aç** — Terminal’i açık klasörü çalışma dizini olarak kullanarak açar.

### Dosya oluşturma penceresi

Pencere hedef klasörü gösterir ve odağı **Dosya adı** alanına verir. **Tür** seçenekleri Düz Metin (.txt), Markdown (.md), Uzantısız ve Özel’dir. **Özel** seçildiğinde uzantı alanı açılır. **Oluştur** dosyayı hedef klasöre kaydeder ve Finder’da seçer. Return oluşturur, Esc iptal eder. Ad çakışırsa pencere açık kalır ve ad alanının altında uyarı görünür.

## Dosya

[Referans ekran görüntüsü](docs/references/finder-file-context-menu.png)

- **Yolu Kopyala** — Seçili dosyanın tam yolunu düz metin olarak panoya kopyalar.
- **Terminal Aç** — Terminal’i dosyanın bulunduğu klasörde açar.
