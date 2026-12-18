<div align="right">

<sub>[Inicio](../../../../README.md) · [Estructura](../../../../ESTRUCTURA.md) · [RUP](../../../README.md) [ [Modelo del dominio](../../../00-modelo-del-dominio/README.md) · [Actores y casos de uso](../../01-actores-casos-uso/README.md) · [Priorización](../../02-priorizar-casos-uso/README.md) · [Detalle](../README.md) [ **`eliminarPlan()`** ] · [Prototipo navegable](../../04-prototipo-navegable/README.md) ] · [Documentación](../../../../docs/README.md)</sub>

</div>

# Planificador inteligente de planes > `eliminarPlan()`

<div align="center">

**[Información del caso de uso](#información-del-caso-de-uso)** &nbsp;·&nbsp; **[Flujo de eventos](#flujo-de-eventos)** &nbsp;·&nbsp; **[Notas de diseño](#notas-de-diseño-y-trazabilidad)** &nbsp;·&nbsp; **[Referencias](#referencias)**

</div>

Especificación y prototipado del caso de uso `eliminarPlan()` (lote `L2`, estado: `✅ completado`).

<div align="center">

| ![Especificación de `eliminarPlan()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/eliminarPlan/especificacion.svg) |
|-|
| <div align="right"><sup>Código fuente: [especificacion.puml](especificacion.puml)</sup></div> |

</div>

<div align="center">

| ![Wireframe de `eliminarPlan()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/eliminarPlan/wireframe.svg) |
|-|
| <div align="right"><sup>Código fuente: [wireframes.puml](wireframes.puml)</sup></div> |

</div>

## Información del caso de uso

<div align="center">

| Atributo | Valor |
|-|-|
| **Actor** | `Promotor` (exclusivo) |
| **Objetivo** | Eliminar definitivamente un `Plan` que permanece en `PLAN PENDIENTE` o `SIN PLANIFICAR`, bloqueando el borrado si está `EN CURSO` o `REALIZADO` (`RN-08`) |
| **Tipo** | Primario, esencial |
| **Nivel** | Objetivo de usuario |

</div>

## Flujo de eventos

### Flujo principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
|:-:|-|
| 1 | `Promotor` solicita eliminar un plan desde `PLAN_ABIERTO`. |
| 2 | El sistema verifica que el estado sea `PLAN PENDIENTE` o `SIN PLANIFICAR` (nunca `EN CURSO` ni `REALIZADO`) y solicita confirmación. |
| 3 | `Promotor` confirma; el sistema elimina el plan, limpia calendarios y retorna a `GRUPO_ABIERTO`. |

### Flujos alternativos y excepciones

| Punto de desviación | Descripción y resolución del sistema |
|-|-|
| Paso 2 (Plan `EN CURSO` o `REALIZADO`) | Bloquea la eliminación siguiendo `estados-entidades/plan.puml` y retorna a `PLAN_ABIERTO`. |
| Paso 3 (Cancelación) | Retorna a `PLAN_ABIERTO` sin eliminar el plan. |

## Notas de diseño y trazabilidad

- **Alineación exacta con `estados-entidades/plan.puml`**: `Pendiente --> [*]` y `SinPlanificar --> [*]`; `EnCurso` y `Realizado` jamás permiten eliminación.

## Referencias

- [Diagrama de contexto de `Promotor`](../../01-actores-casos-uso/diagramaContextoPromotor.puml) — `PLAN_ABIERTO --> GRUPO_ABIERTO : eliminarPlan()`
- [Estados de `Plan`](../../../00-modelo-del-dominio/estados-entidades/plan.puml) — eliminación bloqueada en curso/realizado
- [Revision01](../../../../docs/sesiones/revision01.md) — `RN-08`, sección `4.6`

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
