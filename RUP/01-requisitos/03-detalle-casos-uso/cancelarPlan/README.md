<div align="right">

<sub>[Inicio](../../../../README.md) · [Estructura](../../../../ESTRUCTURA.md) · [RUP](../../../README.md) [ [Modelo del dominio](../../../00-modelo-del-dominio/README.md) · [Actores y casos de uso](../../01-actores-casos-uso/README.md) · [Priorización](../../02-priorizar-casos-uso/README.md) · [Detalle](../README.md) [ **`cancelarPlan()`** ] · [Prototipo navegable](../../04-prototipo-navegable/README.md) ] · [Documentación](../../../../docs/README.md)</sub>

</div>

# Planificador inteligente de planes > `cancelarPlan()`

<div align="center">

**[Información del caso de uso](#información-del-caso-de-uso)** &nbsp;·&nbsp; **[Flujo de eventos](#flujo-de-eventos)** &nbsp;·&nbsp; **[Notas de diseño](#notas-de-diseño-y-trazabilidad)** &nbsp;·&nbsp; **[Referencias](#referencias)**

</div>

Especificación y prototipado del caso de uso `cancelarPlan()` (lote `L2`, estado: `✅ completado`).

<div align="center">

| ![Especificación de `cancelarPlan()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/cancelarPlan/especificacion.svg) |
|-|
| <div align="right"><sup>Código fuente: [especificacion.puml](especificacion.puml)</sup></div> |

</div>

<div align="center">

| ![Wireframe de `cancelarPlan()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/cancelarPlan/wireframe.svg) |
|-|
| <div align="right"><sup>Código fuente: [wireframes.puml](wireframes.puml)</sup></div> |

</div>

## Información del caso de uso

<div align="center">

| Atributo | Valor |
|-|-|
| **Actor** | `Promotor`, `Tiempo` |
| **Objetivo** | Pasar un `Plan` en `PLAN PENDIENTE` a `SIN PLANIFICAR` retirándolo del `Calendario` pero conservándolo reutilizable (`RF-28`) |
| **Tipo** | Primario, esencial |
| **Nivel** | Objetivo de usuario |

</div>

## Flujo de eventos

### Flujo principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
|:-:|-|
| 1 | `Promotor` solicita cancelar desde `PLAN_ABIERTO` (o `Tiempo` vence una fecha pendiente sin confirmar). |
| 2 | El sistema verifica estado `PLAN PENDIENTE`, advierte que se retirará del `Calendario` conservando el plan en `SIN PLANIFICAR` y solicita confirmación. |
| 3 | `Promotor` confirma; el plan pasa a `SIN PLANIFICAR` y libera su fecha en `Calendario`. |

### Flujos alternativos y excepciones

| Punto de desviación | Descripción y resolución del sistema |
|-|-|
| Paso 2 (Plan `EN CURSO`, `REALIZADO` o ya `SIN PLANIFICAR`) | Bloquea la transición y mantiene `PLAN_ABIERTO`. |
| Paso 3 (Cancelación de acción) | Retorna a `PLAN_ABIERTO` sin alterar el estado del plan. |

## Notas de diseño y trazabilidad

- **Sin estado `DESCARTADO` ni `ARCHIVADO`**: conforme al modelo de dominio v3, `cancelarPlan()` y vencimiento por `Tiempo` convergen en `SIN PLANIFICAR` (`estados-entidades/plan.puml` línea 26).

## Referencias

- [Diagrama de contexto de `Promotor`](../../01-actores-casos-uso/diagramaContextoPromotor.puml) — `PLAN_ABIERTO --> PLAN_ABIERTO : cancelarPlan()`
- [Estados de `Plan`](../../../00-modelo-del-dominio/estados-entidades/plan.puml) — `Pendiente --> SinPlanificar`
- [Revision01](../../../../docs/sesiones/revision01.md) — `RF-28`, sección `4.6`

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
