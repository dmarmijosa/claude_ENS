#!/usr/bin/env bash
# Escaneo local de secretos con gitleaks. Devuelve SOLO metadatos (regla, archivo, línea, commit).
# Los valores nunca salen de esta máquina ni llegan al modelo.
# Multiplataforma: macOS, Linux, Windows (Git Bash / WSL). No requiere jq.
# Uso: bash scripts/secrets-scan.sh /ruta/al/proyecto
set -euo pipefail

target="${1:?Uso: bash scripts/secrets-scan.sh <ruta-proyecto>}"
[[ -d "$target" ]] || { echo "ERROR: no existe el directorio $target" >&2; exit 1; }

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
tmpl="$here/gitleaks-report.tmpl"

if ! command -v gitleaks >/dev/null 2>&1; then
  echo "AVISO: gitleaks no está instalado. Escaneo de secretos omitido."
  echo "  macOS: brew install gitleaks | Windows: scoop install gitleaks | Linux: binario de https://github.com/gitleaks/gitleaks/releases"
  exit 0
fi

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

# Ejecuta gitleaks (dir|git) y emite solo metadatos.
scan() {
  local mode="$1" out="$tmp/$1.txt"
  # 1º intento: plantilla propia (solo campos sin contenido sensible).
  if gitleaks "$mode" "$target" --redact --no-banner --exit-code 0 \
       --report-format template --report-template "$tmpl" --report-path "$out" >/dev/null 2>&1; then
    if [[ -s "$out" ]]; then cat "$out"; else echo "- sin hallazgos"; fi
    return
  fi
  # 2º intento (gitleaks antiguo sin plantillas): JSON redactado.
  gitleaks "$mode" "$target" --redact --no-banner --exit-code 0 \
    --report-format json --report-path "$tmp/$mode.json" >/dev/null 2>&1 || true
  if [[ ! -s "$tmp/$mode.json" ]] || ! grep -q '"RuleID"' "$tmp/$mode.json"; then
    echo "- sin hallazgos"
  elif command -v jq >/dev/null 2>&1; then
    jq -r '.[] | "- regla=\(.RuleID) | archivo=\(.File):\(.StartLine) | commit=\(.Commit // "") | fecha=\(.Date // "-")"' "$tmp/$mode.json"
  else
    echo "- $(grep -c '"RuleID"' "$tmp/$mode.json") hallazgos (actualiza gitleaks o instala jq para ver el detalle)"
  fi
}

echo "## Secretos en el árbol de trabajo (gitleaks dir)"
scan dir

if git -C "$target" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  echo
  echo "## Secretos en el historial de Git (gitleaks git)"
  scan git

  echo
  echo "## Ficheros .env versionados alguna vez"
  found="$(git -C "$target" log --all --name-only --format= 2>/dev/null \
    | grep -E '(^|/)\.env([.][A-Za-z0-9_-]+)?$' \
    | grep -vE '\.env\.(example|sample|template|dist)$' | sort -u || true)"
  if [[ -n "$found" ]]; then printf '%s\n' "$found" | sed 's/^/- /'; else echo "- ninguno"; fi

  echo
  echo "## ¿.env ignorado por Git?"
  if git -C "$target" check-ignore -q .env 2>/dev/null; then echo "- sí"; else echo "- NO (revisar .gitignore)"; fi
fi
