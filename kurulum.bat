@echo off
setlocal EnableExtensions
chcp 65001 >nul
title Zet Lang v0.6.0 Kurulum
color 0A

set "SOURCE_DIR=%~dp0"
set "TARGET_DIR=%LOCALAPPDATA%\Programs\Zet"

echo ==========================================
echo         ZET LANG v0.6.0 KURULUM
echo ==========================================
echo.

echo [1/5] Gereksinimler kontrol ediliyor...
where cargo >nul 2>&1
if errorlevel 1 goto :no_rust
where git >nul 2>&1
if errorlevel 1 goto :no_git

if not exist "%SOURCE_DIR%bin\zet-compiler.exe" goto :broken_package
if not exist "%SOURCE_DIR%runtime\Cargo.toml" goto :broken_package
if not exist "%SOURCE_DIR%zet.bat" goto :broken_package
echo       Rust, Git ve paket dosyalari hazir.

echo [2/5] Kurulum klasoru hazirlaniyor...
if not exist "%TARGET_DIR%" mkdir "%TARGET_DIR%"
if errorlevel 1 goto :install_error

echo [3/5] Zet dosyalari kopyalaniyor...
xcopy /E /I /Y "%SOURCE_DIR%bin" "%TARGET_DIR%\bin" >nul
if errorlevel 1 goto :install_error
xcopy /E /I /Y "%SOURCE_DIR%runtime" "%TARGET_DIR%\runtime" >nul
if errorlevel 1 goto :install_error
copy /Y "%SOURCE_DIR%zet.bat" "%TARGET_DIR%\zet.bat" >nul
if errorlevel 1 goto :install_error
if exist "%SOURCE_DIR%ornek.zt" copy /Y "%SOURCE_DIR%ornek.zt" "%TARGET_DIR%\ornek.zt" >nul
if exist "%SOURCE_DIR%README.md" copy /Y "%SOURCE_DIR%README.md" "%TARGET_DIR%\README.md" >nul
if exist "%SOURCE_DIR%LICENSE" copy /Y "%SOURCE_DIR%LICENSE" "%TARGET_DIR%\LICENSE" >nul

echo [4/5] Kullanici PATH degiskeni guncelleniyor...
powershell -NoProfile -ExecutionPolicy Bypass -Command "$target=[IO.Path]::GetFullPath('%TARGET_DIR%').TrimEnd('\'); $current=[Environment]::GetEnvironmentVariable('Path','User'); $entries=@($current -split ';' ^| Where-Object { $_ -and $_.TrimEnd('\') -ne $target }); [Environment]::SetEnvironmentVariable('Path', (($entries + $target) -join ';'), 'User')"
if errorlevel 1 goto :install_error

echo [5/5] Kurulum dogrulaniyor...
"%TARGET_DIR%\bin\zet-compiler.exe" --version
if errorlevel 1 goto :install_error

echo.
echo ==========================================
echo       KURULUM BASARIYLA TAMAMLANDI
echo ==========================================
echo.
echo Kurulum dizini:
echo   %TARGET_DIR%
echo.
echo Yeni bir terminal acip su komutlari kullanin:
echo   zet --version
echo   zet new merhaba
echo   cd merhaba ^&^& zet run
echo   zet "%TARGET_DIR%\ornek.zt"
echo.
echo Not: Ilk program calistirmasi Rust bagimliliklarini
echo derleyecegi icin sonraki calistirmalardan uzun surebilir.
echo.
pause
exit /b 0

:no_rust
color 0C
echo.
echo [HATA] Rust bulunamadi.
echo Zet programlari yerel makine koduna derlemek icin Rust gerektirir.
echo https://rustup.rs adresinden Rust'i kurup bu dosyayi yeniden calistirin.
start "" "https://rustup.rs/"
echo.
pause
exit /b 1

:no_git
color 0C
echo.
echo [HATA] Git bulunamadi.
echo Zet paket yoneticisi Git depolarini kullanir.
echo https://git-scm.com adresinden Git'i kurup bu dosyayi yeniden calistirin.
start "" "https://git-scm.com/download/win"
echo.
pause
exit /b 1

:broken_package
color 0C
echo.
echo [HATA] Paket eksik veya bozuk.
echo ZIP arsivini tamamen cikardiktan sonra kurulum.bat'i yeniden calistirin.
echo.
pause
exit /b 1

:install_error
color 0C
echo.
echo [HATA] Kurulum tamamlanamadi.
echo Hedef klasor: %TARGET_DIR%
echo Dosya izinlerini kontrol edip tekrar deneyin.
echo.
pause
exit /b 1
