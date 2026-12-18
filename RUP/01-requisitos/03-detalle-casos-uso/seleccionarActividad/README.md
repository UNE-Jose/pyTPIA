<div align="right">

<sub>[Inicio](../../../../README.md) · [Estructura](../../../../ESTRUCTURA.md) · [RUP](../../../README.md) [ [Modelo del dominio](../../../00-modelo-del-dominio/README.md) · [Actores y casos de uso](../../01-actores-casos-uso/README.md) · [Priorización](../../02-priorizar-casos-uso/README.md) · [Detalle](../README.md) [ **`seleccionarActividad()`** ] · [Prototipo navegable](../../04-prototipo-navegable/README.md) ] · [Documentación](../../../../docs/README.md)</sub>

</div>

# Planificador inteligente de planes > `seleccionarActividad()`

<div align="center">

**[Información del caso de uso](#información-del-caso-de-uso)** &nbsp;·&nbsp; **[Flujo de eventos](#flujo-de-eventos)** &nbsp;·&nbsp; **[Notas de diseño](#notas-de-diseño-y-trazabilidad)** &nbsp;·&nbsp; **[Referencias](#referencias)**

</div>

Especificación y prototipado del caso de uso `seleccionarActividad()` (lote `L3`, estado: `✅ completado`).

<div align="center">

| ![Especificación de `seleccionarActividad()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/seleccionarActividad/especificacion.svg) |
|-|
| <div align="right"><sup>Código fuente: [especificacion.puml](especificacion.puml)</sup></div> |

</div>

<div align="center">

| ![Wireframe de `seleccionarActividad()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/seleccionarActividad/wireframe.svg) |
|-|
| <div align="right"><sup>Código fuente: [wireframes.puml](wireframes.puml)</sup></div> |

</div>

## Información del caso de uso

<div align="center">

| Atributo | Valor |
|-|-|
| **Actor** | `Usuario` (heredado por `AdminGrupo`, `DuenoGrupo` y `Promotor`) |
| **Objetivo** | Abrir el detalle de una `Actividad` concreta desde `ACTIVIDADES_ABIERTO` (`ACTIVIDAD_ABIERTO`) sin bucle redundante interno (`D-08`) |
| **Tipo** | Primario, esencial |
| **Nivel** | Objetivo de usuario |

</div>

## Flujo de eventos

### Flujo principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
|:-:|-|
| 1 | `Usuario` selecciona una fila en `ACTIVIDADES_ABIERTO`. |
| 2 | El sistema abre `ACTIVIDAD_ABIERTO` mostrando sus atributos y acciones permitidas según rol y estado. |

## Notas de diseño y trazabilidad

- **Corrección `D-08` (`Revision01` sección `4.4`)**: se eliminó `seleccionarActividad()` de los auto-bucles de `ACTIVIDAD_ABIERTO`, actuando exclusivamente como entrada desde `ACTIVIDADES_ABIERTO`.

## Referencias

- [Diagrama de contexto de `Usuario`](../../01-actores-casos-uso/diagramaContextoUsuario.puml) — `ACTIVIDADES_ABIERTO --> ACTIVIDAD_ABIERTO : seleccionarActividad()`
- [Revision01](../../../../docs/sesiones/revision01.md) — decisión `D-08`, sección `4.4`

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
