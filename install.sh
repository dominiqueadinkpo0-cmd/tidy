#!/usr/bin/env bash
# Installation de tidy — n'importe quel Unix avec bash + coreutils.
set -e

PREFIX="${PREFIX:-$HOME/.local/bin}"
mkdir -p "$PREFIX"
cp "$(cd "$(dirname "$0")" && pwd)/tidy" "$PREFIX/tidy"
chmod +x "$PREFIX/tidy"

echo "✓ tidy installé dans $PREFIX/tidy"
case ":$PATH:" in
  *":$PREFIX:"*) ;;
  *) echo "  Ajoute au PATH si besoin : export PATH=\"$PREFIX:\$PATH\"" ;;
esac
echo "Essayez : tidy --help"
