---
description: Revisa un proyecto (cualquier lenguaje) frente a ENS, CRA/NIS2, accesibilidad, calidad y uso de IA, y genera un informe.
argument-hint: <ruta-proyecto> [--pdf] [--only ens|cra|secrets|a11y|quality|ai]
---

Actúas como **orquestador** de la revisión. Argumentos: `$ARGUMENTS`

Sigue las reglas de `CLAUDE.md` en todo momento (no leer secretos, solo lectura sobre el proyecto revisado).

## 1. Preparación
1. Extrae la ruta del proyecto (primer argumento) y las opciones `--pdf` y `--only`.
2. Verifica que la ruta existe y es accesible. Si no lo es, indica al usuario que arranque Claude con
   `claude --add-dir <ruta>` (o use `/add-dir <ruta>`) y detente.
3. Registra metadatos: nombre del proyecto, fecha, commit (`git -C <ruta> rev-parse --short HEAD` si es repo Git).
4. Lee `normativa/VERSIONES.md`. Si alguna fuente tiene más de 90 días sin verificar o figura como no verificada,
   **avisa** al usuario y sugiere `/update-regulations`, pero continúa.

## 2. Detección de stack
Con `Glob` (sin abrir `.env`), identifica:
- **Backend:** `pom.xml`, `build.gradle*`, `*.csproj`, `go.mod`, `requirements*.txt`, `pyproject.toml`, `Gemfile`,
  `composer.json`, `Cargo.toml`, `package.json` con frameworks de servidor (express, nestjs, fastify, next API…).
- **Frontend web:** `package.json` con react/angular/vue/svelte/next/nuxt, `*.html`, `*.tsx`, `*.vue`.
- **Móvil:** `AndroidManifest.xml`, `*.xcodeproj`, `Info.plist`, `pubspec.yaml`, React Native (`react-native` en package.json).
- **IA:** dependencias o imports de `openai`, `anthropic`, `@anthropic-ai/*`, `google-genai`, `vertexai`, `mistralai`,
  `cohere`, `ollama`, `langchain`, `llamaindex`, `transformers`, `torch`, `tensorflow`, `ai` (Vercel AI SDK), Spring AI,
  `bedrock-runtime`, bases vectoriales (pinecone, qdrant, chroma, pgvector).
- **IaC/CI:** `Dockerfile`, `*.tf`, `k8s/`, `.github/workflows/`, `.gitlab-ci.yml`.
Muestra al usuario un resumen del stack detectado.

## 3. Escaneo local de secretos
Ejecuta `bash scripts/secrets-scan.sh <ruta>` y guarda la salida (solo contiene metadatos redactados).

## 4. Revisión en paralelo
Lanza **en paralelo** los subagentes que apliquen (respetando `--only` si se indicó), pasando a cada uno:
la ruta, el stack detectado y las carpetas relevantes.

| Subagente | Cuándo |
|---|---|
| `ens-backend-reviewer` | Hay backend o IaC |
| `ens-frontend-reviewer` | Hay frontend web o móvil |
| `eu-cra-reviewer` | Siempre |
| `secrets-reviewer` | Siempre (pásale la salida del paso 3) |
| `a11y-reviewer` | Hay UI web o móvil |
| `quality-reviewer` | Siempre |
| `ai-reviewer` | Se detecta uso de IA/ML |

En proyectos grandes (monorepos), puedes lanzar varias instancias del mismo revisor, una por módulo.

## 5. Informe
Lanza `report-writer` con: metadatos, stack, subagentes ejecutados/omitidos, todos los hallazgos y si se pidió `--pdf`.

## 6. Cierre
Muestra al usuario: ruta del informe, conteo por severidad y los 3 hallazgos más graves (título + ubicación).
