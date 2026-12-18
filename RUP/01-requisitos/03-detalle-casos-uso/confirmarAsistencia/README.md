<div align="right">

<sub>[Inicio](../../../../README.md) · [Estructura](../../../../ESTRUCTURA.md) · [RUP](../../../README.md) [ [Modelo del dominio](../../../00-modelo-del-dominio/README.md) · [Actores y casos de uso](../../01-actores-casos-uso/README.md) · [Priorización](../../02-priorizar-casos-uso/README.md) · [Detalle](../README.md) [ **`confirmarAsistencia()`** ] · [Prototipo navegable](../../04-prototipo-navegable/README.md) ] · [Documentación](../../../../docs/README.md)</sub>

</div>

# Planificador inteligente de planes > `confirmarAsistencia()`

<div align="center">

**[Información del caso de uso](#información-del-caso-de-uso)** &nbsp;·&nbsp; **[Flujo de eventos](#flujo-de-eventos)** &nbsp;·&nbsp; **[Notas de diseño](#notas-de-diseño-y-trazabilidad)** &nbsp;·&nbsp; **[Referencias](#referencias)**

</div>

Especificación y prototipado del caso de uso `confirmarAsistencia()` (lote `L2`, estado: `✅ completado`).

<div align="center">

| ![Especificación de `confirmarAsistencia()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/confirmarAsistencia/especificacion.svg) |
|-|
| <div align="right"><sup>Código fuente: [especificacion.puml](especificacion.puml)</sup></div> |

</div>

<div align="center">

| ![Wireframe de `confirmarAsistencia()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/confirmarAsistencia/wireframe.svg) |
|-|
| <div align="right"><sup>Código fuente: [wireframes.puml](wireframes.puml)</sup></div> |

</div>

## Información del caso de uso

<div align="center">

| Atributo | Valor |
|-|-|
| **Actor** | `Usuario` (heredado por `AdminGrupo`, `DuenoGrupo` y `Promotor`) |
| **Objetivo** | Confirmar explícitamente la asistencia individual al `Plan` en estado pendiente, validando disponibilidad en `Calendario` (`RN-11`), registrando el plan y evaluando `minimoAsistentes` (`RF-26`, `RN-07`) frente al cambio de estado global `confirmarPlan()` |
| **Tipo** | Primario, esencial |
| **Nivel** | Objetivo de usuario |

</div>

## Flujo de eventos

### Flujo principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
|:-:|-|
| 1 | `Usuario` solicita confirmar su asistencia desde `PLAN_ABIERTO`. |
| 2 | El sistema verifica que el plan sigue pendiente, que el usuario no la confirmó previamente y que la fecha está libre en su `Calendario` (`RN-11`), registra al asistente en el `Plan` y en `Calendario`, y evalúa el umbral de `RN-07`. |

### Flujos alternativos y excepciones

| Punto de desviación | Descripción y resolución del sistema |
|:-:|-|
| Paso 2 (Fecha ocupada `RN-11`, estado no pendiente o ya confirmado) | Presenta mensaje de bloqueo de disponibilidad o estado y mantiene `PLAN_ABIERTO`. |

## Notas de diseño y trazabilidad

- **Unificación en `confirmarAsistencia()` (`RF-26`)**: consolida en una sola acción la incorporación del usuario como asistente y la confirmación personal frente al cambio de estado global del plan (`confirmarPlan()`), evitando dos pasos redundantes para el usuario y actualizando directamente `Calendario` (`RN-11`) y el recuento de `minimoAsistentes` (`RN-07`).

## Referencias

- [Diagrama de contexto de `Usuario`](../../01-actores-casos-uso/diagramaContextoUsuario.puml) — `PLAN_ABIERTO --> PLAN_ABIERTO : confirmarAsistencia()`
- [Estados de `Plan`](../../../00-modelo-del-dominio/estados-entidades/plan.puml) — confirmación de asistencia
- [Revision01](../../../../docs/sesiones/revision01.md) — `RF-26`, `RN-07`, `RN-11`, sección `4.6`

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
