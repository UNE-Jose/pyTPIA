<div align="right">

<sub>[Inicio](../../../../README.md) · [Estructura](../../../../ESTRUCTURA.md) · [RUP](../../../README.md) [ [Modelo del dominio](../../../00-modelo-del-dominio/README.md) · [Actores y casos de uso](../../01-actores-casos-uso/README.md) · [Priorización](../../02-priorizar-casos-uso/README.md) · [Detalle](../README.md) [ **`valorarPlan()`** ] · [Prototipo navegable](../../04-prototipo-navegable/README.md) ] · [Documentación](../../../../docs/README.md)</sub>

</div>

# Planificador inteligente de planes > `valorarPlan()`

<div align="center">

**[Información del caso de uso](#información-del-caso-de-uso)** &nbsp;·&nbsp; **[Flujo de eventos](#flujo-de-eventos)** &nbsp;·&nbsp; **[Notas de diseño](#notas-de-diseño-y-trazabilidad)** &nbsp;·&nbsp; **[Referencias](#referencias)**

</div>

Especificación y prototipado del caso de uso `valorarPlan()` (lote `L2`, estado: `✅ completado`).

<div align="center">

| ![Especificación de `valorarPlan()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/valorarPlan/especificacion.svg) |
|-|
| <div align="right"><sup>Código fuente: [especificacion.puml](especificacion.puml)</sup></div> |

</div>

<div align="center">

| ![Wireframe de `valorarPlan()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/valorarPlan/wireframe.svg) |
|-|
| <div align="right"><sup>Código fuente: [wireframes.puml](wireframes.puml)</sup></div> |

</div>

## Información del caso de uso

<div align="center">

| Atributo | Valor |
|-|-|
| **Actor** | `Usuario` (heredado por `AdminGrupo`, `DuenoGrupo` y `Promotor`) |
| **Objetivo** | Emitir la `Valoración` posterior (`tipo = valoracion_posterior`) sobre un `Plan` en estado `REALIZADO` para entrenar la IA (`RF-15`, `RF-16`, `RN-03`) |
| **Tipo** | Primario, esencial |
| **Nivel** | Objetivo de usuario |

</div>

## Flujo de eventos

### Flujo principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
|:-:|-|
| 1 | `Usuario` solicita valorar el plan desde `PLAN_ABIERTO` (habitualmente tras recibir la notificación de `finalizarPlan()`, `RF-23`). |
| 2 | El sistema verifica que el plan esté en estado `REALIZADO` y que el usuario haya asistido (`RN-03`), permitiendo introducir puntuación global y comentario. |
| 3 | `Usuario` guarda su `Valoracion` (`tipo = valoracion_posterior`), realimentando el historial del grupo (`RF-16`). |

### Flujos alternativos y excepciones

| Punto de desviación | Descripción y resolución del sistema |
|-|-|
| Paso 2 (Plan no realizado `RN-03`) | Bloquea el formulario hasta que el plan alcance `REALIZADO`. |
| Paso 3 (Cancelación) | Retorna a `PLAN_ABIERTO` sin registrar valoración. |

## Notas de diseño y trazabilidad

- **Separación global vs actividad (`RN-10`, `Revision01` sección `4.7`)**: `valorarPlan()` recoge el resultado global mientras `valorarActividad()` evalúa cada componente dentro del mismo plan.

## Referencias

- [Diagrama de contexto de `Usuario`](../../01-actores-casos-uso/diagramaContextoUsuario.puml) — `PLAN_ABIERTO --> PLAN_ABIERTO : valorarPlan()`
- [Estados de `Plan`](../../../00-modelo-del-dominio/estados-entidades/plan.puml) — bucle en `Realizado`
- [Revision01](../../../../docs/sesiones/revision01.md) — `RF-15`, `RF-23`, `RN-03`, `RN-10`

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
