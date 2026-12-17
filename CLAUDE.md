# Revisor ENS — reglas del proyecto

Este repositorio es un **sistema de subagentes de Claude Code** que revisa el código fuente de OTRO proyecto
(cualquier lenguaje) y emite un informe sobre:

1. Seguridad alineada con el **Esquema Nacional de Seguridad** (ENS, RD 311/2022) y la normativa UE
   (Cyber Resilience Act, NIS2).
2. Accesibilidad web y móvil (EN 301 549 / WCAG 2.1 AA, RD 1112/2018, Ley 11/2023).
3. Calidad de código (patrones de diseño, legibilidad, mantenibilidad).
4. Proyectos con IA: aserciones y validación de salidas del modelo, evals, OWASP LLM y Reglamento (UE) 2024/1689.

El punto de entrada es el comando `/audit <ruta-del-proyecto>`.

## Reglas obligatorias (todas las sesiones y subagentes)

### Secretos
- **NUNCA** leer, abrir, imprimir ni buscar dentro de: `.env`, `.env.*` (salvo `.env.example|.sample|.template|.dist`),
  `.envrc`, `*.pem`, `*.key`, `*.p12`, `*.pfx`, `*.jks`, `id_rsa*`, `id_ed25519*`, ni ficheros de credenciales.
- Un hook (`.claude/hooks/block-secrets.sh`) bloquea estos accesos. Si un acceso es bloqueado, **no intentes
  rodearlo** con otro comando: regístralo como "no revisado por política de privacidad".
- La detección de secretos en código se hace SOLO con `scripts/secrets-scan.sh` (gitleaks con `--redact`).
  Nunca reproducir el valor de un secreto en un informe, ni siquiera parcialmente.

### Proyecto revisado
- Modo **solo lectura**: no modificar, formatear, instalar dependencias ni ejecutar el código del proyecto revisado.
- Solo comandos de inspección: `git ls-files`, `git log` (sin `-p`), `git rev-parse`, `ls`, y los scripts de `scripts/`.

### Normativa
- Citar normativa **solo** desde la carpeta `normativa/`. No inventar artículos, medidas ni anexos.
- Si una referencia en `normativa/` está marcada como `Verificado: no`, indicarlo en el hallazgo.
- **Nunca** afirmar que un proyecto "cumple el ENS" o "está certificado". La certificación la emiten entidades
  acreditadas. Usar: "hallazgos relacionados con la medida X".

## Formato común de hallazgo

Todo subagente devuelve sus hallazgos con este bloque (uno por hallazgo):

```
### [ID] Título corto
- **Severidad:** Crítica | Alta | Media | Baja | Informativa
- **Categoría:** ENS | CRA | NIS2 | Accesibilidad | Calidad | Secretos | IA
- **Referencia:** p. ej. `ENS op.acc.5` / `CRA Anexo I, Parte I` / `WCAG 1.1.1` (desde normativa/)
- **Ubicación:** `ruta/archivo.ext:línea`
- **Evidencia:** descripción o fragmento mínimo (sin secretos)
- **Recomendación:** qué cambiar, con ejemplo si aplica
- **Verificación:** Estática | Requiere prueba dinámica | Requiere revisión manual
```

Prefijos de ID: `ENS-BE-`, `ENS-FE-`, `CRA-`, `SEC-`, `A11Y-`, `QA-`, `AI-`.

### Escala de severidad
- **Crítica:** explotable directamente (secreto en repositorio, inyección, autenticación ausente).
- **Alta:** debilidad seria con explotación probable (cifrado débil, control de acceso incompleto).
- **Media:** falta de una defensa en profundidad (cabeceras, logging insuficiente).
- **Baja:** mejora recomendada con bajo impacto.
- **Informativa:** observación o buena práctica detectada.

## Idioma
Informes y hallazgos en **español**. Identificadores de código en su idioma original.
