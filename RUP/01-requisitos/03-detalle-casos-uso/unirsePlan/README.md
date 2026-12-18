<div align="right">

<sub>[Inicio](../../../../README.md) · [Estructura](../../../../ESTRUCTURA.md) · [RUP](../../../README.md) [ [Modelo del dominio](../../../00-modelo-del-dominio/README.md) · [Actores y casos de uso](../../01-actores-casos-uso/README.md) · [Priorización](../../02-priorizar-casos-uso/README.md) · [Detalle](../README.md) [ **`unirsePlan()`** ] · [Prototipo navegable](../../04-prototipo-navegable/README.md) ] · [Documentación](../../../../docs/README.md)</sub>

</div>

# Planificador inteligente de planes > `unirsePlan()`

<div align="center">

**[Información del caso de uso](#información-del-caso-de-uso)** &nbsp;·&nbsp; **[Flujo de eventos](#flujo-de-eventos)** &nbsp;·&nbsp; **[Notas de diseño](#notas-de-diseño-y-trazabilidad)** &nbsp;·&nbsp; **[Referencias](#referencias)**

</div>

Especificación y prototipado del caso de uso `unirsePlan()` (lote `L2`, estado: `✅ completado`).

<div align="center">

| ![Especificación de `unirsePlan()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/unirsePlan/especificacion.svg) |
|-|
| <div align="right"><sup>Código fuente: [especificacion.puml](especificacion.puml)</sup></div> |

</div>

<div align="center">

| ![Wireframe de `unirsePlan()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/unirsePlan/wireframe.svg) |
|-|
| <div align="right"><sup>Código fuente: [wireframes.puml](wireframes.puml)</sup></div> |

</div>

## Información del caso de uso

<div align="center">

| Atributo | Valor |
|-|-|
| **Actor** | `Usuario` (heredado por `AdminGrupo`, `DuenoGrupo` y `Promotor`) |
| **Objetivo** | Adherirse a un `Plan` pendiente siempre que el usuario pertenezca al grupo y no tenga la fecha ocupada en su `Calendario` (`RN-11`) |
| **Tipo** | Primario, esencial |
| **Nivel** | Objetivo de usuario |

</div>

## Flujo de eventos

### Flujo principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
|:-:|-|
| 1 | `Usuario` solicita unirse desde `PLAN_ABIERTO`. |
| 2 | El sistema valida estado pendiente y disponibilidad libre en `Calendario` (`RN-11`), registra al usuario como asistente y actualiza su calendario. |

### Flujos alternativos y excepciones

| Punto de desviación | Descripción y resolución del sistema |
|-|-|
| Paso 2 (Fecha ocupada `RN-11` o plan cerrado) | Bloquea la inscripción informando del conflicto horario o estado del plan y mantiene `PLAN_ABIERTO`. |

## Notas de diseño y trazabilidad

- **Regla `RN-11`**: una fecha bloqueada en `Calendario` impide automáticamente la adhesión al plan.

## Referencias

- [Diagrama de contexto de `Usuario`](../../01-actores-casos-uso/diagramaContextoUsuario.puml) — `PLAN_ABIERTO --> PLAN_ABIERTO : unirsePlan()`
- [Revision01](../../../../docs/sesiones/revision01.md) — regla `RN-11`

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
