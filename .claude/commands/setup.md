---
description: Configuración inicial del revisor ENS - comprueba requisitos, prepara scripts y muestra los comandos disponibles.
---

Realiza la configuración inicial de este proyecto. No modifiques ningún proyecto externo.

## 1. Sistema operativo
Detecta el SO con `uname -s` (Darwin = macOS, Linux, MINGW*/MSYS* = Windows con Git Bash) y si es WSL
(`grep -qi microsoft /proc/version`). Muéstralo al usuario.

## 2. Requisitos
Comprueba con `command -v` y muestra una tabla con estado (✅ / ❌) y SOLO la instrucción del SO detectado:

| Herramienta | Obligatoria | macOS | Windows | Linux / WSL |
|---|---|---|---|---|
| `git` + `bash` | Sí | `xcode-select --install` | `winget install Git.Git` (incluye Git Bash) | `sudo apt install git` / `sudo dnf install git` |
| `gitleaks` | Recomendada | `brew install gitleaks` | `scoop install gitleaks` | binario de GitHub Releases |
| `pandoc` | Opcional (PDF) | `brew install pandoc` | `winget install JohnMacFarlane.Pandoc` | `sudo apt install pandoc` |
| Motor PDF | Opcional (PDF) | MacTeX | MiKTeX | `sudo apt install texlive-xetex` |

En Windows, si `bash` no está disponible, avisa de que **los hooks de seguridad bloquearán las herramientas** hasta
instalar Git for Windows (o usar WSL), y detente.

## 3. Preparación
1. Valida que los scripts tienen finales de línea LF: `grep -c $'\r' .claude/hooks/*.sh scripts/*.sh` debe dar 0.
   Si no, indica `git add --renormalize .` (lo corrige `.gitattributes`).
2. Lee `normativa/VERSIONES.md`: si hay fuentes `No verificado`, avisa de que conviene ejecutar `/update-regulations`.
3. Crea el marcador `.claude/.setup-done` con la fecha actual (desactiva el mensaje de bienvenida).

## 4. Mostrar al usuario los comandos disponibles

Muestra exactamente esta tabla:

| Comando | Descripción |
|---|---|
| `/setup` | Configuración inicial y lista de comandos (este comando) |
| `/update-regulations [ens\|cra\|nis2\|a11y\|ai\|all]` | Actualiza la base normativa desde fuentes oficiales |
| `/audit <ruta>` | Revisión completa → `informes/AAAA-MM-DD-<proyecto>.md` |
| `/audit <ruta> --pdf` | Además genera el PDF |
| `/audit <ruta> --only <área>` | Solo un área: `ens`, `cra`, `secrets`, `a11y`, `quality`, `ai` |

Y recuerda:
- Para revisar un proyecto fuera de esta carpeta, arranca con `claude --add-dir <ruta>` o usa `/add-dir <ruta>`.
- Los ficheros `.env`, claves y certificados **no se leen nunca** (política de privacidad del revisor).

## 5. Siguiente paso
Termina con un único paso recomendado según el estado: instalar lo que falte, ejecutar `/update-regulations`, o
lanzar `/audit <ruta>`.
