# Zet Setup v0.5.0

Zet Lang v0.5.0 için Windows, Linux ve macOS kullanıcı paketleri.

## Desteklenen platformlar

| İşletim sistemi | Mimari | Paket |
| --- | --- | --- |
| Windows 10/11 | x64 | `ZetSetup-v0.5.0-windows-x64.zip` |
| Linux | x64 | `ZetSetup-v0.5.0-linux-x64.tar.gz` |
| Linux | ARM64 | `ZetSetup-v0.5.0-linux-arm64.tar.gz` |
| macOS 12+ | Apple Silicon | `ZetSetup-v0.5.0-macos-arm64.tar.gz` |
| macOS 12+ | Intel | `ZetSetup-v0.5.0-macos-x64.tar.gz` |

Tüm platformlarda [Rust stable toolchain](https://rustup.rs/) gereklidir. Zet, kaynak kodunu Rust üzerinden yerel makine koduna derler.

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

## v0.5 proje akışı

```sh
zet new merhaba
cd merhaba
zet run
zet build
```

`zet new`, `zet.toml` manifestini ve `src/main.zt` giriş dosyasını oluşturur. `zet run` projeyi derleyip çalıştırır. `zet build` yerel ikiliyi `.zet/bin/` altında üretir.

Mevcut tek dosyalı kullanım korunur:

```sh
zet dosyaniz.zt
zet run dosyaniz.zt
zet --help
zet --version
zet --lsp
```

Her projenin üretilen Rust kaynağı ve Cargo hedefleri kendi `.zet/` dizininde tutulur. Böylece iki Zet projesinin derleme dosyaları birbiriyle çakışmaz. İlk derleme bağımlılıklar nedeniyle sonraki çalıştırmalardan daha uzun sürebilir.

## v0.5.0 ile gelenler

- `zet new`, `zet run` ve `zet build` komutları
- `zet.toml` tabanlı proje tanımı
- Projeye özel `.zet/runtime`, `.zet/target` ve `.zet/bin` dizinleri
- Eski `zet dosya.zt` kullanımına geriye dönük uyumluluk
- Windows x64, Linux x64/ARM64 ve macOS Intel/Apple Silicon paketleri

Kaynak kod: [cekYc/zet-lang-source](https://github.com/cekYc/zet-lang-source)

Web sitesi: [cekYc/zet-lang](https://github.com/cekYc/zet-lang)
