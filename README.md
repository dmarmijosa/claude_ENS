# 🛡️ Revisor ENS — Sistema de subagentes para Claude Code

> 🇪🇸 🇪🇺 Revisión automática de código **multilenguaje** frente al **Esquema Nacional de Seguridad (ENS)**,
> el **Cyber Resilience Act**, **NIS2**, **accesibilidad web y móvil** y **buenas prácticas de programación**.

![Claude Code](https://img.shields.io/badge/Claude_Code-subagentes-D97757?logo=anthropic&logoColor=white)
![ENS](https://img.shields.io/badge/ENS-RD_311%2F2022-C60B1E)
![CRA](https://img.shields.io/badge/UE-CRA_2024%2F2847-003399)
![WCAG](https://img.shields.io/badge/WCAG-2.1_AA-005A9C)
![Lenguajes](https://img.shields.io/badge/lenguajes-todos-2ea44f)
![SO](https://img.shields.io/badge/SO-macOS%20%7C%20Linux%20%7C%20Windows-555)

---

## 📑 Índice
- [✨ Qué hace](#-qué-hace)
- [🧠 Arquitectura](#-arquitectura)
- [🤖 Subagentes](#-subagentes)
- [📋 Requisitos](#-requisitos)
- [🚀 Instalación](#-instalación)
- [▶️ Uso](#️-uso)
- [🔐 Privacidad](#-privacidad)
- [📚 Normativa](#-normativa)
- [📄 Informe](#-informe)
- [🗂️ Estructura](#️-estructura)
- [⚠️ Limitaciones](#️-limitaciones)
- [🛣️ Hoja de ruta](#️-hoja-de-ruta)

---

## ✨ Qué hace

| | Área | Descripción |
|---|---|---|
| 🏛️ | **ENS** | Medidas del RD 311/2022 verificables en código: control de acceso, registro de actividad, criptografía, comunicaciones, desarrollo seguro |
| 🇪🇺 | **CRA / NIS2** | Requisitos esenciales del Reglamento (UE) 2024/2847, SBOM, gestión de vulnerabilidades, cadena de suministro |
| 🖥️ | **Backend** | Inyecciones, autenticación, autorización, TLS, configuración segura |
| 🎨 | **Frontend y móvil** | XSS, CSP, almacenamiento de tokens, variables expuestas en el bundle, Android/iOS/Flutter/React Native |
| 🔑 | **Secretos** | Gitleaks en local con `--redact` y revisión de cómo se consume la configuración, **sin leer `.env`** |
| ♿ | **Accesibilidad** | WCAG 2.1 AA / EN 301 549 (RD 1112/2018, Ley 11/2023) en web y móvil |
| 🤖 | **Proyectos con IA** | Aserciones y validación de salidas del modelo, evals, OWASP Top 10 LLM, Reglamento de IA (UE) 2024/1689 |
| 🧹 | **Calidad** | Patrones de diseño, arquitectura, SOLID, legibilidad, testabilidad |
| 📄 | **Informe** | Markdown versionable + PDF opcional generado en local |

---

## 🧠 Arquitectura

```mermaid
flowchart TD
    U["👤 /audit ruta-proyecto"] --> O["🎯 Orquestador<br/>(comando /audit)"]
    O --> D["🔍 Detección de stack"]
    O --> G["🔑 secrets-scan.sh<br/>gitleaks local --redact"]
    D --> P{{"⚡ Subagentes en paralelo"}}
    G --> S
    P --> B["🏛️ ens-backend-reviewer"]
    P --> F["🎨 ens-frontend-reviewer"]
    P --> C["🇪🇺 eu-cra-reviewer"]
    P --> S["🔑 secrets-reviewer"]
    P --> A["♿ a11y-reviewer"]
    P --> Q["🧹 quality-reviewer"]
    P -.->|si usa IA| I["🤖 ai-reviewer"]
    B & F & C & S & A & Q & I --> R["📝 report-writer"]
    R --> MD["📄 informe.md"]
    R -.->|--pdf| PDF["📕 informe.pdf"]
    N[("📚 normativa/<br/>base versionada")] -.-> B & F & C & A
```

---

## 🤖 Subagentes

| Agente | Se ejecuta | Prefijo |
|---|---|---|
| 🏛️ `ens-backend-reviewer` | Si hay backend o IaC | `ENS-BE-` |
| 🎨 `ens-frontend-reviewer` | Si hay frontend web o app móvil | `ENS-FE-` |
| 🇪🇺 `eu-cra-reviewer` | Siempre | `CRA-` |
| 🔑 `secrets-reviewer` | Siempre | `SEC-` |
| ♿ `a11y-reviewer` | Si hay UI web o móvil | `A11Y-` |
| 🧹 `quality-reviewer` | Siempre | `QA-` |
| 🤖 `ai-reviewer` | Si se detecta uso de IA/ML | `AI-` |
| 📝 `report-writer` | Al final | — |

> 💡 El orquestador es el comando `/audit` (en Claude Code, los subagentes no pueden lanzar otros subagentes).

---

## 📋 Requisitos

Funciona en **🍎 macOS**, **🐧 Linux** y **🪟 Windows** (Git Bash o WSL). Sin dependencias de Node, Python ni jq.

| Herramienta | Obligatoria | 🍎 macOS | 🪟 Windows | 🐧 Linux / WSL |
|---|---|---|---|---|
| 🤖 [Claude Code](https://code.claude.com/docs/en/setup) | ✅ | instalador nativo | instalador nativo | instalador nativo |
| 🧰 `git` + `bash` | ✅ | `xcode-select --install` | `winget install Git.Git` (incluye Git Bash) | `apt/dnf install git` |
| 🔑 [gitleaks](https://github.com/gitleaks/gitleaks) | ⭐ recomendada | `brew install gitleaks` | `scoop install gitleaks` | binario de GitHub Releases |
| 📕 `pandoc` | Opcional | `brew install pandoc` | `winget install JohnMacFarlane.Pandoc` | `apt install pandoc` |
| 🖨️ Motor PDF | Opcional | MacTeX | MiKTeX | `apt install texlive-xetex` |

> 🪟 **Windows:** Claude Code puede funcionar sin Git Bash (usa PowerShell), pero este proyecto **lo necesita**: los
> hooks de seguridad son scripts Bash y, si no pueden ejecutarse, **bloquean** las herramientas (fallo seguro).
> Alternativa: ejecutar Claude Code dentro de **WSL**.

> 📝 `.gitattributes` fuerza finales de línea **LF** en los `.sh`; con CRLF (por defecto en Windows) Bash falla.

---

## 🚀 Instalación

```bash
# 1. Clonar este repositorio
git clone <url-de-este-repo> claude_ENS && cd claude_ENS

# 2. Arrancar Claude Code dando acceso al proyecto a revisar
claude --add-dir /ruta/al/proyecto-a-revisar          # macOS / Linux / WSL
claude --add-dir C:\ruta\al\proyecto-a-revisar        # Windows

# 3. (Primera vez) Configuración inicial: detecta el SO, comprueba requisitos y muestra los comandos
/setup

# 4. Verificar y actualizar la base normativa
/update-regulations
```

> 💡 No hace falta `chmod +x`: los hooks y scripts se invocan con `bash <script>`.

---

## ▶️ Uso

> 👋 En la **primera sesión** un hook `SessionStart` muestra automáticamente los comandos disponibles
> hasta que ejecutes `/setup`.

| Comando | Descripción |
|---|---|
| ⚙️ `/setup` | Configuración inicial y lista de comandos |
| 📚 `/update-regulations [ens\|cra\|nis2\|a11y\|ai\|all]` | Actualiza la base normativa desde fuentes oficiales |
| 🔎 `/audit <ruta> [--pdf] [--only <área>]` | Revisa un proyecto y genera el informe |

```text
/audit /ruta/al/proyecto                 # revisión completa → informes/AAAA-MM-DD-proyecto.md
/audit /ruta/al/proyecto --pdf           # además genera el PDF
/audit /ruta/al/proyecto --only a11y     # solo un área: ens | cra | secrets | a11y | quality | ai
/update-regulations ens                    # refresca una norma concreta desde fuentes oficiales
```

---

## 🔐 Privacidad

| | Qué | Cómo |
|---|---|---|
| 🚫 | **No se leen** `.env*`, `*.pem`, `*.key`, `*.p12`, `id_rsa*`, credenciales | Reglas `deny` en `.claude/settings.json` + hook `PreToolUse` (`block-secrets.sh`) |
| 🙈 | **Los secretos nunca llegan al modelo** | `gitleaks --redact` en local; solo se envían regla, archivo y línea |
| ✅ | Se permiten plantillas `.env.example`, `.sample`, `.template`, `.dist` | Para validar que no contienen valores reales |
| 🔒 | **Solo lectura** sobre el proyecto revisado | Instrucciones en `CLAUDE.md`; los revisores no tienen herramientas de escritura |
| ☁️ | **El código fuente sí se envía a Claude (Anthropic)** para su análisis | Ver recomendación ↓ |

> ⚠️ **Importante:** con planes comerciales (API, Team, Enterprise), Anthropic no usa tus datos para entrenar por
> defecto. Con planes personales (Pro/Max), **desactiva** la opción de "ayudar a mejorar Claude" en la
> configuración de privacidad. Documenta esta decisión de cara a auditorías ENS.

> 🧱 El hook es una defensa *best effort*: complementa, no sustituye, una buena higiene del repositorio.

---

## 📚 Normativa

La base normativa vive en `normativa/` en **Markdown versionado**, con la fuente oficial, la fecha y el estado de
verificación de cada referencia. Cada informe indica **contra qué versión** se evaluó.

| | Norma | Fuente |
|---|---|---|
| 🏛️ | Real Decreto 311/2022 — ENS | [BOE](https://www.boe.es/eli/es/rd/2022/05/03/311) |
| 📘 | Guías CCN-STIC serie 800 | [CCN-CERT](https://www.ccn-cert.cni.es) |
| 🇪🇺 | Reglamento (UE) 2024/2847 — CRA | [EUR-Lex](https://eur-lex.europa.eu/eli/reg/2024/2847/oj) |
| 🇪🇺 | Directiva (UE) 2022/2555 — NIS2 | [EUR-Lex](https://eur-lex.europa.eu/eli/dir/2022/2555/oj) |
| 🤖 | Reglamento (UE) 2024/1689 — IA | [EUR-Lex](https://eur-lex.europa.eu/eli/reg/2024/1689/oj) |
| 🧪 | OWASP Top 10 for LLM (buena práctica) | [OWASP](https://genai.owasp.org) |
| ♿ | RD 1112/2018 — accesibilidad sector público | [BOE](https://www.boe.es/eli/es/rd/2018/09/07/1112) |
| ♿ | Ley 11/2023 — Acta Europea de Accesibilidad | [BOE](https://www.boe.es/eli/es/l/2023/05/08/11) |
| 🌐 | WCAG 2.1 / EN 301 549 | [W3C](https://www.w3.org/TR/WCAG21/) · [ETSI](https://www.etsi.org/standards) |

🔄 `/update-regulations` consulta **solo** estos dominios oficiales y nunca envía código del proyecto a la web.

---

## 📄 Informe

Basado en `informes/PLANTILLA.md`:

1. 📊 Resumen ejecutivo (conteo por severidad y categoría, riesgos principales)
2. 🧭 Cobertura (qué revisores se ejecutaron)
3. 🔎 Hallazgos ordenados: 🔴 Crítica → 🟠 Alta → 🟡 Media → 🔵 Baja → ⚪ Informativa
4. 🙅 No revisado (y por qué)
5. 🔐 Privacidad de la revisión
6. 🧭 Próximos pasos

Cada hallazgo incluye: severidad, categoría, referencia normativa, `archivo:línea`, evidencia, recomendación y tipo de
verificación (estática / dinámica / manual).

---

## 🗂️ Estructura

```text
claude_ENS/
├── 📘 CLAUDE.md                     # reglas globales del revisor
├── 📖 README.md
├── ⚙️ .claude/
│   ├── settings.json                # deny de secretos, permisos, hook
│   ├── hooks/
│   │   ├── block-secrets.sh         # bloqueo PreToolUse de secretos
│   │   └── welcome.sh               # SessionStart: comandos en la primera sesión
│   ├── agents/                      # 8 subagentes
│   └── commands/
│       ├── setup.md                 # /setup (configuración inicial)
│       ├── audit.md                 # /audit (orquestador)
│       └── update-regulations.md    # /update-regulations
├── 📚 normativa/                    # base normativa versionada
├── 🛠️ scripts/
│   ├── secrets-scan.sh              # gitleaks local redactado
│   └── to-pdf.sh                    # Markdown → PDF local
└── 📄 informes/                     # salida (ignorada por Git salvo la plantilla)
```

---

## ⚠️ Limitaciones

- 🏷️ **No es una certificación ENS.** La conformidad la emiten entidades de certificación acreditadas.
- 🧾 Gran parte del ENS es **organizativo** (políticas, personal, continuidad) y no se puede verificar en el código.
- ♿ La accesibilidad estática cubre **solo una parte** de WCAG; contraste real, foco y lectores de pantalla
  requieren pruebas con axe-core, Lighthouse o pruebas manuales.
- 🤖 Los hallazgos los genera un modelo de IA: pueden existir **falsos positivos y negativos**. Revisión humana obligatoria.
- 📚 La base normativa inicial es un **borrador sin verificar**: ejecuta `/update-regulations` antes de usarla.

---

## 🛣️ Hoja de ruta

- [ ] 🧪 Integrar `semgrep` como fuente determinista adicional
- [ ] 📦 Generación de SBOM (CycloneDX) con `syft`
- [ ] ♿ Ejecución opcional de `axe-core` / Lighthouse sobre una URL de pruebas
- [ ] 🌍 Módulos normativos por país (además de España y UE)
- [ ] 🔁 Integración en CI (modo no interactivo `claude -p`)
- [ ] 📈 Comparativa entre informes (evolución de hallazgos)

---

<p align="center">Hecho con 🤖 Claude Code · 🛡️ Seguridad · ♿ Accesibilidad · 🧹 Calidad</p>
