# ENS — medidas verificables en código

Fuente: Real Decreto 311/2022, de 3 de mayo, Anexo II (medidas de seguridad). Ver `fuentes.md`.
Texto consolidado del BOE (BOE-A-2022-7191): **última actualización publicada el 06/11/2024**.

> Códigos y títulos **verificados literalmente contra el BOE el 2026-12-17**. La columna "Qué se busca en el código"
> es una interpretación técnica de este proyecto, no texto normativo.

El ENS incluye medidas organizativas, operacionales y de protección. **La mayoría no son verificables leyendo código**
(políticas, personal, instalaciones, continuidad). Esta tabla recoge solo las que tienen reflejo directo en el software.

| Código | Medida (título literal BOE) | Qué se busca en el código | Verificado |
|---|---|---|---|
| op.acc.1 | Identificación | Identificadores únicos de usuario, sin cuentas compartidas | sí (2026-12-17) |
| op.acc.2 | Requisitos de acceso | Autorización por recurso, mínimo privilegio | sí (2026-12-17) |
| op.acc.3 | Segregación de funciones y tareas | Roles separados (admin / operación / auditoría) | sí (2026-12-17) |
| op.acc.4 | Proceso de gestión de derechos de acceso | Alta/baja/cambio de permisos controlado y auditado | sí (2026-12-17) |
| op.acc.5 | Mecanismo de autenticación (usuarios externos) | Robustez de autenticación, MFA, bloqueo por intentos | sí (2026-12-17) |
| op.acc.6 | Mecanismo de autenticación (usuarios de la organización) | Ídem para usuarios internos | sí (2026-12-17) |
| op.exp.2 | Configuración de seguridad | Valores seguros por defecto, debug desactivado | sí (2026-12-17) |
| op.exp.4 | Mantenimiento y actualizaciones de seguridad | Dependencias actualizadas, gestión de parches | sí (2026-12-17) |
| op.exp.8 | Registro de la actividad | Logs de eventos de seguridad, integridad, sin datos sensibles | sí (2026-12-17) |
| op.exp.10 | Protección de claves criptográficas | Gestión y almacenamiento de claves fuera del código | sí (2026-12-17) |
| mp.com.1 | Perímetro seguro | Exposición de servicios, reglas de red en IaC | sí (2026-12-17) |
| mp.com.2 | Protección de la confidencialidad | Cifrado en tránsito (TLS), verificación de certificados | sí (2026-12-17) |
| mp.com.3 | Protección de la integridad y de la autenticidad | Firmas, MAC, validación de origen | sí (2026-12-17) |
| mp.si.2 | Criptografía | Cifrado de información en soportes/dispositivos (en el BOE se refiere a soportes que salen del área controlada) | sí (2026-12-17) |
| mp.info.1 | Datos personales | Minimización, tratamiento conforme | sí (2026-12-17) |
| mp.info.2 | Calificación de la información | Clasificación/etiquetado de datos sensibles en el modelo de datos | sí (2026-12-17) |
| mp.info.3 | Firma electrónica | Uso correcto de firma electrónica cuando el sistema la emplea | sí (2026-12-17) |
| mp.info.6 | Copias de seguridad | Mecanismos de backup declarados en IaC/scripts | sí (2026-12-17) |
| mp.sw.1 | Desarrollo de aplicaciones | Desarrollo seguro, validación de entradas, pruebas | sí (2026-12-17) |
| mp.sw.2 | Aceptación y puesta en servicio | Pruebas previas a producción, separación de entornos | sí (2026-12-17) |
| mp.s.2 | Protección de servicios y aplicaciones web | OWASP Top 10, cabeceras, CSP | sí (2026-12-17) |
| mp.s.3 | Protección de la navegación web | Controles del cliente frente a contenido web malicioso | sí (2026-12-17) |
| mp.s.4 | Protección frente a la denegación de servicio | Rate limiting, límites de tamaño, timeouts | sí (2026-12-17) |

**Nota:** el cifrado de datos en reposo dentro de aplicaciones no tiene una medida propia con ese nombre; los
revisores deben relacionarlo con mp.si.2, mp.info.* y op.exp.10 según el caso, indicando que es una interpretación.

## Guías CCN-STIC de apoyo (pendiente de verificar)
- CCN-STIC 807 — Criptología de empleo en el ENS (algoritmos y longitudes de clave admitidos). `Verificado: no`
- CCN-STIC 812 — Seguridad en entornos y aplicaciones web. `Verificado: no`
