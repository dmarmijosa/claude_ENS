# ENS — medidas verificables en código

Fuente: Real Decreto 311/2022, Anexo II (medidas de seguridad). Ver `fuentes.md`.

> **Borrador.** Los códigos y títulos se han redactado de memoria y deben contrastarse con el BOE mediante
> `/update-regulations`. Mientras figuren como `Verificado: no`, los revisores deben indicarlo en sus hallazgos.

El ENS incluye medidas organizativas, operacionales y de protección. **La mayoría no son verificables leyendo código**
(políticas, personal, instalaciones, continuidad). Esta tabla recoge solo las que tienen reflejo directo en el software.

| Código | Medida | Qué se busca en el código | Verificado |
|---|---|---|---|
| op.acc.1 | Identificación | Identificadores únicos de usuario, sin cuentas compartidas | no |
| op.acc.2 | Requisitos de acceso | Autorización por recurso, mínimo privilegio | no |
| op.acc.3 | Segregación de funciones y tareas | Roles separados (admin / operación / auditoría) | no |
| op.acc.4 | Proceso de gestión de derechos de acceso | Alta/baja/cambio de permisos controlado y auditado | no |
| op.acc.5 | Mecanismo de autenticación (usuarios externos) | Robustez de autenticación, MFA, bloqueo por intentos | no |
| op.acc.6 | Mecanismo de autenticación (usuarios de la organización) | Ídem para usuarios internos | no |
| op.exp.2 | Configuración de seguridad | Valores seguros por defecto, debug desactivado | no |
| op.exp.4 | Mantenimiento y actualizaciones de seguridad | Dependencias actualizadas, gestión de parches | no |
| op.exp.8 | Registro de la actividad | Logs de eventos de seguridad, integridad, sin datos sensibles | no |
| op.exp.10 | Protección de claves criptográficas | Gestión y almacenamiento de claves fuera del código | no |
| mp.com.2 | Protección de la confidencialidad | Cifrado en tránsito (TLS), verificación de certificados | no |
| mp.com.3 | Protección de la integridad y de la autenticidad | Firmas, MAC, validación de origen | no |
| mp.info.1 | Datos personales | Minimización, tratamiento conforme | no |
| mp.info.6 | Copias de seguridad | Mecanismos de backup declarados en IaC/scripts | no |
| mp.sw.1 | Desarrollo de aplicaciones | Desarrollo seguro, validación de entradas, pruebas | no |
| mp.sw.2 | Aceptación y puesta en servicio | Pruebas previas a producción, separación de entornos | no |
| mp.s.2 | Protección de servicios y aplicaciones web | OWASP Top 10, cabeceras, CSP | no |
| mp.s.4 | Protección frente a la denegación de servicio | Rate limiting, límites de tamaño, timeouts | no |

## Guías CCN-STIC de apoyo (pendiente de verificar)
- CCN-STIC 807 — Criptología de empleo en el ENS (algoritmos y longitudes de clave admitidos).
- CCN-STIC 812 — Seguridad en entornos y aplicaciones web.
