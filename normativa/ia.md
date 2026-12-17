# Inteligencia artificial — Reglamento (UE) 2024/1689 y buenas prácticas

> **Estado parcial (2026-12-17).** OWASP verificado. **Reglamento de IA: `Verificado: no`** — EUR-Lex no permitió la
> descarga automática; fechas y artículos siguen siendo un resumen de memoria. Comprobar manualmente en EUR-Lex.

## Reglamento de IA (AI Act) — Reglamento (UE) 2024/1689
- Enfoque por niveles de riesgo: prácticas prohibidas, sistemas de **alto riesgo** (Anexo III: empleo, educación,
  crédito, servicios públicos esenciales, biometría, etc.), obligaciones de **transparencia** y modelos de IA de uso
  general.
- **Transparencia (art. 50):** informar a las personas de que interactúan con un sistema de IA y marcar el contenido
  sintético generado.
- **Alto riesgo:** gestión de riesgos, calidad de datos, documentación técnica, registro automático de eventos,
  supervisión humana, precisión, solidez y ciberseguridad.

### Calendario (pendiente de verificar; hubo propuestas de aplazamiento)
- Entrada en vigor: agosto de 2024.
- Prácticas prohibidas: febrero de 2025.
- Modelos de IA de uso general: agosto de 2025.
- Mayor parte de las obligaciones: agosto de 2026 (comprobar posibles aplazamientos para alto riesgo).

### Autoridad en España
Agencia Española de Supervisión de la Inteligencia Artificial (AESIA). Pendiente de verificar guías publicadas.

## OWASP Top 10 for LLM Applications 2026 — buena práctica, no norma legal
`Verificado: sí (2026-12-17, genai.owasp.org)`. **La numeración cambió respecto a 2025**: citar siempre con el sufijo
`:2026`.

| ID | Riesgo | ID en 2025 |
|---|---|---|
| LLM01:2026 | Prompt Injection | LLM01 |
| LLM02:2026 | Sensitive Information Disclosure | LLM02 |
| LLM03:2026 | Excessive Agency | LLM06 |
| LLM04:2026 | Supply Chain | LLM03 |
| LLM05:2026 | Data and Model Poisoning | LLM04 |
| LLM06:2026 | Unbounded Consumption | LLM10 |
| LLM07:2026 | Misinformation | LLM09 |
| LLM08:2026 | Hidden Context Exposure | — (en 2025 existía LLM07 System Prompt Leakage) |
| LLM09:2026 | Vector and Embedding Weaknesses | LLM08 |
| LLM10:2026 | Improper Output Handling | LLM05 |

## Relación con otras normas
- **ENS:** el sistema de IA forma parte del sistema de información; aplican control de acceso, registro y protección
  de la información (ver `ens-medidas-codigo.md`).
- **CRA:** un producto con IA sigue sujeto a los requisitos esenciales de ciberseguridad (ver `eu-cra.md`).
