<div align="right">

<sub>[Inicio](../../../../README.md) · [Estructura](../../../../ESTRUCTURA.md) · [RUP](../../../README.md) [ [Modelo del dominio](../../../00-modelo-del-dominio/README.md) · [Actores y casos de uso](../../01-actores-casos-uso/README.md) · [Priorización](../../02-priorizar-casos-uso/README.md) · [Detalle](../README.md) [ **`consultarPlanes()`** ] · [Prototipo navegable](../../04-prototipo-navegable/README.md) ] · [Documentación](../../../../docs/README.md)</sub>

</div>

# Planificador inteligente de planes > `consultarPlanes()`

<div align="center">

**[Información del caso de uso](#información-del-caso-de-uso)** &nbsp;·&nbsp; **[Flujo de eventos](#flujo-de-eventos)** &nbsp;·&nbsp; **[Notas de diseño](#notas-de-diseño-y-trazabilidad)** &nbsp;·&nbsp; **[Referencias](#referencias)**

</div>

Especificación y prototipado del caso de uso `consultarPlanes()` (lote `L1`, estado: `✅ completado`).

<div align="center">

| ![Especificación de `consultarPlanes()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/consultarPlanes/especificacion.svg) |
|-|
| <div align="right"><sup>Código fuente: [especificacion.puml](especificacion.puml)</sup></div> |

</div>

<div align="center">

| ![Wireframe de `consultarPlanes()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/consultarPlanes/wireframe.svg) |
|-|
| <div align="right"><sup>Código fuente: [wireframes.puml](wireframes.puml)</sup></div> |

</div>

## Información del caso de uso

<div align="center">

| Atributo | Valor |
|-|-|
| **Actor** | `Usuario` (heredado por `AdminGrupo`, `DuenoGrupo` y `Promotor`) |
| **Objetivo** | Presentar el listado pasivo de planes personales (en `SESION_INICIADA`) o del grupo (en `GRUPO_ABIERTO`) permitiendo abrir uno con `consultarPlan()` (`RF-21`, `D-07`) |
| **Tipo** | Secundario, esencial |
| **Nivel** | Subfunción |

</div>

## Flujo de eventos

### Flujo principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
|:-:|-|
| 1 | Al abrir `SESION_INICIADA` (`abrirInicio()`) o `GRUPO_ABIERTO` (`verGrupo()`), el sistema renderiza automáticamente el listado de planes correspondiente. |
| 2 | El sistema muestra nombre, fecha, franja, origen (`miembro`/`ia`) y estado, permitiendo entrar al detalle con `consultarPlan()`. |

## Notas de diseño y trazabilidad

- **Sin pantalla propia ni bucle en contexto (`D-07`)**: según `Revision01` sección `4.2`, los diagramas de contexto omiten `consultarPlanes()` como bucle porque el sistema lo presenta automáticamente al entrar.

## Referencias

- [`actoresCasosUsoPlanes.puml`](../../01-actores-casos-uso/actoresCasosUsoPlanes.puml) — bloque `Planes`
- [Revision01](../../../../docs/sesiones/revision01.md) — `RF-21`, `D-07`, sección `4.2`

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
