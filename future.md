# Finder sağ tık menüsü

## 1. Yolu Kopyala

Tek bir dosya veya klasör seçiliyken tam yolunu düz metin olarak panoya kopyala. Çoklu seçimde komutu gizle.

## 2. Yeni Dosya

- **Klasöre sağ tıklanınca** yeni dosyayı tıklanan klasörün içinde oluştur.
- **Klasörün boş alanına sağ tıklanınca** yeni dosyayı açık olan klasörün içinde oluştur.

Dosya oluşturulmadan önce ad ve uzantı girilsin. Aynı adda bir öğe varsa üzerine yazmadan farklı bir ad istensin.

## 3. İçinde Yeni Klasör

Bir klasöre sağ tıklanınca o klasörün içine, klasörü açmadan bir alt klasör oluştur. Açık klasörün boş alanında Finder’ın yerleşik **Yeni Klasör** komutu kullanılır.

## 4. Birlikte Aç (Open With)

Sağ tıklanan belgeyi veya klasörü listeden seçilen uygulamayla aç. Belge için dosya türünü açabilen uygulamaları, klasör için VS Code gibi klasör açabilen uygulamaları göster. İşlem yalnız bu açılış için geçerli olsun ve sistemin varsayılan uygulamasını değiştirmesin.

## 5. Terminal Aç (Open Terminal)

- **Klasör seçiliyse** terminali o klasörde aç.
- **Belge seçiliyse** terminali belgenin bulunduğu klasörde aç.
- **Boş alana sağ tıklanırsa** terminali açık olan klasörde aç.

## Tasarımda doğrulanacaklar

Finder’da öğe seçimi ve boş alan için komutların nerede görünebildiği prototiple doğrulanacak. Yeni dosya türleri, uygulama listesinin düzeni ve desteklenecek terminal uygulamaları tasarımda belirlenecek.

## Menü taslağı

Uygulamanın komutları Finder’ın ana sağ tık menüsünde, yerleşik komutlarla aynı seviyede ayrı satırlar olarak görünür. Yalnız tıklanan yere ve seçime uygun komutlar gösterilir. Bir klasöre sağ tıklandığında örnek görünüm:

```text
Aç
Bilgi Ver
──────────────
Yolu Kopyala
Yeni Dosya…
İçinde Yeni Klasör…
Birlikte Aç ›
Terminal Aç
```

Yukarıdaki yerleşik komutlar örnektir. **Birlikte Aç ›** satırı uygulama listesini açar.

| Sağ tıklanan yer | Ana menüye eklenen komutlar |
| --- | --- |
| Klasörün boş alanı | Yeni Dosya… · Terminal Aç |
| Tek dosya | Yolu Kopyala · Birlikte Aç › · Terminal Aç |
| Tek klasör | Yolu Kopyala · Yeni Dosya… · İçinde Yeni Klasör… · Birlikte Aç › · Terminal Aç |
| Birden fazla dosya veya klasör | Finder’ın yerleşik komutları |

### Komut seçilince ne olur?

1. **Yolu Kopyala** doğrudan panoya yazar. Menü kapanır ve Finder açık kalır.
2. **Yeni Dosya…** küçük bir pencere açar. Hedef klasör üstte görünür. Odak **Dosya adı** alanındadır. **Tür** listesinde Düz Metin (.txt), Markdown (.md), Uzantısız ve Özel seçenekleri bulunur. Özel seçilirse uzantı alanı açılır. **Oluştur** dosyayı hedefe kaydeder ve Finder’daki yeni dosyayı seçer. Return oluşturur, Esc iptal eder. Ad çakışırsa pencere açık kalır ve ad alanının altında uyarı gösterilir.
3. **İçinde Yeni Klasör…** hedef klasörü gösteren bir ad penceresi açar. **Oluştur**, yeni klasörü gösterilen hedefin içine ekler ve pencereyi kapatır. Finder mevcut konumda kalır. Aynı ad kullanılıyorsa pencere açık kalır ve ad alanının altında uyarı gösterilir. Örneğin, `Projeler` açıkken `Tasarım` klasörüne sağ tıklayıp `Taslaklar` adı girilirse `Projeler/Tasarım/Taslaklar` oluşturulur.
4. **Birlikte Aç ›** bir uygulama listesi açar. Örneğin bir PDF için **Önizleme** ve diğer uyumlu uygulamalar, bir klasör için kuruluysa **Visual Studio Code** gibi klasörü girdi olarak açabilen uygulamalar görünür. Belgenin varsayılan uygulaması listede başta, diğerleri ada göre sıralanır. Sondaki **Diğer…** sistem uygulama seçicisini açar. Bir uygulama seçilince öğe doğrudan o uygulamada açılır.
5. **Terminal Aç** Terminal uygulamasını doğrudan açar. Çalışma dizini tıklanan klasör, dosyanın üst klasörü veya boş alanda açık olan klasördür. Menü konumu kullanılamıyorsa kısa bir hata gösterilir.

Komutların Finder menüsündeki konumu, yerleşik **Birlikte Aç** satırıyla ilişki ve boş alanda görünürlük prototiple doğrulanacak. Terminal uygulaması ve dosya türleri bu taslaktaki başlangıç seçimleridir.
