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

set "USER_FILE=%~f1"
if not exist "%USER_FILE%" goto :no_file

where cargo >nul 2>&1
if errorlevel 1 goto :no_rust

pushd "%RUNTIME_DIR%"
"%COMPILER%" "%USER_FILE%" %2 %3 %4 %5 %6 %7 %8 %9
set "EXIT_CODE=%ERRORLEVEL%"
popd
exit /b %EXIT_CODE%

:compiler_command
pushd "%RUNTIME_DIR%"
"%COMPILER%" %1
set "EXIT_CODE=%ERRORLEVEL%"
popd
exit /b %EXIT_CODE%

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

:no_file
echo [ZET HATA] Dosya bulunamadi: "%USER_FILE%"
exit /b 1
