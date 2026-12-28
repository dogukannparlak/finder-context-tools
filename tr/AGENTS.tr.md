[English](../AGENTS.md) · **Türkçe**

# Finder Context Tools

## Amaç

Finder sağ tık menüsü işlemleri için bir macOS aracı (`FinderSync` uzantısı + Ayarlar penceresi). Güncel özellik kapsamı [future.tr.md](future.tr.md), benzer uygulama araştırması [similar-apps.tr.md](similar-apps.tr.md) dosyasında.

## Depo düzeni

- İngilizce belgeler depo kökünde (`README.md`, `future.md`, `AGENTS.md`, `CHANGELOG.md`) ve `docs/` altında (`docs/similar-apps.md`, `docs/references/`) yer alır.
- Türkçe eşler `tr/` klasöründe (`tr/*.tr.md`) tutulur ve her belgenin üstünde dil geçiş bağlantısı bulunur.

## Proje aşaması

- Depo tasarım ve araştırma belgelerini içerir.
- Uygulama geliştirme istendiğinde uygulama, `FinderSync` uzantısı ve test hedeflerini ekle.
- Hedefler oluşturulduğunda derleme, çalıştırma ve test komutlarını belgele.

## Katkılar

- Proje yapısı, belgeler, sürümleme ve Git kuralları için [proje-baslat skill’ini](../../../../.agents/skills/proje-baslat/SKILL.md) izle.
- İngilizce ve Türkçe belge eşlerini aynı değişiklikte güncelle.
- Yapısal değişikliklerden sonra (yeni hedef, klasör, build/test komutu veya depo kuralı) [agents-md-updater skill’iyle](../../../../.agents/skills/agents-md-updater/SKILL.md) bu dosyaları güncel tut.
- Kodda İngilizce tanımlayıcılar ve gerektiğinde Türkçe yorumlar kullan.
- Kullanıcıya yansıyan değişiklikleri [CHANGELOG.tr.md](CHANGELOG.tr.md) dosyasındaki **Yayımlanmamış** bölümüne ekle.
- Yerel belge bağlantılarını doğrula. Kod değişikliklerinden sonra ilgili derleme ve testleri çalıştır.
- Gizli bilgileri ve kişisel verileri Git’e ekleme.

## Git ve dosya değişiklikleri

- Conventional Commits biçimini kullan.
- Push veya merge öncesinde açık izin al.
- Dosya silmeden veya üzerine yazmadan önce Doğukan’a sor.
