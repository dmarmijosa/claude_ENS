# Accesibilidad web y móvil

> Comprobado contra BOE, W3C y ETSI el **2026-12-17**. Cada apartado indica su estado.

## Marco normativo
- **RD 1112/2018, de 7 de septiembre, sobre accesibilidad de los sitios web y aplicaciones para dispositivos móviles
  del sector público** — `Verificado: sí (2026-12-17)`. Texto consolidado: última actualización 12/08/2019.
  - Art. 6: presunción de conformidad con la norma **EN 301 549 V1.1.2 (2015-04)** y normas armonizadas publicadas
    en el DOUE; el art. 6.4 incorpora las actualizaciones de EN 301 549 adoptadas por la Comisión.
  - Art. 15: **declaración de accesibilidad** actualizada como mínimo **una vez al año**, enlazada desde **todas las
    páginas** con un enlace denominado **«Accesibilidad»** (o equivalente), indicando partes no accesibles y sus
    motivos, y enlaces a los mecanismos de comunicación y reclamación.
- **Ley 11/2023, de 8 de mayo** (transposición de, entre otras, la **Directiva (UE) 2019/882** sobre requisitos de
  accesibilidad de productos y servicios) — `Verificado: sí (2026-12-17)` el título y la directiva. El preámbulo
  menciona la aplicación efectiva **hasta el 28 de junio de 2025**; la fecha en las disposiciones finales no se pudo
  leer: `Verificado: no`.
- **EN 301 549** — última versión publicada por ETSI: **V4.1.1** (carpeta fechada 2/9/2026). La versión de WCAG a la
  que remite V4.1.1 **no se pudo verificar** (PDF no legible automáticamente): `Verificado: no`.
- **WCAG** — `Verificado: sí (2026-12-17)`: WCAG 2.1 sigue siendo Recomendación W3C, pero el W3C **recomienda
  WCAG 2.2** (Recomendación del 12/12/2024), que amplía 2.1. En 2.2, **4.1.1 Parsing** está obsoleto y eliminado.
  Este proyecto evalúa **WCAG 2.1 AA** (base legal actual) y puede señalar criterios de 2.2 como buena práctica.

## WCAG 2.1 AA — criterios más verificables en código
| Criterio | Nombre | Verificable estáticamente |
|---|---|---|
| 1.1.1 | Contenido no textual | Sí (alt, labels) |
| 1.3.1 | Información y relaciones | Parcial (semántica, encabezados, tablas) |
| 1.3.5 | Identificar el propósito de la entrada | Sí (`autocomplete`) |
| 1.4.3 | Contraste (mínimo) | Parcial (requiere prueba dinámica) |
| 1.4.4 | Cambio de tamaño del texto | Parcial (unidades relativas, Dynamic Type, sp) |
| 1.4.11 | Contraste de componentes no textuales | Parcial |
| 2.1.1 | Teclado | Parcial (manejadores de teclado, elementos nativos) |
| 2.4.2 | Titulado de páginas | Sí |
| 2.4.4 | Propósito de los enlaces | Parcial |
| 2.4.7 | Foco visible | Parcial (`outline: none`) |
| 2.5.3 | Etiqueta en el nombre | Parcial |
| 3.1.1 | Idioma de la página | Sí (`lang`) |
| 3.3.1 | Identificación de errores | Parcial |
| 3.3.2 | Etiquetas o instrucciones | Sí |
| 4.1.2 | Nombre, función, valor | Parcial (ARIA, roles) |
| 4.1.3 | Mensajes de estado | Parcial (`aria-live`) |
