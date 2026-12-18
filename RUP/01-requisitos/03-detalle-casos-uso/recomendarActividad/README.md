<div align="right">

<sub>[Inicio](../../../../README.md) · [Estructura](../../../../ESTRUCTURA.md) · [RUP](../../../README.md) [ [Modelo del dominio](../../../00-modelo-del-dominio/README.md) · [Actores y casos de uso](../../01-actores-casos-uso/README.md) · [Priorización](../../02-priorizar-casos-uso/README.md) · [Detalle](../README.md) [ **`recomendarActividad()`** ] · [Prototipo navegable](../../04-prototipo-navegable/README.md) ] · [Documentación](../../../../docs/README.md)</sub>

</div>

# Planificador inteligente de planes > `recomendarActividad()`

<div align="center">

**[Información del caso de uso](#información-del-caso-de-uso)** &nbsp;·&nbsp; **[Flujo de eventos](#flujo-de-eventos)** &nbsp;·&nbsp; **[Notas de diseño](#notas-de-diseño-y-trazabilidad)** &nbsp;·&nbsp; **[Referencias](#referencias)**

</div>

Especificación y prototipado del caso de uso `recomendarActividad()` (lote `L3`, estado: `✅ completado`).

<div align="center">

| ![Especificación de `recomendarActividad()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/recomendarActividad/especificacion.svg) |
|-|
| <div align="right"><sup>Código fuente: [especificacion.puml](especificacion.puml)</sup></div> |

</div>

<div align="center">

| ![Wireframe de `recomendarActividad()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/recomendarActividad/wireframe.svg) |
|-|
| <div align="right"><sup>Código fuente: [wireframes.puml](wireframes.puml)</sup></div> |

</div>

## Información del caso de uso

<div align="center">

| Atributo | Valor |
|-|-|
| **Actor** | `Promotor` (exclusivo) |
| **Objetivo** | Solicitar al motor de IA sugerencias de nuevas `Actividades` (`origen = ia`) acordes a valoraciones históricas, perfil y estacionalidad (`RF-17`, `RF-25`, `RN-10`) |
| **Tipo** | Primario, esencial |
| **Nivel** | Objetivo de usuario |

</div>

## Flujo de eventos

### Flujo principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
|:-:|-|
| 1 | `Promotor` solicita recomendar una actividad por IA desde `PLAN_ABIERTO` o `ACTIVIDADES_ABIERTO`. |
| 2 | El sistema evalúa gustos del grupo, historial de `valorarActividad()` (`RN-10`), presupuesto restante y estacionalidad (`RF-25`). |
| 3 | `Promotor` selecciona una sugerencia; el sistema crea la `Actividad` (`origen = ia`, `estado = propuesta`) y la abre en `ACTIVIDAD_ABIERTO`. |

### Flujos alternativos y excepciones

| Punto de desviación | Descripción y resolución del sistema |
|-|-|
| Paso 3 (Plan cerrado o sin candidatos) | Presenta aviso informativo y retorna sin crear actividad. |
| Paso 2 (Cancelación) | Retorna sin añadir sugerencias. |

## Notas de diseño y trazabilidad

- **IA contextualizada (`RF-17`, `RF-25`, `RN-10`)**: evita proponer actividades fuera de temporada (p. ej. playa en invierno) y aprovecha el desglose histórico por actividad.

## Referencias

- [Diagrama de contexto de `Promotor`](../../01-actores-casos-uso/diagramaContextoPromotor.puml) — `recomendarActividad()`
- [Estados de `Actividad`](../../../00-modelo-del-dominio/estados-entidades/actividad.puml) — `[*] --> Propuesta : propuesta o sugerencia IA`
- [Revision01](../../../../docs/sesiones/revision01.md) — `RF-17`, `RF-25`, `RN-10`

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
