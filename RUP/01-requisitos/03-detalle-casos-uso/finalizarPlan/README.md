<div align="right">

<sub>[Inicio](../../../../README.md) · [Estructura](../../../../ESTRUCTURA.md) · [RUP](../../../README.md) [ [Modelo del dominio](../../../00-modelo-del-dominio/README.md) · [Actores y casos de uso](../../01-actores-casos-uso/README.md) · [Priorización](../../02-priorizar-casos-uso/README.md) · [Detalle](../README.md) [ **`finalizarPlan()`** ] · [Prototipo navegable](../../04-prototipo-navegable/README.md) ] · [Documentación](../../../../docs/README.md)</sub>

</div>

# Planificador inteligente de planes > `finalizarPlan()`

<div align="center">

**[Información del caso de uso](#información-del-caso-de-uso)** &nbsp;·&nbsp; **[Flujo de eventos](#flujo-de-eventos)** &nbsp;·&nbsp; **[Notas de diseño](#notas-de-diseño-y-trazabilidad)** &nbsp;·&nbsp; **[Referencias](#referencias)**

</div>

Especificación y prototipado del caso de uso `finalizarPlan()` (lote `L2`, estado: `✅ completado`).

<div align="center">

| ![Especificación de `finalizarPlan()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/finalizarPlan/especificacion.svg) |
|-|
| <div align="right"><sup>Código fuente: [especificacion.puml](especificacion.puml)</sup></div> |

</div>

<div align="center">

| ![Wireframe de `finalizarPlan()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/finalizarPlan/wireframe.svg) |
|-|
| <div align="right"><sup>Código fuente: [wireframes.puml](wireframes.puml)</sup></div> |

</div>

## Información del caso de uso

<div align="center">

| Atributo | Valor |
|-|-|
| **Actor** | `Tiempo` (actor temporal automático) |
| **Objetivo** | Transicionar un `Plan` de `EN CURSO` a `REALIZADO` al alcanzarse `horaFin`, consolidar sus actividades y notificar a los asistentes para valorar (`RF-23`) |
| **Tipo** | Primario, esencial |
| **Nivel** | Objetivo de usuario |

</div>

## Flujo de eventos

### Flujo principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
|:-:|-|
| 1 | Al cumplirse `fecha` + `horaFin` de un plan `EN CURSO`, `Tiempo` dispara automáticamente `finalizarPlan()`. |
| 2 | El sistema pasa `Plan` a `REALIZADO`, consolida sus actividades `ASIGNADA -> REALIZADA` y emite la notificación de valoración (`RF-23`) a los asistentes. |

### Flujos alternativos y excepciones

| Punto de desviación | Descripción y resolución del sistema |
|-|-|
| Paso 2 (Plan no `EN CURSO`) | Si el plan fue cancelado o pospuesto antes de iniciarse, el disparo temporal no produce cambios. |

## Notas de diseño y trazabilidad

- **Sin transición directa de usuario**: `Tiempo` ejecuta automáticamente el cierre, habilitando posteriormente `valorarPlan()` y `valorarActividad()` (`RN-03`, `RF-23`).

## Referencias

- [`actoresCasosUsoPlanes.puml`](../../01-actores-casos-uso/actoresCasosUsoPlanes.puml) — `finalizarPlan -- Tiempo`
- [Estados de `Plan`](../../../00-modelo-del-dominio/estados-entidades/plan.puml) — `EnCurso --> Realizado : [solicita valoración]`
- [Estados de `Actividad`](../../../00-modelo-del-dominio/estados-entidades/actividad.puml) — `Asignada --> Realizada`
- [Revision01](../../../../docs/sesiones/revision01.md) — `RF-23`, sección `4.4`

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
