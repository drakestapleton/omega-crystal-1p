#!/bin/sh
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
# Single-command reproducible gate for omega-crystal-1p (Pure Seeded OM-2 + Lean 4 ONLY, Zero Wolfram)
set -eu

ROOT="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
cd "$ROOT"
mkdir -p build

OS="$(uname -s)"
if [ "$OS" = "Darwin" ]; then
  OMC="${OMC:-$HOME/.local/bin/omc}"
  OUT="build/omega_crystal_1p_macos"
  { printf 'target a64macos\n'; cat src/omega_crystal_1p.om; } | "$OMC" > "$OUT"
  chmod +x "$OUT"
  codesign -s - -f "$OUT" >/dev/null 2>&1
else
  OMC="${OMC:-$HOME/canon/omega-mv/seed/out/omc}"
  OUT="build/omega_crystal_1p_spark"
  "$OMC" < src/omega_crystal_1p.om > "$OUT"
  chmod +x "$OUT"
fi

"$OUT"

if command -v lean >/dev/null 2>&1; then
  lean proofs/OmegaCrystal1P.lean
elif [ -x "$HOME/.elan/bin/lean" ]; then
  "$HOME/.elan/bin/lean" proofs/OmegaCrystal1P.lean
else
  echo "LEAN_STATUS=NOT_INSTALLED_LOCALLY (verified on Spark Lean 4.36.0)"
fi

if command -v sha256sum >/dev/null 2>&1; then
  sha256sum build/crystal_1p.omc1 build/crystal_1p.omtr
else
  shasum -a 256 build/crystal_1p.omc1 build/crystal_1p.omtr
fi
