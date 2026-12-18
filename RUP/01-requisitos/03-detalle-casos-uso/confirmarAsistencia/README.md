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
| **Objetivo** | Confirmar de forma explícita la asistencia individual al `Plan` (`RF-26`), diferenciada del cambio de estado global `confirmarPlan()` |
| **Tipo** | Primario, esencial |
| **Nivel** | Objetivo de usuario |

</div>

## Flujo de eventos

### Flujo principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
|:-:|-|
| 1 | `Usuario` solicita confirmar su asistencia desde `PLAN_ABIERTO`. |
| 2 | El sistema verifica el estado pendiente y disponibilidad en `Calendario`, marca al usuario como confirmado y evalúa el umbral de `RN-07`. |

### Flujos alternativos y excepciones

| Punto de desviación | Descripción y resolución del sistema |
|-|-|
| Paso 2 (Estado no pendiente o fecha ocupada) | Presenta mensaje de bloqueo y mantiene `PLAN_ABIERTO`. |

## Notas de diseño y trazabilidad

- **Desdoblamiento acordado en `Revision01` (`RF-26`)**: separa la acción personal del asistente (`confirmarAsistencia()`) de la confirmación global del plan (`confirmarPlan()`).

## Referencias

- [Diagrama de contexto de `Usuario`](../../01-actores-casos-uso/diagramaContextoUsuario.puml) — `PLAN_ABIERTO --> PLAN_ABIERTO : confirmarAsistencia()`
- [Estados de `Plan`](../../../00-modelo-del-dominio/estados-entidades/plan.puml) — confirmación de asistencia
- [Revision01](../../../../docs/sesiones/revision01.md) — `RF-26`, `RN-07`, sección `4.6`

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
