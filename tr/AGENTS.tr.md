[English](../AGENTS.md) · **Türkçe**

# Finder Context Tools

## Amaç

Finder sağ tık menüsü işlemleri için bir macOS aracı (`FinderSync` uzantısı + Ayarlar penceresi). Güncel özellik kapsamı [future.tr.md](future.tr.md), benzer uygulama araştırması [similar-apps.tr.md](similar-apps.tr.md) dosyasında.

## Depo düzeni

- İngilizce belgeler depo kökünde (`README.md`, `future.md`, `AGENTS.md`, `CHANGELOG.md`) ve `docs/` altında (`docs/similar-apps.md`, `docs/references/`) yer alır.
- Türkçe eşler `tr/` klasöründe (`tr/*.tr.md`) tutulur ve her belgenin üstünde dil geçiş bağlantısı bulunur.

## Ortam ve komutlar

- Simge kaynağı `docs/logo.svg`. Değişirse `brew install librsvg` ve `scripts/icon.sh` ile `src/App/AppIcon.icns` üret.
- `scripts/build.sh preview` ayrı kimlik ve App Group kullanır. Önizleme sırasında kurulu sürümü koru. Office örnekleri `src/App/Blanks` altındadır.
- macOS 15+, Swift 6, XcodeGen. Kaynaklar `src/App`, `src/Extension`, `src/Shared` ve `tests` altında.
- Uygulama ve Finder ortak metinlerini `src/Localization/{en,tr}.lproj/Localizable.strings` dosyalarında birlikte güncelle. İzin metinleri `src/App` altında kalır.
- `scripts/build.sh build`, `scripts/build.sh test`, `swiftlint lint --strict`. İlk kurulum ve açılış için `scripts/build.sh run`.
- macos-uygulamasi ve write-swift tercihlerini uygula. Üretilen Xcode projesi ve plist dosyaları yerine `project.yml` düzenlenir. Sürüm kaynağı `VERSION`.
- Silme ve taşıma testlerinde yalnızca testin oluşturduğu geçici öğeleri kullan. Finder’da canlı kontrol gerektiren adımları yol haritasında belirt.

## Katkılar

- Proje yapısı, belgeler, sürümleme ve Git kuralları için [proje-baslat skill’ini](../../../../.agents/skills/proje-baslat/SKILL.md) izle.
- İngilizce ve Türkçe belge eşlerini aynı değişiklikte güncelle.
- Yapısal değişikliklerden sonra (yeni hedef, klasör, build/test komutu veya depo kuralı) [agents-md skill’iyle](../../../../.agents/skills/agents-md/SKILL.md) bu dosyaları güncel tut.
- Kodda İngilizce tanımlayıcılar ve gerektiğinde Türkçe yorumlar kullan.
- Kullanıcıya yansıyan değişiklikleri [CHANGELOG.tr.md](CHANGELOG.tr.md) dosyasındaki **Yayımlanmamış** bölümüne ekle.
- Yerel belge bağlantılarını doğrula. Kod değişikliklerinden sonra ilgili derleme ve testleri çalıştır.
- Gizli bilgileri ve kişisel verileri Git’e ekleme.

## Git ve dosya değişiklikleri

- Conventional Commits biçimini kullan.
- Push veya merge öncesinde açık izin al.
- Dosya silmeden veya üzerine yazmadan önce Doğukan’a sor.
