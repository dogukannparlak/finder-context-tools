[English](../future.md) · **Türkçe**

# Finder sağ tık menüsü

Komutlar doğrudan Finder’ın ana sağ tık menüsünde görünür. Öğe komutlarının tümü yalnızca tek öğe seçiliyken gösterilir, çoklu seçimde gizlenir.

## Komut özeti

| Komut | Klasör | Boş Alan | Dosya |
| --- | :---: | :---: | :---: |
| **Şununla Aç ›** | Evet | — | Evet |
| **Yolu Kopyala** | Evet | Evet | Evet |
| **Yeni Dosya…** | Evet | Evet | — |
| **İçinde Yeni Klasör…** | Evet | — | — |
| **Terminal Aç** | Evet | Evet | — |

## Klasör

[Referans ekran görüntüsü](../docs/references/finder-folder-context-menu.png)

- **Şununla Aç ›** — Seçili klasörü açabilen uygulamaları ada göre listeler. **Diğer…** uygulama seçicisini açar. Seçilen uygulama klasörü açar.
- **Yolu Kopyala** — Seçili klasörün tam yolunu düz metin olarak panoya kopyalar.
- **Yeni Dosya…** — Sağ tıklanan klasörün içinde dosya oluşturur. Hedef klasörle [dosya oluşturma penceresini](#dosya-oluşturma-penceresi) açar.
- **İçinde Yeni Klasör…** — Sağ tıklanan klasör için [yeni klasör penceresini](#yeni-klasör-penceresi) açar.
- **Terminal Aç** — Yapılandırılan terminali (varsayılan olarak Terminal.app) seçili klasörü çalışma dizini yaparak açar.

## Boş Alan

[Referans ekran görüntüsü](../docs/references/finder-background-context-menu.png)

- **Yolu Kopyala** — Boş alanına sağ tıklanan açık klasörün tam yolunu düz metin olarak panoya kopyalar.
- **Yeni Dosya…** — Boş alanına sağ tıklanan açık klasörde dosya oluşturur. [Dosya oluşturma penceresini](#dosya-oluşturma-penceresi) açar.
- **Terminal Aç** — Yapılandırılan terminali (varsayılan olarak Terminal.app) açık klasörü çalışma dizini yaparak açar.

## Dosya

[Referans ekran görüntüsü](../docs/references/finder-file-context-menu.png)

- **Şununla Aç ›** — Seçili dosyayı açabilen uygulamaları ada göre listeler. **Diğer…** uygulama seçicisini açar. Seçilen uygulama dosyayı açar.
- **Yolu Kopyala** — Seçili dosyanın tam yolunu düz metin olarak panoya kopyalar.

## Pencereler

### Dosya oluşturma penceresi

Pencere hedef klasörü gösterir ve odağı **Dosya adı** alanına verir. **Tür** seçenekleri Düz Metin (.txt), Markdown (.md), Uzantısız ve Özel’dir. **Özel** seçildiğinde uzantı alanı açılır. **Oluştur** dosyayı hedef klasöre kaydeder ve Finder’da seçer. Return oluşturur, Esc iptal eder. Ad çakışırsa pencere açık kalır ve ad alanının altında uyarı görünür.

### Yeni klasör penceresi

Pencere hedef klasörü gösterir ve odağı klasör adı alanına verir. **Oluştur** alt klasörü ekler ve pencereyi kapatır. Finder açık olan konumda kalır. Return oluşturur, Esc iptal eder. Ad çakışırsa pencere açık kalır ve alanın altında uyarı görünür. Örneğin `Tasarım` klasörüne sağ tıklayıp `Taslaklar` adı girildiğinde `Tasarım/Taslaklar` oluşur.

## Açık sorular

- **Menü yerleşimi ve boş alan desteği:** Komutların `FinderSync` (`FIFinderSync`) ile doğrudan ana sağ tık menüsünde ve klasör boş alanında görünmesi prototiple doğrulanacak.
- **İzlenen klasör kapsamı:** Komutların kullanıcı klasörlerinde kesintisiz görünmesi için `FinderSync` tarafından hangi kök dizinlerin izleneceği belirlenecek.
- **Terminal seçim arayüzü:** Kullanıcının tercih ettiği terminal uygulamasını nereden seçeceği (ör. ayarlar penceresi veya menü çubuğu uygulaması) netleştirilecek.
