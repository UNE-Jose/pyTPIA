<div align="right">

<sub>[Inicio](../../../../README.md) · [Estructura](../../../../ESTRUCTURA.md) · [RUP](../../../README.md) [ [Modelo del dominio](../../../00-modelo-del-dominio/README.md) · [Actores y casos de uso](../../01-actores-casos-uso/README.md) · [Priorización](../../02-priorizar-casos-uso/README.md) · [Detalle](../README.md) [ **`confirmarPlan()`** ] · [Prototipo navegable](../../04-prototipo-navegable/README.md) ] · [Documentación](../../../../docs/README.md)</sub>

</div>

# Planificador inteligente de planes > `confirmarPlan()`

<div align="center">

**[Información del caso de uso](#información-del-caso-de-uso)** &nbsp;·&nbsp; **[Flujo de eventos](#flujo-de-eventos)** &nbsp;·&nbsp; **[Notas de diseño](#notas-de-diseño-y-trazabilidad)** &nbsp;·&nbsp; **[Referencias](#referencias)**

</div>

Especificación y prototipado del caso de uso `confirmarPlan()` (lote `L2`, estado: `✅ completado`).

<div align="center">

| ![Especificación de `confirmarPlan()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/confirmarPlan/especificacion.svg) |
|-|
| <div align="right"><sup>Código fuente: [especificacion.puml](especificacion.puml)</sup></div> |

</div>

<div align="center">

| ![Wireframe de `confirmarPlan()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/confirmarPlan/wireframe.svg) |
|-|
| <div align="right"><sup>Código fuente: [wireframes.puml](wireframes.puml)</sup></div> |

</div>

## Información del caso de uso

<div align="center">

| Atributo | Valor |
|-|-|
| **Actor** | `Promotor`, `Tiempo` |
| **Objetivo** | Consolidar un `Plan` de `PROPUESTO` o `RECOMENDADO` a estado `CONFIRMADO` cuando cumple el mínimo de asistentes (`RN-07`) |
| **Tipo** | Primario, esencial |
| **Nivel** | Objetivo de usuario |

</div>

## Flujo de eventos

### Flujo principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
|:-:|-|
| 1 | `Promotor` solicita confirmar desde `PLAN_ABIERTO` (o `Tiempo` dispara el cierre por fecha). |
| 2 | El sistema verifica `confirmados >= minimoAsistentes` (`RN-07`), cambia `Plan.estado` a `CONFIRMADO` y cierra propuestas de actividad no asignadas. |

### Flujos alternativos y excepciones

| Punto de desviación | Descripción y resolución del sistema |
|-|-|
| Paso 2 (Mínimo no alcanzado) | Informa que aún faltan confirmaciones individuales (`confirmarAsistencia()`) y mantiene `PLAN_ABIERTO` sin confirmar. |

## Notas de diseño y trazabilidad

- **Alineación con `estados-entidades/actividad.puml`**: al confirmarse el plan, las actividades que quedaron en `PROPUESTA` pasan a `[*]`.

## Referencias

- [Diagrama de contexto de `Promotor`](../../01-actores-casos-uso/diagramaContextoPromotor.puml) — `PLAN_ABIERTO --> PLAN_ABIERTO : confirmarPlan()`
- [Estados de `Plan`](../../../00-modelo-del-dominio/estados-entidades/plan.puml) — paso a `CONFIRMADO`

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
