#!/usr/bin/env bash
# Convierte un informe Markdown a PDF en local (nada se envía fuera).
# Multiplataforma: macOS, Linux, Windows (Git Bash / WSL).
# Uso: bash scripts/to-pdf.sh informes/2026-12-17-proyecto.md
set -euo pipefail

src="${1:?Uso: bash scripts/to-pdf.sh <informe.md>}"
out="${src%.md}.pdf"

command -v pandoc >/dev/null 2>&1 || {
  echo "ERROR: falta pandoc. macOS: brew install pandoc | Windows: winget install JohnMacFarlane.Pandoc | Linux: apt/dnf install pandoc" >&2
  exit 1
}

opts=(--toc -V lang=es -V geometry:margin=2cm -V colorlinks=true)
if command -v xelatex >/dev/null 2>&1; then
  engine=xelatex   # fuente por defecto de LaTeX (Latin Modern): disponible en cualquier SO
elif command -v weasyprint >/dev/null 2>&1; then
  engine=weasyprint
elif command -v wkhtmltopdf >/dev/null 2>&1; then
  engine=wkhtmltopdf
else
  echo "ERROR: falta un motor PDF: xelatex (MacTeX / MiKTeX / texlive-xetex), weasyprint o wkhtmltopdf" >&2
  exit 1
fi

pandoc "$src" -o "$out" --pdf-engine="$engine" "${opts[@]}"
echo "PDF generado: $out"
