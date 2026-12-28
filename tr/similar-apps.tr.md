[English](../docs/similar-apps.md) · **Türkçe**

# Benzer Finder Sağ Tık Uygulamaları ve Araştırma

macOS Finder sağ tık menüsünü genişleten açık kaynak depolar ve ticari uygulamalar ile `finder-context-tools` projesine entegre edilebilecek aday özellikler.

## Açık kaynak GitHub depoları

| Proje | Kaynak | Öne çıkan özellikler | Mimari notlar |
| --- | --- | --- | --- |
| **finder-menu** | https://github.com/nikgrbn/finder-menu | **Şablon olarak kaydet** destekli Yeni Dosya alt menüsü (`notes 2.md` çakışma adlandırması), **Terminal Aç** (iTerm2, Ghostty, Warp, WezTerm, kitty, Alacritty, Terminal otomatik algılama), **Şununla Aç ›** (kurulu IDE/editör listesi), **Yolu / Adı Kopyala**, **Üst Klasöre Git**, CLI (`finder-menu enable`) ve Homebrew tap. | Kompakt Swift uygulaması + `FinderSync` uzantısı; şablon kimliklerini URL şeması yerine güvenli ID eşlemesiyle (`Templates.swift`) taşır. |
| **RClick** | https://github.com/wflixu/RClick | Yeni dosya şablonları, Terminal/IDE ile açma, Yolu Kopyala, gizli dosyaları açma/kapatma, zip/unzip, kalıcı silme, sabit hızlı erişim klasörleri, SF Symbols ve açık/koyu tema desteği. | SwiftUI yönetim uygulaması + yerel `FinderSync` uzantısı. |
| **OpenInTerminal** | https://github.com/Ji4n1ng/OpenInTerminal | Açık Finder klasörünü Terminal, iTerm2, Hyper, Alacritty, VS Code vb. araçlarda menüden veya kısayolla açma. | Yalnızca terminal/editör açmaya odaklı hafif Finder entegrasyonu. |
| **finder-actions** | https://github.com/bbeny123/finder-actions | Yeni Dosya, Terminal’de Aç (ör. Ghostty), editör kısayolları, arşiv sıkıştırma/çıkarma. | Hafif Swift Finder uzantısı / servisi. |
| **FileMint** | https://github.com/FileMintApp/FileMint | Yeni dosya şablonları, toplu yeniden adlandırma, checksum doğrulama, görsel sıkıştırma. | Yerel Swift Finder uzantısı. |
| **new-file-context-menu** | https://github.com/ashuvssut/new-file-context-menu | Yalnızca sağ tıkla Yeni Dosya oluşturmaya odaklanan sade araç. | Tek amaçlı minimal Finder yardımcısı. |

## Ticari / App Store uygulamaları

| Uygulama | Kaynak / Referans | Öne çıkan özellikler |
| --- | --- | --- |
| **MouseBoost** | https://mouseboost.com | 60+ işlem: Kes & Yapıştır, dosya şablonları, çoklu terminal başlatıcı, toplu görsel dönüştürme/boyutlandırma/arka plan silme, özel Shell/AppleScript komutları. |
| **Menuist** *(eski adıyla RightMenu Master)* | Mac App Store (*Menuist*) | Dosya şablonları, Yolu Kopyala, klasör simge renkleri, dosya/klasör kilitleme, özel betikler, menü çubuğundan hızlı klasör gezintisi, kod önizleme. |
| **PowerClick** | https://getpowerclick.app | Hafif dosya şablonları, temel toplu adlandırma ve biçim dönüştürme. |
| **iRightMouse** | Mac App Store (*iRightMouse*) | Geliştirici odaklı sağ tık menüsü: terminal ve JetBrains IDE’lerinde hızlı açma, Yolu Kopyala, dosya gizleme/kilitleme, uzantı bazlı komut filtreleme. |

## `finder-context-tools` için entegre edilebilecek özellikler

### Yüksek uyum (hafif, günlük değer)
1. **Yeni Dosya şablonları** *(`finder-menu`, `RClick`, `FileMint`)* — Yeni Dosya penceresinde **Şablon olarak kaydet** kutusuyla tek tıkla boş dosya oluşturan **Yeni Dosya ›** alt menüsü, Finder tarzı çakışma adlandırması (`notes 2.md`) ve Ayarlar’dan şablon yönetimi.
2. **Üst Klasöre Git (Go to Parent Folder)** *(`finder-menu`)* — Finder’ın Geri düğmesi pasifken bile (ör. terminalden `open .` ile açılan pencerede) boş alandan tek tıkla bir üst dizine çıkma.
3. **Kurulu terminal ve editörleri otomatik algılama** *(`finder-menu`, `OpenInTerminal`)* — Sistemde kurulu terminalleri (Ghostty, iTerm2, Warp, WezTerm, kitty, Alacritty, Terminal) ve editör/IDE’leri (VS Code, Cursor, Windsurf, Zed, Xcode, JetBrains vb.) Ayarlar’da ve **Şununla Aç ›** listesinde otomatik önerme.
4. **CLI yardımcısı + Homebrew dağıtımı** *(`finder-menu`)* — `brew install` kurulumu ve uzantı etkinleştirmeyi kolaylaştıran `enable` / `status` CLI alt komutu.

### İsteğe bağlı / sonraki aşama
5. **Checksum Kopyala (SHA-256)** *(`FileMint`)* — Seçili dosyanın SHA-256 özetini tek tıkla panoya kopyalama.
6. **Finder’da Kes & Yapıştır** *(`MouseBoost`)* — Sağ tıkla Kes → Buraya Taşı akışı.
7. **Kalıcı Sil (Çöp Sepetine Atmadan)** *(`RClick`)* — Onay pencereli doğrudan silme (Ayarlar’da varsayılan kapalı).
8. **Özel Shell / AppleScript komutları** *(`MouseBoost`, `Menuist`)* — Kullanıcının kendi kısa komutlarını Ayarlar’dan sağ tık menüsüne eklemesi.
9. **Uzantıya göre komut gösterimi** *(`iRightMouse`)* — Bazı komutların yalnızca belirli dosya uzantılarında görünmesi.
