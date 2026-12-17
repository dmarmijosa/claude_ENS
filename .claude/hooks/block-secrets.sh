#!/usr/bin/env bash
# PreToolUse hook: impide que cualquier herramienta acceda a ficheros de secretos.
# Multiplataforma: macOS, Linux y Windows (Git Bash / WSL). Sin dependencias (no requiere jq).
# Entrada: JSON del evento por stdin. Salida: exit 2 + mensaje en stderr para bloquear.
# Defensa "best effort": complementa (no sustituye) las reglas deny de settings.json.
set -uo pipefail

# Falla en modo seguro: si faltan utilidades básicas, bloquea en lugar de dejar pasar.
for dep in tr sed grep head; do
  if ! command -v "$dep" >/dev/null 2>&1; then
    echo "BLOQUEADO: el hook de secretos no encuentra '$dep'. En Windows instala Git for Windows (incluye Git Bash)." >&2
    exit 2
  fi
done

# JSON en una sola línea.
input="$(tr '\r\n' '  ')"

json_str() { # extrae el valor string de una clave: json_str <clave> <texto>
  printf '%s' "$2" | sed -nE "s/.*\"$1\"[[:space:]]*:[[:space:]]*\"(([^\"\\\\]|\\\\.)*)\".*/\1/p" | head -n1
}

tool="$(json_str tool_name "$input")"

# Solo se inspeccionan campos que son rutas o comandos. NO se inspeccionan:
# - content / old_string / new_string (lo que se escribe puede mencionar process.env legítimamente)
# - description (texto libre) ni el pattern de Grep (es texto a buscar, no una ruta; en Glob sí es ruta)
targets=""
for key in file_path path notebook_path glob command; do
  value="$(json_str "$key" "$input")"
  [[ -n "$value" ]] && targets+="$value"$'\n'
done
if [[ "$tool" == "Glob" ]]; then
  targets+="$(json_str pattern "$input")"$'\n'
fi
[[ -z "${targets//[$'\n ']/}" ]] && exit 0

block() {
  echo "BLOQUEADO por política de privacidad del revisor ENS: '$1'. No intentes leerlo por otra vía; registra el elemento como 'no revisado por política de privacidad'." >&2
  exit 2
}

# Comandos Bash de solo metadatos permitidos aunque mencionen .env
# (sin encadenamientos, redirecciones ni sustituciones).
if [[ "$tool" == "Bash" ]]; then
  cmd="$(json_str command "$input")"
  if ! grep -qE '[;&|<>`]|\$\(' <<<"$cmd"; then
    if grep -qE '^[[:space:]]*(git[[:space:]]+(ls-files|check-ignore)|ls|test|\[)([[:space:]]|$)' <<<"$cmd"; then
      exit 0
    fi
    if grep -qE '^[[:space:]]*git[[:space:]]+log([[:space:]]|$)' <<<"$cmd" &&
       ! grep -qE '(^|[[:space:]])(-p|-u|--patch|--full-diff|-G|-S)([[:space:]=]|$)' <<<"$cmd"; then
      exit 0
    fi
  fi
fi

# 1) Ficheros .env* en contexto de ruta: inicio, '/', '\' (Windows), espacio, comillas o '='.
while IFS= read -r token; do
  [[ -z "$token" ]] && continue
  name=".env${token#*.env}"
  if [[ ! "$name" =~ ^\.env\.(example|sample|template|dist)$ ]]; then
    block "$name"
  fi
done < <(grep -oE "(^|[/\\\\[:space:]\"'=])\.env[A-Za-z0-9._-]*" <<<"$targets" || true)

# 2) Claves, certificados y credenciales.
match="$(grep -oiE "[A-Za-z0-9._*-]*(\.(pem|key|p12|pfx|jks|keystore)|id_(rsa|ed25519|ecdsa)[A-Za-z0-9._-]*|credentials\.json|service-account[A-Za-z0-9._-]*\.json)([^A-Za-z0-9]|$)" <<<"$targets" | head -n1 || true)"
[[ -n "$match" ]] && block "$match"

exit 0
