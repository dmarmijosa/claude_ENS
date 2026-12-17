# Accesibilidad web y móvil

> **Borrador.** Contrastar con BOE, W3C y ETSI mediante `/update-regulations`. `Verificado: no`.

## Marco normativo
- **RD 1112/2018**: sitios web y aplicaciones móviles del **sector público**. Exige cumplir la norma armonizada
  EN 301 549 y publicar una **declaración de accesibilidad**.
- **Ley 11/2023**: transpone el Acta Europea de Accesibilidad (Directiva (UE) 2019/882) para determinados
  **productos y servicios privados** (comercio electrónico, banca, transporte, libros electrónicos…). Aplicable
  desde junio de 2025.
- **EN 301 549**: norma europea de requisitos de accesibilidad TIC; para web y móvil remite a **WCAG 2.1 nivel AA**.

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
