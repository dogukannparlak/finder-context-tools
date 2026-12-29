[English](../README.md) · **Türkçe**

# Finder Context Tools

<img width="96" alt="Finder Context Tools" src="../docs/logo.svg">

Finder sağ tık menüsüne dosya ve klasör komutları ekleyen macOS uygulaması.

Uygulama yol kopyalama (tam yol, kaçışlı yol veya yalnızca ad), dosya (kayıtlı şablonlar dahil) ve alt klasör oluşturma, klasörleri otomatik algılanan editörlerle veya sabit uygulamalarla açma, yapılandırılan terminali açma, üst klasöre gitme, Kes & Taşı, öğeleri sık kullanılan klasörlere taşıma, gizli dosyaları açıp kapatma, isteğe bağlı kalıcı silme ve tercihleri (uzantı kuralları dahil) standart bir macOS ayarlar penceresinde yönetme işlemlerini kapsıyor. Davranışlar ve açık tasarım kararları [future.tr.md](future.tr.md), faz faz uygulama sırası ise [roadmap.tr.md](roadmap.tr.md) dosyasında.

## Yeni menüsü önizlemesi

**Genel → Dil** bölümünden Sistem, Türkçe veya English seçin. Sistem seçeneği macOS’in birincil dili Türkçeyse Türkçe, diğer durumlarda İngilizce kullanır. Seçim ayarlara hemen, Finder’a bir sonraki sağ tıklamada yansır. Mevcut dosya ve şablon adları korunur.

1. `scripts/build.sh preview` ile ayrı uygulamayı açın. **Genel → Uzantıları Yönet** bölümünde Finder Context Tools Preview’ı etkinleştirin.
2. Finder’da klasöre veya boş alana sağ tıklayıp **➕ Yeni → Kod Dosyası → Python** seçin. Alternatif olarak **Yeni → Klasörde Dene** ile hedef seçin.
3. Adı en son verin. Finder’da otomatik adlandırma için önizlemeye Erişilebilirlik ve Finder Otomasyon izni gerekir. Alan açılmazsa seçili öğede Return’e basın. Esc varsayılan adı korur. Noktayla başlayan öğeler Finder’da gizli olabilir.

**Yeni** sekmesinde satırları sürükleyin, gösterin veya gizleyin. Raptiye bir türü ana menüye alır. **Ekle** özel uzantılar, simgeler ve içerikli metin şablonları sunar. Önizleme kendi ayarlarını kullanır. Tek menü görmek için deneme sırasında kurulu sürümün uzantısını kapatın. Geri dönmek için önizleme uzantısını kapatıp kurulu sürümün uzantısını açın.

**➕ Yeni → Özel Dosya…** ile adı girin, .txt, .md, uzantısız veya özel uzantı seçin. Adı şablon olarak kaydedebilirsiniz. Aynı ad varsa pencere yeni bir ad ister.

## Kurulum ve doğrulama

macOS 15+, Swift 6 destekleyen Xcode, XcodeGen ve SwiftLint gerekir. İlk kurulumda `brew install xcodegen swiftlint` çalıştırın.

1. `scripts/build.sh run` projeyi üretir, derler, /Applications altına kurar ve açar. Mevcut kurulumun üzerine yazmaz.
2. **Genel → Uzantıları Yönet** bölümünde Finder Context Tools’u etkinleştirin. `scripts/fct status` kayıtları listeler. `scripts/fct enable` sistem ayarlarını açar.
3. Geçici bir klasörde tek öğeye, boş alana ve çoklu seçime sağ tıklayın. Önce Yolu Kopyala ve Yeni Dosya’yı deneyin.

`scripts/build.sh build` yalnız derler. `scripts/build.sh test` Swift Testing’i çalıştırır. `swiftlint lint --strict` kodu denetler. Apple Development yoksa betik ad-hoc imza kullanır. Bu durumda App Group ve uzantı izinlerini ayrıca doğrulayın.

## Sınırlar

- Finder Sync kökleri `/` ve `/Volumes`. Belgeler altında menü yerleşimi ve komut aktarımı doğrulandı. Harici birimlerde kapsam henüz sınanmadı.
- Üst klasör için Finder Otomasyon izni, gizli dosya kısayolu için ayrıca System Events ve Erişilebilirlik gerekebilir. Terminal uygulamalarının klasör açma desteği farklılık gösterebilir.
- Taşıma aynı disk birimiyle sınırlıdır. Çakışmada kaynak korunur. Kalıcı silme varsayılan olarak kapalıdır.
- `scripts/release.sh` yerel DMG ve SHA256SUMS üretir. GitHub sürüm etiketi `v<VERSION>` olmalıdır. Paket noter onaylı değildir.

## Güncellemeler

0.1.0’dan geçerken [0.1.1 DMG’sini](https://github.com/dogukannparlak/finder-context-tools/releases/tag/v0.1.1) açıp uygulamayı kapatın ve Uygulamalar’daki kopyayı değiştirin.

0.1.1 itibarıyla uygulama açılışta ve açık kaldığı sürece günde bir GitHub’daki son kararlı sürümü denetler. **Genel → Güncellemeleri her gün denetle** ile kapatılabilir. Elle denetleme her zaman kullanılabilir. **Güncelle ve Yeniden Başlat** seçilirse uygulama paketi indirir, SHA-256 değerini, kimliği, imzayı ve sürümü doğrular. Yeni kopya başlatılamazsa önceki kopyaya döner. Kurulum klasörü yazılabilir olmalıdır. Ad-hoc imzalı veya imza kimliği değişen derlemelerde elle kurulum gerekebilir.
