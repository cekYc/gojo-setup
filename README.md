# Zet Setup v0.4.5

Zet Lang v0.4.5 için Windows, Linux ve macOS kurulum paketleri.

## Desteklenen platformlar

| İşletim sistemi | Mimari | Paket |
| --- | --- | --- |
| Windows 10/11 | x64 | `ZetSetup-v0.4.5-windows-x64.zip` |
| Linux | x64 | `ZetSetup-v0.4.5-linux-x64.tar.gz` |
| Linux | ARM64 | `ZetSetup-v0.4.5-linux-arm64.tar.gz` |
| macOS 12+ | Apple Silicon | `ZetSetup-v0.4.5-macos-arm64.tar.gz` |
| macOS 12+ | Intel | `ZetSetup-v0.4.5-macos-x64.tar.gz` |

Tüm platformlarda [Rust stable toolchain](https://rustup.rs/) gereklidir. Zet kaynak kodunu Rust’a dönüştürür ve programı yerel makine koduna derler.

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

Kurulum `${XDG_DATA_HOME:-$HOME/.local/share}/zet` dizinine yapılır ve `~/.local/bin/zet` bağlantısı oluşturulur. `~/.local/bin` PATH üzerinde değilse kurucu eklemeniz gereken satırı gösterir. Root yetkisi gerekmez.

Kurulum yapmadan taşınabilir kullanım da mümkündür:

```sh
./zet ./ornek.zt
```

## Kullanım

```sh
zet dosyaniz.zt
zet --help
zet --version
zet --lsp
```

İlk program çalıştırması Rust bağımlılıklarını derlediği için sonraki çalıştırmalardan daha uzun sürebilir.

## v0.4.5 ile gelenler

- Windows x64, Linux x64/ARM64 ve macOS Intel/Apple Silicon paketleri
- Platformdan bağımsız runtime dizini (`ZET_RUNTIME_DIR`)
- Linux ve macOS için taşınabilir `zet` başlatıcısı
- Yönetici/root izni istemeyen kullanıcı düzeyi kurulum
- Her platform için otomatik derleme, SHA-256 ve GitHub Release varlıkları

Kaynak kod: [cekYc/zet-lang-source](https://github.com/cekYc/zet-lang-source)

Web sitesi: [cekYc/zet-lang](https://github.com/cekYc/zet-lang)
