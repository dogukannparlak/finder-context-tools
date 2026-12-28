[English](../future.md) · **Türkçe**

# Finder sağ tık menüsü

Komutlar doğrudan Finder’ın ana sağ tık menüsünde görünür. Öğe komutlarının tümü yalnızca tek öğe seçiliyken gösterilir, çoklu seçimde gizlenir.

## Komut özeti

| Komut | Klasör | Boş Alan | Dosya |
| --- | :---: | :---: | :---: |
| **Şununla Aç ›** | Evet | Evet | — |
| **Yolu Kopyala ›** | Evet | Evet | Evet |
| **Yeni Dosya… / ›** | Evet | Evet | — |
| **İçinde Yeni Klasör…** | Evet | — | — |
| **Terminal Aç** | Evet | Evet | — |
| **Üst Klasöre Git** | — | Evet | — |
| **Kes** | Evet | — | Evet |
| **Kesilen Öğeyi Buraya Taşı** | Evet* | Evet* | — |
| **Sık Kullanılan Klasöre Taşı ›** | Evet | — | Evet |
| **Gizli Dosyaları Göster/Gizle** | — | Evet | — |
| **Kalıcı Olarak Sil…** | Evet† | — | Evet† |

\* Yalnızca **Kes** ile bekletilen bir öğe varken görünür.  
† Ayarlar’da varsayılan olarak kapalıdır.

## Klasör

[Referans ekran görüntüsü](../docs/references/finder-folder-context-menu.png)

- **Şununla Aç ›** — Ayarlar’da sabitlenen favori uygulamaları, sistemde otomatik algılanan kod editörlerini/IDE’leri (ör. VS Code, Cursor, Windsurf, Zed, Xcode, JetBrains IDE’leri) ve seçili klasörü açabilen diğer uygulamaları ada göre listeler. **Diğer…** uygulama seçicisini açar. Seçilen uygulama klasörü açar.
- **Yolu Kopyala ›** — **Tam Yol**, **Kaçışlı/Tırnaklı Yol** ve **Yalnızca Ad** seçeneklerini içeren alt menü; seçilen biçimi düz metin olarak panoya kopyalar.
- **Yeni Dosya… / ›** — Sağ tıklanan klasörün içinde dosya oluşturur. Kayıtlı şablon yokken tek satır **Yeni Dosya…** olarak görünür; en az bir şablon eklendiğinde **Yeni Dosya ›** alt menüsüne dönüşür (bkz. [Yeni Dosya şablonları](#yeni-dosya-şablonları)).
- **İçinde Yeni Klasör…** — Sağ tıklanan klasör için [yeni klasör penceresini](#yeni-klasör-penceresi) açar.
- **Terminal Aç** — Yapılandırılan terminali (varsayılan `Terminal.app`; kurulu terminaller Ayarlar’da otomatik algılanır) seçili klasörü çalışma dizini yaparak açar.
- **Kes** — Dosya sisteminde hemen değişiklik yapmadan seçili klasörü uygulamanın dahili taşıma panosuna alır.
- **Kesilen Öğeyi Buraya Taşı** — Yalnızca **Kes** ile bekletilen bir öğe varken görünür; bekletilen öğeyi sağ tıklanan klasöre taşır ve taşıma panosunu temizler. Ad çakışmasında üzerine yazmaz.
- **Sık Kullanılan Klasöre Taşı ›** — Ayarlar’da tanımlanan hedef klasörleri listeler ve seçili klasörü seçilen hedefe taşır.
- **Kalıcı Olarak Sil…** — Ayarlar’da varsayılan olarak kapalıdır. İşlemin geri alınamayacağını bildiren onay penceresini açar; onaylanınca klasörü Çöp Sepeti’ne atmadan doğrudan siler.

## Boş Alan

[Referans ekran görüntüsü](../docs/references/finder-background-context-menu.png)

- **Şununla Aç ›** — Sabitlenen favori uygulamaları, otomatik algılanan editör/IDE’leri ve açık klasörü açabilen uygulamaları listeler. **Diğer…** uygulama seçicisini açar.
- **Yolu Kopyala ›** — Açık klasör için **Tam Yol**, **Kaçışlı/Tırnaklı Yol** ve **Yalnızca Ad** alt menüsü.
- **Yeni Dosya… / ›** — Boş alanına sağ tıklanan açık klasörde [dosya oluşturma penceresiyle](#dosya-oluşturma-penceresi) veya kayıtlı bir şablonla dosya oluşturur.
- **Terminal Aç** — Yapılandırılan terminali (varsayılan olarak `Terminal.app`) açık klasörü çalışma dizini yaparak açar.
- **Üst Klasöre Git** — Finder’ın yerleşik Geri düğmesi pasifken bile (ör. terminalden `open .` ile açılan pencerelerde) açık pencereyi bir üst klasöre taşır. Kök dizinde (`/`) gizlenir.
- **Kesilen Öğeyi Buraya Taşı** — Yalnızca **Kes** ile bekletilen bir öğe varken görünür; bekletilen öğeyi açık klasöre taşır ve taşıma panosunu temizler.
- **Gizli Dosyaları Göster/Gizle** — Finder’da gizli dosyaların (`.env`, `.gitignore` vb.) görünürlüğünü açar veya kapatır.

## Dosya

[Referans ekran görüntüsü](../docs/references/finder-file-context-menu.png)

- **Yolu Kopyala ›** — Seçili dosya için **Tam Yol**, **Kaçışlı/Tırnaklı Yol** ve **Yalnızca Ad** alt menüsü.
- **Kes** — Dosya sisteminde hemen değişiklik yapmadan seçili dosyayı uygulamanın dahili taşıma panosuna alır.
- **Sık Kullanılan Klasöre Taşı ›** — Ayarlar’da tanımlanan hedef klasörleri listeler ve seçili dosyayı seçilen hedefe taşır.
- **Kalıcı Olarak Sil…** — Ayarlar’da varsayılan olarak kapalıdır. İşlemin geri alınamayacağını bildiren onay penceresini açar; onaylanınca dosyayı Çöp Sepeti’ne atmadan doğrudan siler.

> Dosya komutları, [uzantıya göre görünürlük kurallarıyla](#ayarlar-uygulaması) yalnızca belirli dosya uzantılarına sınırlandırılabilir.

## Pencereler

### Dosya oluşturma penceresi

Pencere hedef klasörü gösterir ve odağı **Dosya adı** alanına verir. **Tür** seçenekleri Düz Metin (.txt), Markdown (.md), Uzantısız ve Özel’dir. **Özel** seçildiğinde uzantı alanı açılır. **Şablon olarak kaydet** kutusu işaretlenirse oluşan dosya adı şablon listesine de eklenir (mükerrer kayıt yapılmaz). **Oluştur** dosyayı hedef klasöre kaydeder ve Finder’da seçer. Return oluşturur, Esc iptal eder. Ad çakışırsa pencere açık kalır ve ad alanının altında uyarı görünür.

### Yeni Dosya şablonları

En az bir şablon kaydedildiğinde **Yeni Dosya…** komutu **Yeni Dosya ›** alt menüsüne dönüşür:

1. En üstte dosya oluşturma penceresini açan **Yeni Dosya…** öğesi.
2. Kayıtlı şablonlar (ör. `notes.md`, `.env`, `README.md`, `todo.txt`) — tıklandığında tek adımda boş dosya oluşturur ve Finder’da seçer. Ad çakışırsa Finder mantığıyla numaralandırır (`notes 2.md`, uzantısız/nokta dosyalarında `.env 2`).
3. En altta Ayarlar penceresindeki şablon bölümünü açan **Şablonları Yönet…** öğesi.

### Yeni klasör penceresi

Pencere hedef klasörü gösterir ve odağı klasör adı alanına verir. **Oluştur** alt klasörü ekler ve pencereyi kapatır. Finder açık olan konumda kalır. Return oluşturur, Esc iptal eder. Ad çakışırsa pencere açık kalır ve alanın altında uyarı görünür. Örneğin `Tasarım` klasörüne sağ tıklayıp `Taslaklar` adı girildiğinde `Tasarım/Taslaklar` oluşur.

## Ayarlar uygulaması

Yapılandırma standart bir macOS uygulama penceresinde sunulur (Finder Sync uzantısı arka planda bağımsız çalıştığı için menü çubuğu ikonu kullanılmaz):

- **Menü görünürlüğü:** Sağ tık komutlarını tek tek açıp kapatma (isteğe bağlı **Kalıcı Olarak Sil…** dahil).
- **Uzantıya göre görünürlük kuralları:** Seçili dosya komutlarının yalnızca belirli uzantılarda görünmesini veya belirli uzantılarda gizlenmesini tanımlama.
- **Varsayılan terminal:** Sistemde kurulu terminalleri (Ghostty, iTerm2, Warp, WezTerm, kitty, Alacritty, `Terminal.app`) otomatik algılar ve **Terminal Aç** için varsayılanı seçtirir (varsayılan `Terminal.app`).
- **Şununla Aç için sabit uygulamalar:** Kurulu editör/IDE’leri (VS Code, Cursor, Windsurf, Zed, Xcode, JetBrains IDE’leri vb.) otomatik algılar ve **Şununla Aç ›** içindeki favorileri yönetir.
- **Dosya şablonları:** **Yeni Dosya ›** alt menüsündeki şablonları ekleme, silme ve sıralama.
- **Sık kullanılan hedefler:** **Sık Kullanılan Klasöre Taşı ›** için hedef klasör ekleme, silme ve sıralama.

## Açık sorular

- **Menü yerleşimi ve boş alan desteği:** Komutların `FinderSync` (`FIFinderSync`) ile doğrudan ana sağ tık menüsünde ve klasör boş alanında görünmesi prototiple doğrulanacak.
- **İzlenen klasör kapsamı:** Komutların kullanıcı klasörlerinde kesintisiz görünmesi için `FinderSync` tarafından hangi kök dizinlerin izleneceği belirlenecek.
- **Gizli dosyaları açma/kapatma ve üst klasöre gitme:** Açık Finder pencerelerini bozmadan ve sandbox kısıtlarına uyumlu biçimde gizli dosya görünürlüğünü değiştirme ve pencereyi üst dizine yönlendirme yöntemleri prototipte doğrulanacak.
- **Ortak durum paylaşımı:** Ayarlar, şablonlar ve **Kes** taşıma panosunun ana uygulama ile `FinderSync` uzantısı arasında App Group üzerinden eşitlenmesi doğrulanacak.
