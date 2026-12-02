#!/usr/bin/env bash
# Compila la versión pública (sin teléfono) de los dos CV desde ../cv y la deja en public/cv/.
# Uso: npm run cv
set -euo pipefail
cd "$(dirname "$0")/.."
CV_DIR="../cv"
mkdir -p public/cv
typst compile --root "$CV_DIR" --font-path "$CV_DIR/fonts" --input publico=true "$CV_DIR/cv_industria.typ" public/cv/luis-bertel-cv-backend.pdf
typst compile --root "$CV_DIR" --font-path "$CV_DIR/fonts" --input publico=true "$CV_DIR/cv_academico.typ" public/cv/luis-bertel-cv-docente.pdf
for f in public/cv/*.pdf; do
  if pdftotext "$f" - | grep -q '320 797'; then echo "ERROR: $f contiene el teléfono" >&2; exit 1; fi
  echo "$f: $(pdfinfo "$f" | awk '/^Pages/ {print $2}') páginas"
done
