<div align="right">

<sub>[Inicio](../../../../README.md) · [Estructura](../../../../ESTRUCTURA.md) · [RUP](../../../README.md) [ [Modelo del dominio](../../../00-modelo-del-dominio/README.md) · [Actores y casos de uso](../../01-actores-casos-uso/README.md) · [Priorización](../../02-priorizar-casos-uso/README.md) · [Detalle](../README.md) [ **`actualizarCalendario()`** ] · [Prototipo navegable](../../04-prototipo-navegable/README.md) ] · [Documentación](../../../../docs/README.md)</sub>

</div>

# Planificador inteligente de planes > `actualizarCalendario()`

<div align="center">

**[Información del caso de uso](#información-del-caso-de-uso)** &nbsp;·&nbsp; **[Flujo de eventos](#flujo-de-eventos)** &nbsp;·&nbsp; **[Notas de diseño](#notas-de-diseño-y-trazabilidad)** &nbsp;·&nbsp; **[Referencias](#referencias)**

</div>

Especificación y prototipado del caso de uso `actualizarCalendario()` (lote `L1`, estado: `✅ completado`).

<div align="center">

| ![Especificación de `actualizarCalendario()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/actualizarCalendario/especificacion.svg) |
|-|
| <div align="right"><sup>Código fuente: [especificacion.puml](especificacion.puml)</sup></div> |

</div>

<div align="center">

| ![Wireframe de `actualizarCalendario()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/actualizarCalendario/wireframe.svg) |
|-|
| <div align="right"><sup>Código fuente: [wireframes.puml](wireframes.puml)</sup></div> |

</div>

## Información del caso de uso

<div align="center">

| Atributo | Valor |
|-|-|
| **Actor** | `Usuario`, `Tiempo` |
| **Objetivo** | Marcar o liberar fechas ocupadas manualmente en `Calendario` y actualizar vencimientos automáticos por el paso del tiempo |
| **Tipo** | Primario, esencial |
| **Nivel** | Objetivo de usuario |

</div>

## Flujo de eventos

### Flujo principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
|:-:|-|
| 1 | `Usuario` solicita actualizar disponibilidad desde `CALENDARIO_ABIERTO` (o `Tiempo` actualiza fechas vencidas). |
| 2 | El sistema muestra el calendario y permite añadir/liberar fechas ocupadas o cambiar zona horaria. |
| 3 | `Usuario` introduce los ajustes y solicita guardar. |
| 4 | El sistema valida que no haya formato inválido ni conflicto sin resolver y actualiza `Calendario` (`RN-11`). |

### Flujos alternativos y excepciones

| Punto de desviación | Descripción y resolución del sistema |
|-|-|
| Paso 4 (Conflicto con plan confirmado) | Si el usuario intenta bloquear una fecha en la que ya tiene asistencia confirmada, el sistema avisa del conflicto antes de bloquear y retorna a `CALENDARIO_ABIERTO`. |
| Paso 1 (Evento de `Tiempo`) | Al cumplirse la fecha límite de planes pendientes sin confirmar, `Tiempo` actualiza el calendario liberando esa fecha y pasando el plan a `SIN PLANIFICAR`. |
| Paso 3 (Cancelación) | Si `Usuario` cancela, retorna a `CALENDARIO_ABIERTO` sin modificar `fechasOcupadas`. |

## Notas de diseño y trazabilidad

- **Regla `RN-11`**: cualquier fecha marcada en `Calendario.fechasOcupadas` excluye al usuario de recomendaciones automáticas en ese día (`RF-24`).
- **Coherencia con estados de `Plan`**: el vencimiento automático de fecha pasa planes en `PLAN PENDIENTE` a `SIN PLANIFICAR` retirándolos del calendario.

## Referencias

- [Diagrama de contexto de `Usuario`](../../01-actores-casos-uso/diagramaContextoUsuario.puml) — `CALENDARIO_ABIERTO --> CALENDARIO_ABIERTO : actualizarCalendario()`
- [`actoresCasosUsoTiempo.puml`](../../01-actores-casos-uso/actoresCasosUsoTiempo.puml) — actores `Usuario` y `Tiempo`
- [Estados de `Plan`](../../../00-modelo-del-dominio/estados-entidades/plan.puml) — liberación del calendario al vencer
- [Revision01](../../../../docs/sesiones/revision01.md) — `RF-24`, `RN-11`

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
