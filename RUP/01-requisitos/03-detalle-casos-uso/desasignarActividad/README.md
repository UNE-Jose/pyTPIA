<div align="right">

<sub>[Inicio](../../../../README.md) · [Estructura](../../../../ESTRUCTURA.md) · [RUP](../../../README.md) [ [Modelo del dominio](../../../00-modelo-del-dominio/README.md) · [Actores y casos de uso](../../01-actores-casos-uso/README.md) · [Priorización](../../02-priorizar-casos-uso/README.md) · [Detalle](../README.md) [ **`desasignarActividad()`** ] · [Prototipo navegable](../../04-prototipo-navegable/README.md) ] · [Documentación](../../../../docs/README.md)</sub>

</div>

# Planificador inteligente de planes > `desasignarActividad()`

<div align="center">

**[Información del caso de uso](#información-del-caso-de-uso)** &nbsp;·&nbsp; **[Flujo de eventos](#flujo-de-eventos)** &nbsp;·&nbsp; **[Notas de diseño](#notas-de-diseño-y-trazabilidad)** &nbsp;·&nbsp; **[Referencias](#referencias)**

</div>

Especificación y prototipado del caso de uso `desasignarActividad()` (lote `L3`, estado: `✅ completado`).

<div align="center">

| ![Especificación de `desasignarActividad()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/desasignarActividad/especificacion.svg) |
|-|
| <div align="right"><sup>Código fuente: [especificacion.puml](especificacion.puml)</sup></div> |

</div>

<div align="center">

| ![Wireframe de `desasignarActividad()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/desasignarActividad/wireframe.svg) |
|-|
| <div align="right"><sup>Código fuente: [wireframes.puml](wireframes.puml)</sup></div> |

</div>

## Información del caso de uso

<div align="center">

| Atributo | Valor |
|-|-|
| **Actor** | `Promotor` (exclusivo) |
| **Objetivo** | Devolver una `Actividad` de `ASIGNADA` a `PROPUESTA` sin borrarla mientras el `Plan` sea editable (`Opción A`) |
| **Tipo** | Primario, esencial |
| **Nivel** | Objetivo de usuario |

</div>

## Flujo de eventos

### Flujo principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
|:-:|-|
| 1 | `Promotor` solicita desasignar una actividad desde `ACTIVIDADES_ABIERTO` o `ACTIVIDAD_ABIERTO`. |
| 2 | El sistema verifica estado `ASIGNADA` y plan editable, devolviendo la actividad a `PROPUESTA` sin eliminarla. |

### Flujos alternativos y excepciones

| Punto de desviación | Descripción y resolución del sistema |
|-|-|
| Paso 2 (Plan ya confirmado/en curso/realizado) | Bloquea la desasignación y conserva el estado `ASIGNADA`. |

## Notas de diseño y trazabilidad

- **Mejora clave de la Opción A**: evita tener que borrar y volver a teclear una actividad cuando simplemente sale del plan actual.

## Referencias

- [Diagrama de contexto de `Promotor`](../../01-actores-casos-uso/diagramaContextoPromotor.puml) — `desasignarActividad()` en listado y detalle
- [Estados de `Actividad`](../../../00-modelo-del-dominio/estados-entidades/actividad.puml) — `Asignada --> Propuesta : [Plan editable]`

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
