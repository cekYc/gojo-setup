# Zet Setup v0.6.5

Zet Lang v0.6.5 için Windows, Linux ve macOS kullanıcı paketleri.

## Desteklenen platformlar

| İşletim sistemi | Mimari | Paket |
| --- | --- | --- |
| Windows 10/11 | x64 | `ZetSetup-v0.6.5-windows-x64.zip` |
| Linux | x64 | `ZetSetup-v0.6.5-linux-x64.tar.gz` |
| Linux | ARM64 | `ZetSetup-v0.6.5-linux-arm64.tar.gz` |
| macOS 12+ | Apple Silicon | `ZetSetup-v0.6.5-macos-arm64.tar.gz` |
| macOS 12+ | Intel | `ZetSetup-v0.6.5-macos-x64.tar.gz` |

Tüm platformlarda [Rust stable toolchain](https://rustup.rs/) ve [Git](https://git-scm.com/) gereklidir. Zet kaynak kodunu Rust üzerinden yerel makine koduna derler; paket yöneticisi bağımlılıkları Git depolarından çözer. `zet publish` için ayrıca isteğe bağlı [GitHub CLI](https://cli.github.com/) oturumu veya bir registry token kullanılabilir.

## Windows kurulumu

1. ZIP arşivini tamamen çıkartın.
2. `kurulum.bat` dosyasını çalıştırın. Yönetici izni gerekmez.
3. Yeni bir CMD veya PowerShell penceresi açın.
4. `zet --version` komutuyla kurulumu doğrulayın.

Kurulum `%LOCALAPPDATA%\Programs\Zet` dizinine yapılır.

## Linux ve macOS kurulumu

Arşivi çıkartıp aşağıdaki komutları çalıştırın:

```sh
chmod +x install.sh zet bin/zet-compiler
./install.sh
```

Kurulum `${XDG_DATA_HOME:-$HOME/.local/share}/zet` dizinine yapılır ve `~/.local/bin/zet` bağlantısı oluşturulur. Root yetkisi gerekmez.

Kurulum yapmadan taşınabilir kullanım da mümkündür:

```sh
./zet ./ornek.zt
```

## v0.6.5 proje, kayıt ve paket akışı

```sh
zet new merhaba
cd merhaba
zet run
zet build
```

`zet new`, `zet.toml` manifestini ve `src/main.zt` giriş dosyasını oluşturur. `zet run` projeyi derleyip çalıştırır. `zet build` yerel ikiliyi `.zet/bin/` altında üretir.

GitHub üzerindeki bir Zet paketini ekleyip kullanmak için:

```sh
zet search json
zet add paket_adi@^1.0
zet install
zet update paket_adi
zet remove paket_adi
```

Paketin adı kendi `zet.toml` manifestinden alınır. Çözülmüş doğrudan ve geçişli bağımlılıklar commit ve SHA-256 özetiyle `zet.lock` dosyasına kilitlenir. `zet.toml` ile `zet.lock` depoya eklenmeli, `.zet/` eklenmemelidir. Kayıtlı olmayan depolar `zet add sahip/depo@surum` biçimiyle doğrudan kullanılabilir.

Paket yayınını ağ yazımı olmadan doğrulamak ve ardından merkezi kayda göndermek için:

```sh
gh auth login
zet publish --dry-run
zet publish
```

`zet publish` için GitHub CLI oturumu veya `ZET_REGISTRY_TOKEN` gerekir. v0.6.5 kişisel GitHub depolarını destekler; issue isteğini açan kullanıcı depo sahibiyle aynı olmalıdır.

Mevcut tek dosyalı kullanım korunur:

```sh
zet dosyaniz.zt
zet run dosyaniz.zt
zet --help
zet --version
zet --lsp
```

Her projenin üretilen Rust kaynağı ve Cargo hedefleri kendi `.zet/` dizininde tutulur. Böylece iki Zet projesinin derleme dosyaları birbiriyle çakışmaz. İlk derleme bağımlılıklar nedeniyle sonraki çalıştırmalardan daha uzun sürebilir.

## v0.6.5 ile gelenler

- Merkezi paket kaydı ve ada göre `zet add`
- `zet search` ile paket keşfi
- `zet publish` ve yazımsız `--dry-run` doğrulaması
- GitHub Actions üzerinde sahiplik, tag, commit, manifest ve checksum onayı
- Değiştirilemeyen yayın sürümleri ve ilk yayıncıya paket adı tahsisi
- `zet add`, `zet remove`, `zet install` ve `zet update` komutları
- SemVer etiketlerinden Git tabanlı paket çözümleme
- Commit ve SHA-256 içeren yeniden üretilebilir `zet.lock`
- Geçişli bağımlılıklar, çakışma denetimi ve paket importları
- Makine genelinde ortak Git önbelleği ve projeye özel `.zet/packages`
- v0.5 proje akışıyla ve eski `zet dosya.zt` kullanımıyla geriye dönük uyumluluk
- Windows x64, Linux x64/ARM64 ve macOS Intel/Apple Silicon paketleri

Kaynak kod: [cekYc/zet-lang-source](https://github.com/cekYc/zet-lang-source)

Web sitesi: [cekYc/zet-lang](https://github.com/cekYc/zet-lang)
