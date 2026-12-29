[English](../docs/roadmap.md) · **Türkçe**

# Uygulama Yol Haritası

[future.tr.md](future.tr.md) ve [similar-apps.tr.md](similar-apps.tr.md) belgelerine dayalı faz faz geliştirme sırası. Fazlar; teknik ve sandbox risklerini en başta çözmek, erken aşamada kullanılabilir bir MVP üretmek ve daha riskli dosya sistemi / Finder entegrasyonlarını kademeli eklemek üzere sıralanmıştır.

> İşaretli maddeler kodda mevcut. Finder içindeki canlı doğrulama Faz 0’da ayrıca izlenir. Genel ayarlar iki dil ve iki temada kontrol edildi. GitHub Actions ve yayımlanmış sürümden güncelleme henüz denenmedi.

> Canlı test · macOS 27.2, Apple Development imzası. Belgeler altında sağ tıkla dosya oluşturma, Finder’da seçim, Kes ve boş alana taşıma doğrulandı. Harici birimler ve ad-hoc imza henüz sınanmadı.

## Faz 0 — Teknik Doğrulama ve Proje İskeleti

Özelliklere geçmeden önce [future.tr.md](future.tr.md#açık-sorular) içindeki açık soruları prototiple doğrula.

- [x] Xcode proje iskeletini kur: ana uygulama (`FinderContextTools`), `FinderSync` uzantısı, ortak çekirdek modül (`Shared`), `Swift Testing` test hedefi ve tek komutluk derleme/kurulum betiği (`scripts/build.sh`).
- [ ] `FIFinderSync` davranışını prototiple doğrula:
  - [x] Klasör, dosya ve klasör arka planında (`contextualMenuForContainer` / `contextualMenuForItems`) ana bağlam menüsü yerleşimi.
  - [x] Çoklu seçimde öğe komutlarının gizlenmesi.
  - [ ] İzlenen kök kapsam (`/`, `~`, `/Volumes`).
  - [ ] Ana uygulama ↔ uzantı iletişimi ve durum paylaşımı (özellikle ad-hoc ve Apple Development imzası altında App Group vs. dosya/URL şeması).
- [x] `os.Logger` (dosya yolları maskeli) ve iki dilli (TR/EN) yerelleştirme altyapısını ekle.

## Faz 1 — Sıfır Diyaloglu Temel Komutlar (MVP)

Ek pencere açmadan doğrudan sağ tık menüsünden çalışan günlük komutlar.

- [x] **Yolu Kopyala ›** — Tam Yol, Kaçışlı Yol ve Yalnızca Ad (klasör, klasör arka planı, dosya).
- [x] **Terminal Aç** — Yapılandırılan terminalde açma (varsayılan `Terminal.app`) ve kurulu terminalleri otomatik tanıma (Ghostty, iTerm2, Warp, WezTerm, kitty, Alacritty, Terminal).
- [x] **Şununla Aç ›** — Kurulu editör/IDE’leri otomatik tanıma (VS Code, Cursor, Windsurf, Zed, Xcode, JetBrains), klasör açabilen diğer uygulamalar ve **Diğer…** seçicisi.
- [x] *(Önerilen)* Terminal ve sabit uygulama tercihlerini Faz 1’den itibaren canlı test edebilmek için sade bir Ayarlar penceresini bu fazda açmak.

## Faz 2 — Oluşturma Diyalogları ve Şablonlar

`FinderSync` uzantısından ana uygulama pencerelerini tetikleme akışı.

- [x] **Yeni Dosya…** penceresi — Hedef klasör gösterimi, odaklı dosya adı alanı, Tür seçici (`.txt`, `.md`, Uzantısız, Özel), ad çakışması uyarısı, Return/Esc kısayolları ve oluşturulan dosyayı Finder’da seçme.
- [x] **Yeni Dosya ›** şablonları — **Şablon olarak kaydet** kutusu, tek tıkla boş dosya oluşturma, Finder tarzı çakışma numaralandırması (`notes 2.md`, `.env 2`) ve **Şablonları Yönet…**.
- [x] **İçinde Yeni Klasör…** penceresi — Mevcut konumdan ayrılmadan sağ tıklanan klasörde alt klasör oluşturma ve çakışma kontrolü.

## Faz 3 — Taşıma İşlemleri ve İsteğe Bağlı Kalıcı Silme

Durum tutan ve dosya sisteminde değişiklik yapan işlemler.

- [x] **Kes** ve **Kesilen Öğeyi Buraya Taşı** — Paylaşılan taşıma tamponu, yalnız kuyruk doluyken görünme, ad çakışmasında üzerine yazmama ve taşıma sonrası tamponu temizleme.
- [x] **Sık Kullanılana Taşı ›** — Ayarlarda kayıtlı hedef klasörlere çakışma korumalı tek tıkla taşıma.
- [x] **Kalıcı Sil…** — Ayarlarda varsayılan kapalı (opt-in), geri alınamaz onay penceresi, Çöp Sepeti’ni atlayarak doğrudan silme.

## Faz 4 — Finder Sistem Entegrasyonları

Finder’ın kendi pencere ve tercih durumuna dokunan (AppleEvent / Otomasyon izni gerektirebilecek) komutlar.

- [x] **Üst Klasöre Git** — Yalnız klasör arka planında, `/` kökünde gizli, Finder’ın Geri düğmesi pasifken bile (ör. `open .` ile açılan pencereler) bir üst dizine çıkma.
- [x] **Gizli Dosyaları Göster/Gizle** — Yalnız klasör arka planında, gizli dosyaları (`.env`, `.gitignore` vb.) açıp kapatma ve Finder görünümünü tazeleme.

## Faz 5 — Tam Ayarlar Penceresi ve Uzantı Kuralları

Standart macOS Ayarlar penceresini tamamlama (menü çubuğu simgesi yok; Dock üzerinden her zaman erişilebilir).

- [x] Komut bazlı menü görünürlüğü anahtarları (isteğe bağlı **Kalıcı Sil…** dahil).
- [x] **Uzantıya göre görünürlük kuralları** — Seçili dosya komutlarını belirli dosya uzantılarına göre gösterme veya gizleme.
- [x] Varsayılan terminal, **Şununla Aç ›** sabit favoriler, dosya şablonları (ekle/sil/sırala) ve sık kullanılan taşıma hedefleri (ekle/sil/sırala) yönetimi.
- [x] Uzantı etkinleştirme durumu göstergesi ve isteğe bağlı oturum açılışında başlatma (`SMAppService.mainApp`, varsayılan kapalı).

## Faz 6 — Kalite, Paketleme ve Dağıtım

- [x] `Swift Testing` ile çekirdek mantık ve eksik TR/EN çeviri testleri, temiz `SwiftLint`, açık/koyu tema ve iki dilde görsel kontrol.
- [x] `GitHub Actions` macOS CI, DMG + `SHA256SUMS` sürüm betiği, uygulama içi SHA-256 doğrulamalı güncelleyici (Sparkle yok) ve isteğe bağlı CLI yardımcısı (`enable` / `status`).
- [x] [README.tr.md](README.tr.md), [AGENTS.tr.md](AGENTS.tr.md), [CHANGELOG.tr.md](CHANGELOG.tr.md) ve İngilizce eşlerinin derleme, çalıştırma ve test komutlarıyla güncellenmesi.

## Erken Takip Edilecek Temel Riskler

- **İmza ve App Group:** Makinede Apple Development sertifikası yoksa ad-hoc imza her derlemede uygulama kimliğini değiştirir; bu durum Finder uzantı izinlerini sıfırlayabilir ve App Group yetkisini bozabilir. Faz 0’da ilk bunu doğrulamak gerekir.
- **Kademeli Ayarlar Arayüzü:** Ayarlar penceresini Faz 5’e bırakmak yerine Faz 1’den itibaren her fazda ilgili sekmeyle büyütmek, özellikleri canlı test etmeyi kolaylaştırır.
