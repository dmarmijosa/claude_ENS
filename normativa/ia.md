# Inteligencia artificial — Reglamento (UE) 2024/1689 y buenas prácticas

> **Borrador.** Resumen de memoria; contrastar con EUR-Lex mediante `/update-regulations`. `Verificado: no`.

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

## OWASP Top 10 for LLM Applications (2025) — buena práctica, no norma legal
| ID | Riesgo |
|---|---|
| LLM01 | Prompt Injection |
| LLM02 | Sensitive Information Disclosure |
| LLM03 | Supply Chain |
| LLM04 | Data and Model Poisoning |
| LLM05 | Improper Output Handling |
| LLM06 | Excessive Agency |
| LLM07 | System Prompt Leakage |
| LLM08 | Vector and Embedding Weaknesses |
| LLM09 | Misinformation |
| LLM10 | Unbounded Consumption |

## Relación con otras normas
- **ENS:** el sistema de IA forma parte del sistema de información; aplican control de acceso, registro y protección
  de la información (ver `ens-medidas-codigo.md`).
- **CRA:** un producto con IA sigue sujeto a los requisitos esenciales de ciberseguridad (ver `eu-cra.md`).
