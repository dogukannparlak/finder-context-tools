# Finder sağ tık menüsü

## 1. Yolu Kopyala

Tek bir dosya veya klasör seçiliyken tam yolunu düz metin olarak panoya kopyala. Çoklu seçimde komutu gizle.

## 2. Yeni Dosya

- **Klasöre sağ tıklanınca** yeni dosyayı tıklanan klasörün içinde oluştur.
- **Klasörün boş alanına sağ tıklanınca** yeni dosyayı açık olan klasörün içinde oluştur.

Dosya oluşturulmadan önce ad ve uzantı girilsin. Aynı adda bir öğe varsa üzerine yazmadan farklı bir ad istensin.

## 3. İçinde Yeni Klasör

Bir klasöre sağ tıklanınca o klasörün içine, klasörü açmadan bir alt klasör oluştur. Açık klasörün boş alanında Finder’ın yerleşik **Yeni Klasör** komutu kullanılır.

## 4. Şununla Aç (Open With)

Dosyalarda ekran görüntüsünde görülen Finder’ın yerleşik **Şununla Aç** menüsü kullanılır. Uygulama bu komutu klasör seçimine ekler ve VS Code gibi klasör açabilen uygulamaları gösterir. İşlem yalnız bu açılış için geçerlidir.

## 5. Terminal Aç (Open Terminal)

- **Klasör seçiliyse** ekrandaki yerleşik **Klasörde Yeni Terminal** aynı hedefi açar. Bu komutun mevcut olduğu kurulum için tasarımda tek terminal satırı gösterilir. Hizmet kapalıysa uygulamanın **Terminal Aç** komutunu sunma seçeneği prototipte değerlendirilecek.
- **Belge seçiliyse** terminali belgenin bulunduğu klasörde aç.
- **Boş alana sağ tıklanırsa** terminali açık olan klasörde aç.

## Tasarımda doğrulanacaklar

Finder’da öğe seçimi ve boş alan için komutların nerede görünebildiği prototiple doğrulanacak. Yeni dosya türleri, uygulama listesinin düzeni ve desteklenecek terminal uygulamaları tasarımda belirlenecek.

## Menü taslağı

Doğukan’ın Mac’inden gelen ekran görüntüleri yerleşik komutlar için referans ([klasör](docs/references/finder-folder-context-menu.png), [boş alan](docs/references/finder-background-context-menu.png), [dosya](docs/references/finder-file-context-menu.png)). Uygulamanın komutları Finder’ın ana sağ tık menüsünde, yerleşik komutlarla aynı seviyede ayrı satırlar olarak görünür. Yalnız tıklanan yere ve seçime uygun komutlar gösterilir. Bir klasöre sağ tıklandığında örnek görünüm:

```text
Yeni Sekmede Aç
Şununla Aç ›
⋮
Kopyala
Yolu Kopyala
Yeni Dosya…
İçinde Yeni Klasör…
⋮
Klasörde Yeni Terminal
```

Yukarıdaki örnek menünün ilgili satırlarını gösterir. **Şununla Aç ›** uygulama listesini açar. Komutların kesin yerini Finder belirler.

| Sağ tıklanan yer | Ana menüye eklenen komutlar | Ekran görüntüsündeki ilgili komutlar |
| --- | --- | --- |
| Tek klasör | Şununla Aç › · Yolu Kopyala · Yeni Dosya… · İçinde Yeni Klasör… | Yeni Sekmede Aç · Klasörde Yeni Terminal · Klasörde Yeni Terminal Sekmesi |
| Klasörün boş alanı | Yeni Dosya… · Terminal Aç | Yeni Klasör |
| Tek dosya | Yolu Kopyala · Terminal Aç | Şununla Aç › |
| Birden fazla dosya veya klasör | — | Finder’ın yerleşik komutları |

### Komut seçilince ne olur?

1. **Yolu Kopyala** doğrudan panoya yazar. Menü kapanır ve Finder açık kalır.
2. **Yeni Dosya…** küçük bir pencere açar. Hedef klasör üstte görünür. Odak **Dosya adı** alanındadır. **Tür** listesinde Düz Metin (.txt), Markdown (.md), Uzantısız ve Özel seçenekleri bulunur. Özel seçilirse uzantı alanı açılır. **Oluştur** dosyayı hedefe kaydeder ve Finder’daki yeni dosyayı seçer. Return oluşturur, Esc iptal eder. Ad çakışırsa pencere açık kalır ve ad alanının altında uyarı gösterilir.
3. **İçinde Yeni Klasör…** hedef klasörü gösteren bir ad penceresi açar. **Oluştur**, yeni klasörü gösterilen hedefin içine ekler ve pencereyi kapatır. Finder mevcut konumda kalır. Aynı ad kullanılıyorsa pencere açık kalır ve ad alanının altında uyarı gösterilir. Örneğin, `Projeler` açıkken `Tasarım` klasörüne sağ tıklayıp `Taslaklar` adı girilirse `Projeler/Tasarım/Taslaklar` oluşturulur.
4. **Şununla Aç ›** klasör için bir uygulama listesi açar. Kuruluysa **Visual Studio Code** gibi klasörü girdi olarak açabilen uygulamalar ada göre sıralanır. Sondaki **Diğer…** uygulama seçicisini açar. Dosyada uygulama listesini Finder sağlar.
5. **Terminal Aç** Terminal uygulamasını doğrudan açar. Çalışma dizini dosyanın üst klasörü veya boş alanda açık olan klasördür. Klasöre sağ tıklandığında mevcut **Klasörde Yeni Terminal** o klasörü açar.

Komutların Finder menüsündeki konumu, boş alanda görünürlük ve yerleşik terminal hizmeti kapalıyken klasör davranışı prototiple doğrulanacak. Terminal uygulaması ve dosya türleri bu taslaktaki başlangıç seçimleridir.
