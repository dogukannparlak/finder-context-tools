[English](../future.md) · **Türkçe**

# Finder sağ tık menüsü

Komutlar doğrudan Finder’ın ana sağ tık menüsünde görünür. Öğe komutlarının tümü yalnızca tek öğe seçiliyken gösterilir, çoklu seçimde gizlenir.

## Komut özeti

| Komut | Klasör | Boş Alan | Dosya |
| --- | :---: | :---: | :---: |
| **Şununla Aç ›** | Evet | Evet | — |
| **Yolu Kopyala ›** | Evet | Evet | Evet |
| **Yeni Dosya…** | Evet | Evet | — |
| **İçinde Yeni Klasör…** | Evet | — | — |
| **Terminal Aç** | Evet | Evet | — |
| **Sık Kullanılan Klasöre Taşı ›** | Evet | — | Evet |
| **Gizli Dosyaları Göster/Gizle** | — | Evet | — |

## Klasör

[Referans ekran görüntüsü](../docs/references/finder-folder-context-menu.png)

- **Şununla Aç ›** — Ayarlar’da sabitlenen favori uygulamaları ve seçili klasörü açabilen uygulamaları ada göre listeler. **Diğer…** uygulama seçicisini açar. Seçilen uygulama klasörü açar.
- **Yolu Kopyala ›** — **Tam Yol**, **Kaçışlı/Tırnaklı Yol** ve **Yalnızca Ad** seçeneklerini içeren alt menü; seçilen biçimi düz metin olarak panoya kopyalar.
- **Yeni Dosya…** — Sağ tıklanan klasörün içinde dosya oluşturur. Hedef klasörle [dosya oluşturma penceresini](#dosya-oluşturma-penceresi) açar.
- **İçinde Yeni Klasör…** — Sağ tıklanan klasör için [yeni klasör penceresini](#yeni-klasör-penceresi) açar.
- **Terminal Aç** — Yapılandırılan terminali (varsayılan olarak Terminal.app) seçili klasörü çalışma dizini yaparak açar.
- **Sık Kullanılan Klasöre Taşı ›** — Ayarlar’da tanımlanan hedef klasörleri listeler ve seçili klasörü seçilen hedefe taşır.

## Boş Alan

[Referans ekran görüntüsü](../docs/references/finder-background-context-menu.png)

- **Şununla Aç ›** — Sabitlenen favori uygulamaları ve açık klasörü açabilen uygulamaları listeler. **Diğer…** uygulama seçicisini açar.
- **Yolu Kopyala ›** — Açık klasör için **Tam Yol**, **Kaçışlı/Tırnaklı Yol** ve **Yalnızca Ad** alt menüsü.
- **Yeni Dosya…** — Boş alanına sağ tıklanan açık klasörde dosya oluşturur. [Dosya oluşturma penceresini](#dosya-oluşturma-penceresi) açar.
- **Terminal Aç** — Yapılandırılan terminali (varsayılan olarak Terminal.app) açık klasörü çalışma dizini yaparak açar.
- **Gizli Dosyaları Göster/Gizle** — Finder’da gizli dosyaların (`.env`, `.gitignore` vb.) görünürlüğünü açar veya kapatır.

## Dosya

[Referans ekran görüntüsü](../docs/references/finder-file-context-menu.png)

- **Yolu Kopyala ›** — Seçili dosya için **Tam Yol**, **Kaçışlı/Tırnaklı Yol** ve **Yalnızca Ad** alt menüsü.
- **Sık Kullanılan Klasöre Taşı ›** — Ayarlar’da tanımlanan hedef klasörleri listeler ve seçili dosyayı seçilen hedefe taşır.

## Pencereler

### Dosya oluşturma penceresi

Pencere hedef klasörü gösterir ve odağı **Dosya adı** alanına verir. **Tür** seçenekleri Düz Metin (.txt), Markdown (.md), Uzantısız ve Özel’dir. **Özel** seçildiğinde uzantı alanı açılır. **Oluştur** dosyayı hedef klasöre kaydeder ve Finder’da seçer. Return oluşturur, Esc iptal eder. Ad çakışırsa pencere açık kalır ve ad alanının altında uyarı görünür.

### Yeni klasör penceresi

Pencere hedef klasörü gösterir ve odağı klasör adı alanına verir. **Oluştur** alt klasörü ekler ve pencereyi kapatır. Finder açık olan konumda kalır. Return oluşturur, Esc iptal eder. Ad çakışırsa pencere açık kalır ve alanın altında uyarı görünür. Örneğin `Tasarım` klasörüne sağ tıklayıp `Taslaklar` adı girildiğinde `Tasarım/Taslaklar` oluşur.

## Ayarlar uygulaması

Yapılandırma standart bir macOS uygulama penceresinde sunulur (Finder Sync uzantısı arka planda bağımsız çalıştığı için menü çubuğu ikonu kullanılmaz):

- **Menü görünürlüğü:** Sağ tık komutlarını tek tek açıp kapatma.
- **Varsayılan terminal:** **Terminal Aç** komutunun açacağı terminal uygulamasını seçme (varsayılan `Terminal.app`).
- **Şununla Aç için sabit uygulamalar:** **Şununla Aç ›** içinde gösterilecek favori uygulamaları yönetme.
- **Sık kullanılan hedefler:** **Sık Kullanılan Klasöre Taşı ›** için hedef klasör ekleme, silme ve sıralama.

## Açık sorular

- **Menü yerleşimi ve boş alan desteği:** Komutların `FinderSync` (`FIFinderSync`) ile doğrudan ana sağ tık menüsünde ve klasör boş alanında görünmesi prototiple doğrulanacak.
- **İzlenen klasör kapsamı:** Komutların kullanıcı klasörlerinde kesintisiz görünmesi için `FinderSync` tarafından hangi kök dizinlerin izleneceği belirlenecek.
- **Gizli dosyaları açma/kapatma yöntemi:** Açık Finder pencerelerini bozmadan ve sandbox kısıtlarına uyumlu biçimde gizli dosya görünürlüğünü değiştirmenin en temiz yolu prototipte doğrulanacak.
