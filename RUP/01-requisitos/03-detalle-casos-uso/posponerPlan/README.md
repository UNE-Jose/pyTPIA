<div align="right">

<sub>[Inicio](../../../../README.md) · [Estructura](../../../../ESTRUCTURA.md) · [RUP](../../../README.md) [ [Modelo del dominio](../../../00-modelo-del-dominio/README.md) · [Actores y casos de uso](../../01-actores-casos-uso/README.md) · [Priorización](../../02-priorizar-casos-uso/README.md) · [Detalle](../README.md) [ **`posponerPlan()`** ] · [Prototipo navegable](../../04-prototipo-navegable/README.md) ] · [Documentación](../../../../docs/README.md)</sub>

</div>

# Planificador inteligente de planes > `posponerPlan()`

<div align="center">

**[Información del caso de uso](#información-del-caso-de-uso)** &nbsp;·&nbsp; **[Flujo de eventos](#flujo-de-eventos)** &nbsp;·&nbsp; **[Notas de diseño](#notas-de-diseño-y-trazabilidad)** &nbsp;·&nbsp; **[Referencias](#referencias)**

</div>

Especificación y prototipado del caso de uso `posponerPlan()` (lote `L2`, estado: `✅ completado`).

<div align="center">

| ![Especificación de `posponerPlan()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/posponerPlan/especificacion.svg) |
|-|
| <div align="right"><sup>Código fuente: [especificacion.puml](especificacion.puml)</sup></div> |

</div>

<div align="center">

| ![Wireframe de `posponerPlan()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/posponerPlan/wireframe.svg) |
|-|
| <div align="right"><sup>Código fuente: [wireframes.puml](wireframes.puml)</sup></div> |

</div>

## Información del caso de uso

<div align="center">

| Atributo | Valor |
|-|-|
| **Actor** | `Promotor` (exclusivo) |
| **Objetivo** | Reprogramar un `Plan` confirmado o pendiente a una nueva fecha u horario (o dejarlo `SIN PLANIFICAR`), actualizando `Calendario` (`RF-24`, `RF-28`, `RN-09`) |
| **Tipo** | Primario, esencial |
| **Nivel** | Objetivo de usuario |

</div>

## Flujo de eventos

### Flujo principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
|:-:|-|
| 1 | `Promotor` solicita posponer el plan desde `PLAN_ABIERTO` (frecuentemente tras recibir la alarma `RF-29`). |
| 2 | El sistema permite fijar nueva fecha/horario (`-> PROPUESTO`) o pasar a `SIN PLANIFICAR` sin fecha. |
| 3 | `Promotor` confirma; el sistema actualiza `Plan` y sincroniza `Calendario` (`RF-24`). |

### Flujos alternativos y excepciones

| Punto de desviación | Descripción y resolución del sistema |
|-|-|
| Paso 3 (Fecha pasada o plan ya iniciado/realizado) | Rechaza el cambio manteniendo el plan sin alteraciones. |
| Paso 3 (Cancelación) | Vuelve a `PLAN_ABIERTO` sin posponer. |

## Notas de diseño y trazabilidad

- **Respuesta directa a bajas bajo mínimo (`RF-29`, `RN-09`)**: cubre tanto el paso `Confirmado --> SinPlanificar` como la reprogramación inmediata a `Propuesto`.

## Referencias

- [Diagrama de contexto de `Promotor`](../../01-actores-casos-uso/diagramaContextoPromotor.puml) — `PLAN_ABIERTO --> PLAN_ABIERTO : posponerPlan()`
- [Estados de `Plan`](../../../00-modelo-del-dominio/estados-entidades/plan.puml) — `Confirmado --> SinPlanificar`
- [Revision01](../../../../docs/sesiones/revision01.md) — `RF-28`, `RF-29`, `RN-09`

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
