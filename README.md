# Zet Setup v0.4.0

Zet Lang v0.4.0 için Windows x64 kurulum ve taşınabilir kullanım paketi.

## Gereksinimler

- Windows 10 veya 11 (x64)
- [Rust stable toolchain](https://rustup.rs/) (`cargo` komutu PATH üzerinde olmalı)

Zet kaynak kodunu Rust'a dönüştürür ve programı yerel makine koduna derler. Bu nedenle Rust yalnızca Zet derleyicisini geliştirmek için değil, Zet programlarını çalıştırmak için de gereklidir.

## Kurulum

1. İndirdiğiniz ZIP dosyasını tamamen çıkartın.
2. `kurulum.bat` dosyasını çalıştırın. Yönetici yetkisi gerekmez.
3. Yeni bir CMD veya PowerShell penceresi açın.
4. Kurulumu doğrulayın:

```powershell
zet --version
```

Kurulum `%LOCALAPPDATA%\Programs\Zet` dizinine yapılır ve bu dizin yalnızca mevcut kullanıcının PATH değişkenine eklenir.

## Kullanım

Bir Zet programını çalıştırmak için:

```powershell
zet dosyaniz.zt
```

Paket klasöründen kurulum yapmadan da kullanabilirsiniz:

```powershell
.\zet.bat .\ornek.zt
```

İlk çalıştırma Rust bağımlılıklarını hazırlayıp derlediği için sonraki çalıştırmalardan daha uzun sürebilir.

Diğer komutlar:

```powershell
zet --help
zet --version
zet --lsp
```

## v0.4 ile gelenler

- `T!`, `error`, `?` ve `catch` ile hata yönetimi
- `import` ile çok dosyalı projeler ve standart modüller
- Struct, dizi mutasyonu ve `match`
- `@get` / `@post` ile HTTP yönlendirme ve SQLite desteği
- Gerçek zamanlı taint, scope ve determinizm tanıları sunan LSP önizlemesi
- Dış girdileri `Untrusted` kabul eden derleme zamanı taint analizi

Kaynak kod: [cekYc/zet-lang-source](https://github.com/cekYc/zet-lang-source)

Web sitesi: [cekYc/zet-lang](https://github.com/cekYc/zet-lang)
