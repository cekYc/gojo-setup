#!/bin/sh
set -eu

VERSION=0.6.0
PACKAGE_DIR=$(CDPATH= cd -P -- "$(dirname -- "$0")" >/dev/null 2>&1 && pwd)
DATA_ROOT=${XDG_DATA_HOME:-"$HOME/.local/share"}
BIN_ROOT=${XDG_BIN_HOME:-"$HOME/.local/bin"}
TARGET_DIR=$DATA_ROOT/zet

case "$(uname -s)" in
  Linux) PLATFORM=Linux ;;
  Darwin) PLATFORM=macOS ;;
  *)
    echo "[HATA] Bu kurucu yalnızca Linux ve macOS üzerinde çalışır." >&2
    exit 1
    ;;
esac

if ! command -v cargo >/dev/null 2>&1; then
  echo "[HATA] Rust stable bulunamadı. Önce https://rustup.rs adresinden Rust kurun." >&2
  exit 1
fi

if ! command -v git >/dev/null 2>&1; then
  echo "[HATA] Git bulunamadı. Paket yöneticisi için https://git-scm.com adresinden Git kurun." >&2
  exit 1
fi

for required in bin/zet-compiler runtime/Cargo.toml zet; do
  if [ ! -e "$PACKAGE_DIR/$required" ]; then
    echo "[HATA] Paket eksik veya bozuk: $required" >&2
    exit 1
  fi
done

echo "Zet Lang v$VERSION kuruluyor ($PLATFORM / $(uname -m))..."
mkdir -p "$TARGET_DIR/bin" "$TARGET_DIR/runtime" "$BIN_ROOT"

cp "$PACKAGE_DIR/bin/zet-compiler" "$TARGET_DIR/bin/zet-compiler"
cp "$PACKAGE_DIR/zet" "$TARGET_DIR/zet"
cp -R "$PACKAGE_DIR/runtime/." "$TARGET_DIR/runtime/"

for optional in README.md LICENSE VERSION ornek.zt; do
  if [ -f "$PACKAGE_DIR/$optional" ]; then
    cp "$PACKAGE_DIR/$optional" "$TARGET_DIR/$optional"
  fi
done

chmod +x "$TARGET_DIR/bin/zet-compiler" "$TARGET_DIR/zet"
ln -sfn "$TARGET_DIR/zet" "$BIN_ROOT/zet"

if command -v xattr >/dev/null 2>&1; then
  xattr -dr com.apple.quarantine "$TARGET_DIR" 2>/dev/null || true
fi

"$TARGET_DIR/bin/zet-compiler" --version

echo
echo "Kurulum tamamlandı: $TARGET_DIR"
case ":$PATH:" in
  *":$BIN_ROOT:"*)
    echo "Yeni bir terminal açıp 'zet --version' komutunu çalıştırın."
    ;;
  *)
    echo "Komut dizininiz PATH üzerinde değil. Kabuk profilinize şunu ekleyin:"
    echo "  export PATH=\"$BIN_ROOT:\$PATH\""
    ;;
esac
