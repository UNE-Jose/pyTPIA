<div align="right">

<sub>[Inicio](../../../../README.md) · [Estructura](../../../../ESTRUCTURA.md) · [RUP](../../../README.md) [ [Modelo del dominio](../../../00-modelo-del-dominio/README.md) · [Actores y casos de uso](../../01-actores-casos-uso/README.md) · [Priorización](../../02-priorizar-casos-uso/README.md) · [Detalle](../README.md) [ **`designarPromotor()`** ] · [Prototipo navegable](../../04-prototipo-navegable/README.md) ] · [Documentación](../../../../docs/README.md)</sub>

</div>

# Planificador inteligente de planes > `designarPromotor()`

<div align="center">

**[Información del caso de uso](#información-del-caso-de-uso)** &nbsp;·&nbsp; **[Flujo de eventos](#flujo-de-eventos)** &nbsp;·&nbsp; **[Notas de diseño](#notas-de-diseño-y-trazabilidad)** &nbsp;·&nbsp; **[Referencias](#referencias)**

</div>

Especificación y prototipado del caso de uso `designarPromotor()` (lote `L2`, estado: `✅ completado`).

<div align="center">

| ![Especificación de `designarPromotor()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/designarPromotor/especificacion.svg) |
|-|
| <div align="right"><sup>Código fuente: [especificacion.puml](especificacion.puml)</sup></div> |

</div>

<div align="center">

| ![Wireframe de `designarPromotor()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/designarPromotor/wireframe.svg) |
|-|
| <div align="right"><sup>Código fuente: [wireframes.puml](wireframes.puml)</sup></div> |

</div>

## Información del caso de uso

<div align="center">

| Atributo | Valor |
|-|-|
| **Actor** | `Promotor` (exclusivo) |
| **Objetivo** | Designar a otro miembro del `Grupo` como copromotor del `Plan` (`RF-22`) |
| **Tipo** | Primario, esencial |
| **Nivel** | Objetivo de usuario |

</div>

## Flujo de eventos

### Flujo principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
|:-:|-|
| 1 | `Promotor` solicita designar copromotor desde `PLAN_ABIERTO`. |
| 2 | El sistema lista los miembros del `Grupo` que todavía no son promotores del plan. |
| 3 | `Promotor` selecciona a un miembro y el sistema le añade la relación `promueve` sobre `Plan` (`RF-22`). |

### Flujos alternativos y excepciones

| Punto de desviación | Descripción y resolución del sistema |
|-|-|
| Paso 2 (Sin candidatos o plan `REALIZADO`) | Informa y retorna a `PLAN_ABIERTO`. |
| Paso 3 (Cancelación) | Retorna a `PLAN_ABIERTO` sin cambios. |

## Notas de diseño y trazabilidad

- **Multiplicidad `0..*` de promotores**: introducida en `Revision01` sección `4.4` (`RF-22`) y modelada en `diagramaDeClasesFormal.puml` (`Usuario "0..*" -- "0..*" Plan : promueve`).

## Referencias

- [Diagrama de contexto de `Promotor`](../../01-actores-casos-uso/diagramaContextoPromotor.puml) — `PLAN_ABIERTO --> PLAN_ABIERTO : designarPromotor()`
- [Revision01](../../../../docs/sesiones/revision01.md) — `RF-22`, sección `4.4`

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
