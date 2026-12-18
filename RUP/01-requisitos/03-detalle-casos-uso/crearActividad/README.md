<div align="right">

<sub>[Inicio](../../../../README.md) · [Estructura](../../../../ESTRUCTURA.md) · [RUP](../../../README.md) [ [Modelo del dominio](../../../00-modelo-del-dominio/README.md) · [Actores y casos de uso](../../01-actores-casos-uso/README.md) · [Priorización](../../02-priorizar-casos-uso/README.md) · [Detalle](../README.md) [ **`crearActividad()`** ] · [Prototipo navegable](../../04-prototipo-navegable/README.md) ] · [Documentación](../../../../docs/README.md)</sub>

</div>

# Planificador inteligente de planes > `crearActividad()`

<div align="center">

**[Información del caso de uso](#información-del-caso-de-uso)** &nbsp;·&nbsp; **[Flujo de eventos](#flujo-de-eventos)** &nbsp;·&nbsp; **[Notas de diseño](#notas-de-diseño-y-trazabilidad)** &nbsp;·&nbsp; **[Referencias](#referencias)**

</div>

Especificación y prototipado del caso de uso `crearActividad()` (lote `L3`, estado: `✅ completado`).

<div align="center">

| ![Especificación de `crearActividad()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/crearActividad/especificacion.svg) |
|-|
| <div align="right"><sup>Código fuente: [especificacion.puml](especificacion.puml)</sup></div> |

</div>

<div align="center">

| ![Wireframe de `crearActividad()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/crearActividad/wireframe.svg) |
|-|
| <div align="right"><sup>Código fuente: [wireframes.puml](wireframes.puml)</sup></div> |

</div>

## Información del caso de uso

<div align="center">

| Atributo | Valor |
|-|-|
| **Actor** | `Promotor` (exclusivo) |
| **Objetivo** | Añadir una nueva `Actividad` propuesta (`PROPUESTA` en `ACTIVIDAD ACTIVA`) dentro de un `Plan` editable (`RF-08`, `RF-25`) |
| **Tipo** | Primario, esencial |
| **Nivel** | Objetivo de usuario |

</div>

## Flujo de eventos

### Flujo principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
|:-:|-|
| 1 | `Promotor` solicita crear actividad desde `PLAN_ABIERTO` o `ACTIVIDADES_ABIERTO`. |
| 2 | El sistema verifica que el plan siga editable y permite introducir datos incluyendo `estacionalidad` (`RF-25`). |
| 3 | `Promotor` introduce los datos y solicita crear. |
| 4 | El sistema crea `Actividad` (`origen = miembro`, `estado = propuesta`) y abre `ACTIVIDAD_ABIERTO`. |

### Flujos alternativos y excepciones

| Punto de desviación | Descripción y resolución del sistema |
|-|-|
| Paso 2 (Plan `EN CURSO` o `REALIZADO`) | Bloquea la creación de nuevas actividades. |
| Paso 4 (Datos inválidos) | Presenta error sin crear registro. |
| Paso 3 (Cancelación) | Retorna sin crear cambios. |

## Notas de diseño y trazabilidad

- **Estacionalidad (`RF-25`, `Revision01` 4.5)**: incorpora las temporadas (`invierno`, `primavera`, `verano`, `otoño`, `todo_el_año`) definidas por Cotarelo.

## Referencias

- [Diagrama de contexto de `Promotor`](../../01-actores-casos-uso/diagramaContextoPromotor.puml) — `PLAN_ABIERTO` / `ACTIVIDADES_ABIERTO --> ACTIVIDAD_ABIERTO : crearActividad()`
- [Estados de `Actividad`](../../../00-modelo-del-dominio/estados-entidades/actividad.puml) — `[*] --> Propuesta`

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
