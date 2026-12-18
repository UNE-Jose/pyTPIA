<div align="right">

<sub>[Inicio](../../../../README.md) · [Estructura](../../../../ESTRUCTURA.md) · [RUP](../../../README.md) [ [Modelo del dominio](../../../00-modelo-del-dominio/README.md) · [Actores y casos de uso](../../01-actores-casos-uso/README.md) · [Priorización](../../02-priorizar-casos-uso/README.md) · [Detalle](../README.md) [ **`consultarActividades()`** ] · [Prototipo navegable](../../04-prototipo-navegable/README.md) ] · [Documentación](../../../../docs/README.md)</sub>

</div>

# Planificador inteligente de planes > `consultarActividades()`

<div align="center">

**[Información del caso de uso](#información-del-caso-de-uso)** &nbsp;·&nbsp; **[Flujo de eventos](#flujo-de-eventos)** &nbsp;·&nbsp; **[Notas de diseño](#notas-de-diseño-y-trazabilidad)** &nbsp;·&nbsp; **[Referencias](#referencias)**

</div>

Especificación y prototipado del caso de uso `consultarActividades()` (lote `L2`, estado: `✅ completado`).

<div align="center">

| ![Especificación de `consultarActividades()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/consultarActividades/especificacion.svg) |
|-|
| <div align="right"><sup>Código fuente: [especificacion.puml](especificacion.puml)</sup></div> |

</div>

<div align="center">

| ![Wireframe de `consultarActividades()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/consultarActividades/wireframe.svg) |
|-|
| <div align="right"><sup>Código fuente: [wireframes.puml](wireframes.puml)</sup></div> |

</div>

## Información del caso de uso

<div align="center">

| Atributo | Valor |
|-|-|
| **Actor** | `Usuario` (heredado por `AdminGrupo`, `DuenoGrupo` y `Promotor`) |
| **Objetivo** | Consultar el catálogo de actividades (`PROPUESTA`, `ASIGNADA`, `REALIZADA`) vinculadas a un `Plan` concreto (`ACTIVIDADES_ABIERTO`) |
| **Tipo** | Primario, esencial |
| **Nivel** | Objetivo de usuario |

</div>

## Flujo de eventos

### Flujo principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
|:-:|-|
| 1 | `Usuario` solicita consultar actividades desde `PLAN_ABIERTO` o retorna desde `ACTIVIDAD_ABIERTO`. |
| 2 | El sistema muestra las actividades del plan con su categoría, estacionalidad (`RF-25`), coste, duración y estado, habilitando `seleccionarActividad()` y `consultarPlan()`. |

## Notas de diseño y trazabilidad

- **Estado conservado por indicación docente (`D-08`)**: mantiene `ACTIVIDADES_ABIERTO` + `ACTIVIDAD_ABIERTO` siguiendo la revisión de Masías (`Revision01` sección `4.4`).

## Referencias

- [Diagrama de contexto de `Usuario`](../../01-actores-casos-uso/diagramaContextoUsuario.puml) — `PLAN_ABIERTO` / `ACTIVIDAD_ABIERTO --> ACTIVIDADES_ABIERTO : consultarActividades()`
- [Estados de `Actividad`](../../../00-modelo-del-dominio/estados-entidades/actividad.puml) — `PROPUESTA`, `ASIGNADA`, `REALIZADA`

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
