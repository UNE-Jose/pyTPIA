<div align="right">

<sub>[Inicio](../../../../README.md) · [Estructura](../../../../ESTRUCTURA.md) · [RUP](../../../README.md) [ [Modelo del dominio](../../../00-modelo-del-dominio/README.md) · [Actores y casos de uso](../../01-actores-casos-uso/README.md) · [Priorización](../../02-priorizar-casos-uso/README.md) · [Detalle](../README.md) [ **`editarPlan()`** ] · [Prototipo navegable](../../04-prototipo-navegable/README.md) ] · [Documentación](../../../../docs/README.md)</sub>

</div>

# Planificador inteligente de planes > `editarPlan()`

<div align="center">

**[Información del caso de uso](#información-del-caso-de-uso)** &nbsp;·&nbsp; **[Flujo de eventos](#flujo-de-eventos)** &nbsp;·&nbsp; **[Notas de diseño](#notas-de-diseño-y-trazabilidad)** &nbsp;·&nbsp; **[Referencias](#referencias)**

</div>

Especificación y prototipado del caso de uso `editarPlan()` (lote `L2`, estado: `✅ completado`).

<div align="center">

| ![Especificación de `editarPlan()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/editarPlan/especificacion.svg) |
|-|
| <div align="right"><sup>Código fuente: [especificacion.puml](especificacion.puml)</sup></div> |

</div>

<div align="center">

| ![Wireframe de `editarPlan()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/editarPlan/wireframe.svg) |
|-|
| <div align="right"><sup>Código fuente: [wireframes.puml](wireframes.puml)</sup></div> |

</div>

## Información del caso de uso

<div align="center">

| Atributo | Valor |
|-|-|
| **Actor** | `Promotor` (exclusivo de promotores del `Plan`) |
| **Objetivo** | Modificar los datos de un `Plan` editable y sincronizar automáticamente los cambios de fecha u horario en `Calendario` (`RF-24`) |
| **Tipo** | Primario, esencial |
| **Nivel** | Objetivo de usuario |

</div>

## Flujo de eventos

### Flujo principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
|:-:|-|
| 1 | `Promotor` solicita editar el plan desde `PLAN_ABIERTO`. |
| 2 | El sistema verifica que no esté `EN CURSO` ni `REALIZADO` y muestra el formulario con los datos vigentes. |
| 3 | `Promotor` modifica los campos y solicita guardar. |
| 4 | El sistema valida y actualiza `Plan` y su entrada en `Calendario` (`RF-24`; si estaba `SIN PLANIFICAR` y fija nueva fecha, pasa a `PROPUESTO`). |

### Flujos alternativos y excepciones

| Punto de desviación | Descripción y resolución del sistema |
|-|-|
| Paso 2 (Plan `EN CURSO` o `REALIZADO`) | Bloquea la edición y retorna a `PLAN_ABIERTO`. |
| Paso 4 (Datos inválidos) | Presenta error de validación sin aplicar cambios. |
| Paso 3 (Cancelación) | Retorna a `PLAN_ABIERTO` sin modificaciones. |

## Notas de diseño y trazabilidad

- **Sincronización con `Calendario` (`RF-24`, `Revision01` 4.5)**: mover un plan de día u hora actualiza automáticamente los calendarios vinculados.

## Referencias

- [Diagrama de contexto de `Promotor`](../../01-actores-casos-uso/diagramaContextoPromotor.puml) — `PLAN_ABIERTO --> PLAN_ABIERTO : editarPlan()`
- [Estados de `Plan`](../../../00-modelo-del-dominio/estados-entidades/plan.puml) — modificación / reprogramación

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
