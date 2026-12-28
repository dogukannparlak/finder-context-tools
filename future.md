# Finder sağ tık menüsü

## 1. Yolu Kopyala

Seçili dosya veya klasörün tam yolunu düz metin olarak panoya kopyala. Birden fazla öğe seçildiğinde her yol ayrı satırda yer alsın.

## 2. Yeni Dosya

- **Klasöre sağ tıklanınca** yeni dosyayı tıklanan klasörün içinde oluştur.
- **Klasörün boş alanına sağ tıklanınca** yeni dosyayı açık olan klasörün içinde oluştur.

Dosya oluşturulmadan önce ad ve uzantı girilsin. Aynı adda bir öğe varsa üzerine yazmadan farklı bir ad istensin.

## 3. Birlikte Aç (Open With)

Sağ tıklanan belgeyi veya klasörü listeden seçilen uygulamayla aç. Belge için dosya türünü açabilen uygulamaları, klasör için VS Code gibi klasör açabilen uygulamaları göster. İşlem yalnız bu açılış için geçerli olsun ve sistemin varsayılan uygulamasını değiştirmesin.

## 4. Terminal Aç (Open Terminal)

- **Klasör seçiliyse** terminali o klasörde aç.
- **Belge seçiliyse** terminali belgenin bulunduğu klasörde aç.
- **Boş alana sağ tıklanırsa** terminali açık olan klasörde aç.

## Tasarımda doğrulanacaklar

Finder’da öğe seçimi ve boş alan için komutların nerede görünebildiği prototiple doğrulanacak. Yeni dosya türleri, uygulama listesinin düzeni ve desteklenecek terminal uygulamaları tasarımda belirlenecek.

## Menü taslağı

Finder sağ tık menüsünde uygulamanın komutları **Finder Context Tools** adlı bir alt menüde toplanır. Alt menü açıldığında yalnız o seçime uygun komutlar görünür. Örneğin bir klasöre sağ tıklanınca menü şöyle açılır:

```text
Finder Context Tools ›
├ Yolu Kopyala
├ Yeni Dosya…
├ Birlikte Aç ›
└ Terminal Aç
```

| Sağ tıklanan yer | Alt menüde görünen komutlar |
| --- | --- |
| Klasörün boş alanı | Yeni Dosya… · Terminal Aç |
| Tek dosya | Yolu Kopyala · Birlikte Aç › · Terminal Aç |
| Tek klasör | Yolu Kopyala · Yeni Dosya… · Birlikte Aç › · Terminal Aç |
| Birden fazla dosya veya klasör | Yolları Kopyala |

### Komut seçilince ne olur?

1. **Yolu Kopyala** doğrudan panoya yazar. Menü kapanır ve Finder açık kalır. Çoklu seçimde etiket **Yolları Kopyala** olur.
2. **Yeni Dosya…** küçük bir pencere açar. Hedef klasör üstte görünür. Odak **Dosya adı** alanındadır. **Tür** listesinde Düz Metin (.txt), Markdown (.md), Uzantısız ve Özel seçenekleri bulunur. Özel seçilirse uzantı alanı açılır. **Oluştur** dosyayı hedefe kaydeder ve Finder’daki yeni dosyayı seçer. Return oluşturur, Esc iptal eder. Ad çakışırsa pencere açık kalır ve ad alanının altında uyarı gösterilir.
3. **Birlikte Aç ›** bir uygulama listesi açar. Örneğin bir PDF için **Önizleme** ve diğer uyumlu uygulamalar, bir klasör için kuruluysa **Visual Studio Code** gibi klasörü girdi olarak açabilen uygulamalar görünür. Belgenin varsayılan uygulaması listede başta, diğerleri ada göre sıralanır. Sondaki **Diğer…** sistem uygulama seçicisini açar. Bir uygulama seçilince öğe doğrudan o uygulamada açılır.
4. **Terminal Aç** Terminal uygulamasını doğrudan açar. Çalışma dizini tıklanan klasör, dosyanın üst klasörü veya boş alanda açık olan klasördür. Menü konumu kullanılamıyorsa kısa bir hata gösterilir.

Alt menünün Finder’daki yeri ve boş alanda görünebilmesi prototiple doğrulanacak. Terminal uygulaması ve dosya türleri bu taslaktaki başlangıç seçimleridir.
