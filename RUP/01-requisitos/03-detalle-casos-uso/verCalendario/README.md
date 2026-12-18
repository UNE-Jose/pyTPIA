<div align="right">

<sub>[Inicio](../../../../README.md) · [Estructura](../../../../ESTRUCTURA.md) · [RUP](../../../README.md) [ [Modelo del dominio](../../../00-modelo-del-dominio/README.md) · [Actores y casos de uso](../../01-actores-casos-uso/README.md) · [Priorización](../../02-priorizar-casos-uso/README.md) · [Detalle](../README.md) [ **`verCalendario()`** ] · [Prototipo navegable](../../04-prototipo-navegable/README.md) ] · [Documentación](../../../../docs/README.md)</sub>

</div>

# Planificador inteligente de planes > `verCalendario()`

<div align="center">

**[Información del caso de uso](#información-del-caso-de-uso)** &nbsp;·&nbsp; **[Flujo de eventos](#flujo-de-eventos)** &nbsp;·&nbsp; **[Notas de diseño](#notas-de-diseño-y-trazabilidad)** &nbsp;·&nbsp; **[Referencias](#referencias)**

</div>

Especificación y prototipado del caso de uso `verCalendario()` (lote `L1`, estado: `✅ completado`).

<div align="center">

| ![Especificación de `verCalendario()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/verCalendario/especificacion.svg) |
|-|
| <div align="right"><sup>Código fuente: [especificacion.puml](especificacion.puml)</sup></div> |

</div>

<div align="center">

| ![Wireframe de `verCalendario()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/verCalendario/wireframe.svg) |
|-|
| <div align="right"><sup>Código fuente: [wireframes.puml](wireframes.puml)</sup></div> |

</div>

## Información del caso de uso

<div align="center">

| Atributo | Valor |
|-|-|
| **Actor** | `Usuario` (heredado por `AdminGrupo`, `DuenoGrupo` y `Promotor`) |
| **Objetivo** | Visualizar la disponibilidad mensual/semanal, fechas ocupadas y planes registrados en el `Calendario` personal (`CALENDARIO_ABIERTO`) |
| **Tipo** | Primario, esencial |
| **Nivel** | Objetivo de usuario |

</div>

## Flujo de eventos

### Flujo principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
|:-:|-|
| 1 | `Usuario` solicita consultar su calendario desde `SESION_INICIADA` o `PLAN_ABIERTO`. |
| 2 | El sistema presenta la zona horaria, las fechas bloqueadas y los planes registrados en `Calendario`, habilitando `actualizarCalendario()` y `consultarPlan()`. |

## Notas de diseño y trazabilidad

- **Sin entidad `Día` (`D-06`, `Revision01`)**: toda la información temporal reside directamente en `Calendario` (`fechasOcupadas`, `zonaHoraria`) y en `fecha` / `horaInicio` / `horaFin` de `Plan`.

## Referencias

- [Diagrama de contexto de `Usuario`](../../01-actores-casos-uso/diagramaContextoUsuario.puml) — `SESION_INICIADA` / `PLAN_ABIERTO --> CALENDARIO_ABIERTO : verCalendario()`
- [`actoresCasosUsoTiempo.puml`](../../01-actores-casos-uso/actoresCasosUsoTiempo.puml) — bloque `Tiempo`
- [Priorización de casos de uso](../../02-priorizar-casos-uso/README.md) — clasificado en el lote `L1`
- [Revision01](../../../../docs/sesiones/revision01.md) — `RF-24`, `RN-11`, `D-06`

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
