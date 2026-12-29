[English](../README.md) · **Türkçe**

# Finder Context Tools

Finder sağ tık menüsüne 11 dosya ve klasör komutu ekleyen macOS uygulaması.

Uygulama yol kopyalama (tam yol, kaçışlı yol veya yalnızca ad), dosya (kayıtlı şablonlar dahil) ve alt klasör oluşturma, klasörleri otomatik algılanan editörlerle veya sabit uygulamalarla açma, yapılandırılan terminali açma, üst klasöre gitme, Kes & Taşı, öğeleri sık kullanılan klasörlere taşıma, gizli dosyaları açıp kapatma, isteğe bağlı kalıcı silme ve tercihleri (uzantı kuralları dahil) standart bir macOS ayarlar penceresinde yönetme işlemlerini kapsıyor. Davranışlar ve açık tasarım kararları [future.tr.md](future.tr.md), faz faz uygulama sırası ise [roadmap.tr.md](roadmap.tr.md) dosyasında.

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
- `scripts/release.sh` yerel DMG ve SHA256SUMS üretir. GitHub sürüm etiketi `v<VERSION>` olmalıdır. Güncelleyici onayla indirir, özeti doğrular ve DMG’yi açar. Son kopyalama elle yapılır. Paket noter onaylı değildir.
