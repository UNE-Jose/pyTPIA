<div align="right">

<sub>[Inicio](../../../../README.md) · [Estructura](../../../../ESTRUCTURA.md) · [RUP](../../../README.md) [ [Modelo del dominio](../../../00-modelo-del-dominio/README.md) · [Actores y casos de uso](../../01-actores-casos-uso/README.md) · [Priorización](../../02-priorizar-casos-uso/README.md) · [Detalle](../README.md) [ **`consultarPlan()`** ] · [Prototipo navegable](../../04-prototipo-navegable/README.md) ] · [Documentación](../../../../docs/README.md)</sub>

</div>

# Planificador inteligente de planes > `consultarPlan()`

<div align="center">

**[Información del caso de uso](#información-del-caso-de-uso)** &nbsp;·&nbsp; **[Flujo de eventos](#flujo-de-eventos)** &nbsp;·&nbsp; **[Notas de diseño](#notas-de-diseño-y-trazabilidad)** &nbsp;·&nbsp; **[Referencias](#referencias)**

</div>

Especificación y prototipado del caso de uso `consultarPlan()` (lote `L2`, estado: `✅ completado`).

<div align="center">

| ![Especificación de `consultarPlan()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/consultarPlan/especificacion.svg) |
|-|
| <div align="right"><sup>Código fuente: [especificacion.puml](especificacion.puml)</sup></div> |

</div>

<div align="center">

| Vista Usuario | Vista Promotor |
|:-:|:-:|
| ![Wireframe `Vista Usuario` de `consultarPlan()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/consultarPlan/wireframe.svg) | ![Wireframe `Vista Promotor` de `consultarPlan()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/consultarPlan/wireframe-promotor.svg) |
| <div align="right"><sup>Código fuente: [wireframes.puml](wireframes.puml)</sup></div> |

</div>

## Información del caso de uso

<div align="center">

| Atributo | Valor |
|-|-|
| **Actor** | `Usuario` (heredado por `AdminGrupo`, `DuenoGrupo` y `Promotor`) |
| **Objetivo** | Visualizar los detalles completos de un `Plan`, sus promotores, asistentes, recomendación IA y valoraciones (`PLAN_ABIERTO`) |
| **Tipo** | Primario, esencial |
| **Nivel** | Objetivo de usuario |

</div>

## Flujo de eventos

### Flujo principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
|:-:|-|
| 1 | `Usuario` accede a un plan desde `SESION_INICIADA`, `GRUPO_ABIERTO`, `CALENDARIO_ABIERTO` o `ACTIVIDADES_ABIERTO`. |
| 2 | El sistema muestra los atributos, promotores, asistentes, explicación IA (`RNF-01`), actividades y acciones disponibles para su rol y estado. |

## Notas de diseño y trazabilidad

- **Múltiples entradas y salidas del contexto**: refleja todos los retornos de `diagramaContextoUsuario.puml` y `diagramaContextoPromotor.puml`.

## Referencias

- [Diagrama de contexto de `Usuario`](../../01-actores-casos-uso/diagramaContextoUsuario.puml) — entradas y salidas de `PLAN_ABIERTO`
- [Diagrama de contexto de `Promotor`](../../01-actores-casos-uso/diagramaContextoPromotor.puml) — acciones adicionales sobre `PLAN_ABIERTO`

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
