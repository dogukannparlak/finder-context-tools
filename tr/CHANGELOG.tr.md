[English](../CHANGELOG.md) · **Türkçe**

# Değişiklik Geçmişi

## [Yayımlanmamış]

## [0.1.2] - 2026-12-29

- **Genel → Dil** seçimi uygulama ve Finder komutları için Sistem, Türkçe ve English seçeneklerini sunar.

- **➕ Yeni**, **Yeni Dosya** komutunun yerini aldı. Eski pencere **Özel Dosya…** olarak bu alt menüye taşındı.

- **Yeni** menüsüyle önce tür seçimi, sonra Finder’da adlandırma. Klasör, kısayol, Office, ZIP, kod ve yapılandırma dosyaları, sıralama, sabitleme ve içerikli şablonlar. Ayrı önizleme eklendi.

## [0.1.1] - 2026-12-29

### Eklenenler

- Günlük otomatik sürüm denetimi ve Genel sekmesinde kapatma seçeneği.
- Onayla indirme, SHA-256 ve imza doğrulaması, yerinde güncelleme ve yeniden başlatma.
- Klasör ve imleç simgesi.

## [0.1.0] - 2026-12-29

### Eklenenler

- Swift 6 uygulaması, 11 Finder komutu, iki dilli Ayarlar, Swift Testing, macOS CI ve SHA-256 doğrulamalı DMG güncelleme akışı.

- İlk depo yapısı ve iki dilli README dosyaları.
- Yolu Kopyala, Yeni Dosya, Şununla Aç ve Terminal Aç için tasarım notları.
- Her Finder seçimi için sağ tık menüsü yerleşimi ve etkileşim ayrıntıları.
- Sağ tıklanan klasörün içinde alt klasör oluşturma komutu.
- Özellik taslağı, ajan talimatları ve değişiklik geçmişi için eksik dil eşleri.
- Boş alan menüsüne Yolu Kopyala komutu, özellik planına komut özeti tablosu ve açık sorular bölümü.
- Boş alan menüsüne Şununla Aç, Yolu Kopyala alt menüsü (Tam Yol, Kaçışlı/Tırnaklı Yol, Yalnızca Ad), Sık Kullanılan Klasöre Taşı, Gizli Dosyaları Göster/Gizle ve özelleştirme için standart macOS Ayarlar penceresi.
- Benzer Finder sağ tık uygulamaları ve aday özellikler araştırması (`docs/similar-apps.md`, `tr/similar-apps.tr.md`).
- Özellik planına Yeni Dosya şablonları (`Şablon olarak kaydet`, `Yeni Dosya ›` alt menüsü, Finder tarzı çakışma numaralandırması, `Şablonları Yönet…`), Üst Klasöre Git, kurulu terminal/editör otomatik algılama, Kes & Taşı, isteğe bağlı Kalıcı Sil ve uzantıya göre komut gösterimi kuralları eklendi.
- Faz faz uygulama yol haritası (`docs/roadmap.md`, `tr/roadmap.tr.md`).

### Değişenler

- Tüm öğe komutları yalnızca tek öğe seçiliyken görünür, çoklu seçimde gizlenir.
- Terminal Aç yapılandırılabilir terminal uygulamasını (varsayılan Terminal.app) destekler; klasör ve boş alan menülerinde yer alır (dosya menüsünden çıkarıldı).
- Planlanan uygulama komutları doğrudan Finder sağ tık menüsünde görünür.
- Klasör, boş alan ve dosya menüleri mevcut Finder ekran görüntülerine göre düzenlendi.
- Özellik planı klasör, boş alan ve dosya bölümlerine ayrıldı, pencere tanımları üst başlığa taşındı ve Finder’da zaten bulunan komutlar plandan çıkarıldı.
- Türkçe belgeler `tr/` klasörüne taşındı; dil ve referans bağlantıları güncellendi.
