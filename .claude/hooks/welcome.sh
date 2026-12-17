#!/usr/bin/env bash
# SessionStart hook: en la primera sesión (sin .claude/.setup-done) muestra los comandos disponibles.
# Multiplataforma (macOS, Linux, Windows con Git Bash / WSL). Sin dependencias.
set -uo pipefail

marker="${CLAUDE_PROJECT_DIR:-.}/.claude/.setup-done"
[[ -f "$marker" ]] && exit 0

# Texto estático sin comillas: se puede insertar en JSON tal cual (\n = salto de línea).
msg='🛡️ Revisor ENS — primera sesión. Comandos disponibles:\n  /setup                        Configuración inicial y lista de comandos (ejecútalo primero)\n  /update-regulations [ámbito]  Actualiza la base normativa (ens|cra|nis2|a11y|ai|all)\n  /audit <ruta> [--pdf] [--only ens|cra|secrets|a11y|quality|ai]  Revisa un proyecto y genera el informe'
ctx='Es la primera sesión de este proyecto (no existe .claude/.setup-done). Si el usuario saluda o pregunta qué hacer, recomiéndale ejecutar /setup y muéstrale los comandos:\n'

printf '{"systemMessage":"%s","hookSpecificOutput":{"hookEventName":"SessionStart","additionalContext":"%s%s"}}\n' \
  "$msg" "$ctx" "$msg"
