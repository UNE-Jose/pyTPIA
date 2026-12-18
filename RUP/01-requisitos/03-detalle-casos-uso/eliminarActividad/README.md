<div align="right">

<sub>[Inicio](../../../../README.md) · [Estructura](../../../../ESTRUCTURA.md) · [RUP](../../../README.md) [ [Modelo del dominio](../../../00-modelo-del-dominio/README.md) · [Actores y casos de uso](../../01-actores-casos-uso/README.md) · [Priorización](../../02-priorizar-casos-uso/README.md) · [Detalle](../README.md) [ **`eliminarActividad()`** ] · [Prototipo navegable](../../04-prototipo-navegable/README.md) ] · [Documentación](../../../../docs/README.md)</sub>

</div>

# Planificador inteligente de planes > `eliminarActividad()`

<div align="center">

**[Información del caso de uso](#información-del-caso-de-uso)** &nbsp;·&nbsp; **[Flujo de eventos](#flujo-de-eventos)** &nbsp;·&nbsp; **[Notas de diseño](#notas-de-diseño-y-trazabilidad)** &nbsp;·&nbsp; **[Referencias](#referencias)**

</div>

Especificación y prototipado del caso de uso `eliminarActividad()` (lote `L3`, estado: `✅ completado`).

<div align="center">

| ![Especificación de `eliminarActividad()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/eliminarActividad/especificacion.svg) |
|-|
| <div align="right"><sup>Código fuente: [especificacion.puml](especificacion.puml)</sup></div> |

</div>

<div align="center">

| ![Wireframe de `eliminarActividad()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/eliminarActividad/wireframe.svg) |
|-|
| <div align="right"><sup>Código fuente: [wireframes.puml](wireframes.puml)</sup></div> |

</div>

## Información del caso de uso

<div align="center">

| Atributo | Valor |
|-|-|
| **Actor** | `Promotor` (exclusivo) |
| **Objetivo** | Eliminar directamente una `Actividad` de `ACTIVIDAD ACTIVA` (sin estado `DESCARTADA`) siempre que el `Plan` no esté `EN CURSO` ni `REALIZADO` |
| **Tipo** | Primario, esencial |
| **Nivel** | Objetivo de usuario |

</div>

## Flujo de eventos

### Flujo principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
|:-:|-|
| 1 | `Promotor` solicita eliminar una actividad desde `ACTIVIDADES_ABIERTO` o `ACTIVIDAD_ABIERTO`. |
| 2 | El sistema verifica que pertenezca a `ACTIVIDAD ACTIVA` y que el plan no esté `EN CURSO` ni `REALIZADO`, pidiendo confirmación. |
| 3 | `Promotor` confirma; el sistema realiza borrado directo (`[*]`) y retorna a `ACTIVIDADES_ABIERTO` (o `PLAN_ABIERTO`). |

### Flujos alternativos y excepciones

| Punto de desviación | Descripción y resolución del sistema |
|-|-|
| Paso 2 (Actividad `REALIZADA` o plan en curso/realizado) | Bloquea la eliminación y mantiene la actividad intacta. |
| Paso 3 (Cancelación) | Cancela sin borrar. |

## Notas de diseño y trazabilidad

- **Opción A aprobada (`estados-entidades/actividad.puml`)**: elimina por completo el antiguo estado `DESCARTADA`, pasando directo a `[*]`.

## Referencias

- [Diagrama de contexto de `Promotor`](../../01-actores-casos-uso/diagramaContextoPromotor.puml) — salidas de `eliminarActividad()`
- [Estados de `Actividad`](../../../00-modelo-del-dominio/estados-entidades/actividad.puml) — `Activa --> [*] : eliminación`

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
