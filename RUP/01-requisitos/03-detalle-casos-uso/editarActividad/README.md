<div align="right">

<sub>[Inicio](../../../../README.md) · [Estructura](../../../../ESTRUCTURA.md) · [RUP](../../../README.md) [ [Modelo del dominio](../../../00-modelo-del-dominio/README.md) · [Actores y casos de uso](../../01-actores-casos-uso/README.md) · [Priorización](../../02-priorizar-casos-uso/README.md) · [Detalle](../README.md) [ **`editarActividad()`** ] · [Prototipo navegable](../../04-prototipo-navegable/README.md) ] · [Documentación](../../../../docs/README.md)</sub>

</div>

# Planificador inteligente de planes > `editarActividad()`

<div align="center">

**[Información del caso de uso](#información-del-caso-de-uso)** &nbsp;·&nbsp; **[Flujo de eventos](#flujo-de-eventos)** &nbsp;·&nbsp; **[Notas de diseño](#notas-de-diseño-y-trazabilidad)** &nbsp;·&nbsp; **[Referencias](#referencias)**

</div>

Especificación y prototipado del caso de uso `editarActividad()` (lote `L3`, estado: `✅ completado`).

<div align="center">

| ![Especificación de `editarActividad()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/editarActividad/especificacion.svg) |
|-|
| <div align="right"><sup>Código fuente: [especificacion.puml](especificacion.puml)</sup></div> |

</div>

<div align="center">

| ![Wireframe de `editarActividad()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/editarActividad/wireframe.svg) |
|-|
| <div align="right"><sup>Código fuente: [wireframes.puml](wireframes.puml)</sup></div> |

</div>

## Información del caso de uso

<div align="center">

| Atributo | Valor |
|-|-|
| **Actor** | `Promotor` (exclusivo) |
| **Objetivo** | Modificar los atributos (incluida la estacionalidad) de una `Actividad` dentro de `ACTIVIDAD ACTIVA` |
| **Tipo** | Primario, esencial |
| **Nivel** | Objetivo de usuario |

</div>

## Flujo de eventos

### Flujo principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
|:-:|-|
| 1 | `Promotor` solicita editar desde `ACTIVIDAD_ABIERTO`. |
| 2 | El sistema verifica estado `ACTIVIDAD ACTIVA` y presenta el formulario con los valores actuales. |
| 3 | `Promotor` modifica los campos, guarda y retorna a `ACTIVIDAD_ABIERTO`. |

### Flujos alternativos y excepciones

| Punto de desviación | Descripción y resolución del sistema |
|-|-|
| Paso 2 (Actividad `REALIZADA`) | Bloquea modificaciones históricas tras finalizar el plan. |
| Paso 3 (Validación o cancelación) | Retorna a `ACTIVIDAD_ABIERTO` sin aplicar cambios inválidos o cancelados. |

## Notas de diseño y trazabilidad

- **Opción A de `Actividad`**: aplicable tanto en subestado `PROPUESTA` como en `ASIGNADA` (`estados-entidades/actividad.puml`).

## Referencias

- [Diagrama de contexto de `Promotor`](../../01-actores-casos-uso/diagramaContextoPromotor.puml) — `ACTIVIDAD_ABIERTO --> ACTIVIDAD_ABIERTO : editarActividad()`
- [Estados de `Actividad`](../../../00-modelo-del-dominio/estados-entidades/actividad.puml) — modificación en `PROPUESTA` y `ASIGNADA`

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
