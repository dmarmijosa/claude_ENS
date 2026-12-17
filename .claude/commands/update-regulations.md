---
description: Actualiza la base normativa local (ENS, CRA, NIS2, accesibilidad, IA) consultando SOLO fuentes oficiales.
argument-hint: [ens|cra|nis2|a11y|ai|all]
---

Actualiza la base normativa de `normativa/`. Alcance: `$ARGUMENTS` (por defecto `all`).

## Reglas
- Consulta **únicamente** las URLs oficiales de `normativa/fuentes.md` (BOE, EUR-Lex, CCN/CCN-CERT, W3C, ETSI,
  Comisión Europea, PAe). Si una fuente redirige a un dominio no oficial, ignórala.
- **No inventes** contenido. Si no puedes confirmar un dato en la fuente, déjalo como está y márcalo `Verificado: no`.
- No envíes a la web nada del proyecto revisado: este comando solo descarga normativa.

## Pasos
1. Lee `normativa/fuentes.md` y `normativa/VERSIONES.md`.
2. Para cada fuente en el alcance:
   a. Descarga la página oficial con WebFetch.
   b. Identifica versión/fecha: en el BOE, "texto consolidado" y fecha de última actualización; en EUR-Lex, versión
      consolidada y correcciones de errores; en W3C/ETSI, versión publicada vigente.
   c. Compara con `VERSIONES.md`. Si hay cambios, actualiza el fichero de resumen correspondiente
      (`ens-medidas-codigo.md`, `eu-cra.md`, `nis2.md`, `accesibilidad.md`, `ia.md`) y marca cada referencia comprobada como
      `Verificado: sí (AAAA-MM-DD)`.
   d. Busca normativa nueva relacionada (modificaciones, transposiciones, guías CCN-STIC nuevas) en la propia fuente
      oficial y anótala en `fuentes.md` como "pendiente de incorporar" para que el usuario decida.
3. Actualiza `normativa/VERSIONES.md` con fecha de comprobación, versión detectada y resultado.
4. Muestra al usuario un resumen de cambios (qué cambió, qué no se pudo verificar).
