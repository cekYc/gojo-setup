@echo off
setlocal EnableExtensions
chcp 65001 >nul

set "ZET_HOME=%~dp0"
set "RUNTIME_DIR=%ZET_HOME%runtime"
set "COMPILER=%ZET_HOME%bin\zet-compiler.exe"
set "ZET_RUNTIME_DIR=%RUNTIME_DIR%"

if not exist "%COMPILER%" goto :no_compiler
if not exist "%RUNTIME_DIR%\Cargo.toml" goto :no_runtime

if "%~1"=="" goto :help
if /I "%~1"=="--help" goto :compiler_command
if /I "%~1"=="-h" goto :compiler_command
if /I "%~1"=="--version" goto :compiler_command
if /I "%~1"=="-V" goto :compiler_command
if /I "%~1"=="--lsp" goto :compiler_command
if /I "%~1"=="new" goto :compiler_command
if /I "%~1"=="search" goto :compiler_command
if /I "%~1"=="add" goto :package_command
if /I "%~1"=="remove" goto :package_command
if /I "%~1"=="install" goto :package_command
if /I "%~1"=="update" goto :package_command
if /I "%~1"=="publish" goto :package_command

where cargo >nul 2>&1
if errorlevel 1 goto :no_rust

goto :compiler_command

:package_command
where git >nul 2>&1
if errorlevel 1 goto :no_git

:compiler_command
"%COMPILER%" %*
exit /b %ERRORLEVEL%

:help
"%COMPILER%" --help
exit /b %ERRORLEVEL%

:no_compiler
echo [ZET HATA] Derleyici bulunamadi: "%COMPILER%"
echo Paketi yeniden indirip tamamen cikarin.
exit /b 1

:no_runtime
echo [ZET HATA] Runtime bulunamadi: "%RUNTIME_DIR%"
echo Paketi yeniden indirip tamamen cikarin.
exit /b 1

:no_rust
echo [ZET HATA] Rust/Cargo bulunamadi.
echo https://rustup.rs adresinden Rust'i kurun ve yeni bir terminal acin.
exit /b 1

:no_git
echo [ZET HATA] Git bulunamadi.
echo Paket komutlari icin https://git-scm.com adresinden Git kurun.
exit /b 1
