<div align="right">

<sub>[Inicio](../../../../README.md) · [Estructura](../../../../ESTRUCTURA.md) · [RUP](../../../README.md) [ [Modelo del dominio](../../../00-modelo-del-dominio/README.md) · [Actores y casos de uso](../../01-actores-casos-uso/README.md) · [Priorización](../../02-priorizar-casos-uso/README.md) · [Detalle](../README.md) [ **`invitarGrupo()`** ] · [Prototipo navegable](../../04-prototipo-navegable/README.md) ] · [Documentación](../../../../docs/README.md)</sub>

</div>

# Planificador inteligente de planes > `invitarGrupo()`

<div align="center">

**[Información del caso de uso](#información-del-caso-de-uso)** &nbsp;·&nbsp; **[Flujo de eventos](#flujo-de-eventos)** &nbsp;·&nbsp; **[Notas de diseño](#notas-de-diseño-y-trazabilidad)** &nbsp;·&nbsp; **[Referencias](#referencias)**

</div>

Especificación y prototipado del caso de uso `invitarGrupo()` (lote `L2`, estado: `✅ completado`).

<div align="center">

| ![Especificación de `invitarGrupo()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/invitarGrupo/especificacion.svg) |
|-|
| <div align="right"><sup>Código fuente: [especificacion.puml](especificacion.puml)</sup></div> |

</div>

<div align="center">

| ![Wireframe de `invitarGrupo()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/invitarGrupo/wireframe.svg) |
|-|
| <div align="right"><sup>Código fuente: [wireframes.puml](wireframes.puml)</sup></div> |

</div>

## Información del caso de uso

<div align="center">

| Atributo | Valor |
|-|-|
| **Actor** | `AdminGrupo` (heredado por `DuenoGrupo`) |
| **Objetivo** | Compartir el `codigoInvitacion` / enlace del grupo o enviar invitación directa a un usuario (`RF-20`) |
| **Tipo** | Primario, esencial |
| **Nivel** | Objetivo de usuario |

</div>

## Flujo de eventos

### Flujo principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
|:-:|-|
| 1 | `AdminGrupo` solicita invitar desde `GRUPO_ABIERTO`. |
| 2 | El sistema muestra `codigoInvitacion`, enlace directo y campo opcional de correo. |
| 3 | `AdminGrupo` envía la invitación o regenera el código y retorna a `GRUPO_ABIERTO`. |

### Flujos alternativos y excepciones

| Punto de desviación | Descripción y resolución del sistema |
|-|-|
| Paso 3 (Correo no registrado o ya miembro) | Informa al administrador y vuelve a `GRUPO_ABIERTO`. |
| Paso 3 (Cerrar/Cancelar) | Retorna a `GRUPO_ABIERTO` sin envíos. |

## Notas de diseño y trazabilidad

- **Doble mecanismo (`RF-20`)**: da soporte al código/enlace compartible por WhatsApp (`Revision01` sección `4.1` y `4.3`) y a la invitación directa.

## Referencias

- [Diagrama de contexto de `DuenoGrupo`](../../01-actores-casos-uso/diagramaContextoDuenoGrupo.puml) — `GRUPO_ABIERTO --> GRUPO_ABIERTO : invitarGrupo()`
- [Revision01](../../../../docs/sesiones/revision01.md) — `RF-20`, secciones `4.1` y `4.3`

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
