---
title: "Informe de revisión de seguridad, accesibilidad y calidad"
subtitle: "{{PROYECTO}}"
date: "{{FECHA}}"
---

# Informe de revisión — {{PROYECTO}}

| Campo | Valor |
|---|---|
| Proyecto | {{PROYECTO}} |
| Ruta | {{RUTA}} |
| Commit | {{COMMIT}} |
| Fecha | {{FECHA}} |
| Stack detectado | {{STACK}} |
| Base normativa | {{VERSIONES_NORMATIVA}} |

> **Aviso:** este informe es una revisión técnica automatizada asistida por IA. **No constituye una certificación
> de conformidad con el ENS** ni una auditoría de cumplimiento legal. Las conclusiones deben ser validadas por
> personal cualificado.

## 1. Resumen ejecutivo

| Severidad | Total |
|---|---|
| Crítica | |
| Alta | |
| Media | |
| Baja | |
| Informativa | |

| Categoría | Total |
|---|---|
| ENS | |
| CRA / NIS2 | |
| Secretos | |
| Accesibilidad | |
| Calidad | |
| IA | |

**Riesgos principales**
1. 
2. 
3. 

## 2. Cobertura

| Revisor | Ejecutado | Motivo si se omitió |
|---|---|---|
| ens-backend-reviewer | | |
| ens-frontend-reviewer | | |
| eu-cra-reviewer | | |
| secrets-reviewer | | |
| a11y-reviewer | | |
| quality-reviewer | | |
| ai-reviewer | | |

## 3. Hallazgos

### 3.1 Críticos
### 3.2 Altos
### 3.3 Medios
### 3.4 Bajos
### 3.5 Informativos y buenas prácticas detectadas

## 4. No revisado
Elementos que no se pudieron revisar (bloqueados por la política de privacidad, requieren prueba dinámica o
revisión manual).

## 5. Privacidad de la revisión
- **Enviado al modelo (Claude):** código fuente y ficheros de configuración no sensibles del proyecto.
- **No enviado:** ficheros `.env*` (salvo plantillas `.example`), claves, certificados y credenciales; valores de
  secretos detectados (gitleaks se ejecutó en local con `--redact`).
- **Control aplicado:** reglas `deny` y hook `PreToolUse` en `.claude/`.

## 6. Próximos pasos recomendados
1. 
2. 
3. 
