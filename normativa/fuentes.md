# Fuentes oficiales

Solo se admiten fuentes de este listado en `/update-regulations`. Añadir nuevas fuentes requiere revisión humana.

| Clave | Norma | Fuente oficial |
|---|---|---|
| `ens` | Real Decreto 311/2022, de 3 de mayo, por el que se regula el Esquema Nacional de Seguridad | https://www.boe.es/eli/es/rd/2022/05/03/311 |
| `ens-portal` | Portal del ENS (CCN) | https://ens.ccn.cni.es |
| `ccn-stic` | Guías CCN-STIC (serie 800: ENS; p. ej. 807 criptología, 812 aplicaciones web) | https://www.ccn-cert.cni.es |
| `cra` | Reglamento (UE) 2024/2847 — Cyber Resilience Act | https://eur-lex.europa.eu/eli/reg/2024/2847/oj |
| `cra-ce` | Página de la Comisión Europea sobre el CRA | https://digital-strategy.ec.europa.eu/es/policies/cyber-resilience-act |
| `nis2` | Directiva (UE) 2022/2555 — NIS2 | https://eur-lex.europa.eu/eli/dir/2022/2555/oj |
| `ai-act` | Reglamento (UE) 2024/1689 — Reglamento de Inteligencia Artificial | https://eur-lex.europa.eu/eli/reg/2024/1689/oj |
| `aesia` | Agencia Española de Supervisión de la IA | https://aesia.digital.gob.es |
| `owasp-llm` | OWASP Top 10 for LLM Applications (buena práctica, no norma) | https://genai.owasp.org |
| `a11y-rd` | Real Decreto 1112/2018, accesibilidad de sitios web y apps móviles del sector público | https://www.boe.es/eli/es/rd/2018/09/07/1112 |
| `a11y-ley` | Ley 11/2023 (transposición de la Directiva (UE) 2019/882, Acta Europea de Accesibilidad) | https://www.boe.es/eli/es/l/2023/05/08/11 |
| `wcag` | Web Content Accessibility Guidelines 2.1 | https://www.w3.org/TR/WCAG21/ |
| `en301549` | EN 301 549 (ETSI) | https://www.etsi.org/standards |
| `pae-a11y` | Observatorio de Accesibilidad (PAe) | https://administracionelectronica.gob.es |

## Pendiente de incorporar
_(lo rellena `/update-regulations` cuando detecta normativa nueva relacionada; decide el usuario)_

| Detectado | Qué | Origen | Acción sugerida |
|---|---|---|---|
| 2026-12-17 | Posible modificación del ENS por **RD 1125/2024, de 5 de noviembre** (BOE-A-2024-22935), disposición adicional segunda | Resumen del texto consolidado BOE (no leído literalmente) | Verificar en el BOE; probablemente no afecta a las medidas del Anexo II |
| 2026-12-17 | **Reglamento Delegado (UE) 2025/1535** y **Reglamento de Ejecución (UE) 2025/2392** (CRA) | Comisión Europea | Incorporar a `eu-cra.md` la lista de productos importantes/críticos |
| 2026-12-17 | **Propuesta de modificación de NIS2** (Comisión, 20/01/2026) | Comisión Europea | Vigilar; no adoptada a la fecha |
| 2026-12-17 | **WCAG 2.2** (Rec. W3C 12/12/2024) | W3C | Valorar evaluar 2.2 AA cuando EN 301 549 / normativa española la exija |
| 2026-12-17 | **EN 301 549 V4.1.1** | ETSI | Leer el PDF y confirmar la versión de WCAG referenciada |
| 2026-12-17 | Transposición española de NIS2 | BOE (búsqueda fallida) | Comprobar manualmente en el BOE |

## Limitaciones conocidas de las fuentes
- **EUR-Lex** devuelve HTTP 202 sin contenido a peticiones automáticas: el CRA, NIS2 y el Reglamento de IA deben
  verificarse manualmente en el navegador o pegando el texto en la sesión.
