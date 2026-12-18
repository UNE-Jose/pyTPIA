<div align="right">

<sub>[Inicio](../../../../README.md) · [Estructura](../../../../ESTRUCTURA.md) · [RUP](../../../README.md) [ [Modelo del dominio](../../../00-modelo-del-dominio/README.md) · [Actores y casos de uso](../../01-actores-casos-uso/README.md) · [Priorización](../../02-priorizar-casos-uso/README.md) · [Detalle](../README.md) [ **`salirsePlan()`** ] · [Prototipo navegable](../../04-prototipo-navegable/README.md) ] · [Documentación](../../../../docs/README.md)</sub>

</div>

# Planificador inteligente de planes > `salirsePlan()`

<div align="center">

**[Información del caso de uso](#información-del-caso-de-uso)** &nbsp;·&nbsp; **[Flujo de eventos](#flujo-de-eventos)** &nbsp;·&nbsp; **[Notas de diseño](#notas-de-diseño-y-trazabilidad)** &nbsp;·&nbsp; **[Referencias](#referencias)**

</div>

Especificación y prototipado del caso de uso `salirsePlan()` (lote `L2`, estado: `✅ completado`).

<div align="center">

| ![Especificación de `salirsePlan()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/salirsePlan/especificacion.svg) |
|-|
| <div align="right"><sup>Código fuente: [especificacion.puml](especificacion.puml)</sup></div> |

</div>

<div align="center">

| ![Wireframe de `salirsePlan()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/salirsePlan/wireframe.svg) |
|-|
| <div align="right"><sup>Código fuente: [wireframes.puml](wireframes.puml)</sup></div> |

</div>

## Información del caso de uso

<div align="center">

| Atributo | Valor |
|-|-|
| **Actor** | `Usuario` (heredado por `AdminGrupo`, `DuenoGrupo` y `Promotor`) |
| **Objetivo** | Darse de baja de un `Plan` liberando su `Calendario` y disparando alarma de mínimo si incumple `RN-09` (`RF-29`) |
| **Tipo** | Primario, esencial |
| **Nivel** | Objetivo de usuario |

</div>

## Flujo de eventos

### Flujo principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
|:-:|-|
| 1 | `Usuario` solicita salirse del plan desde `PLAN_ABIERTO`. |
| 2 | El sistema verifica que el plan siga editable y solicita confirmación advirtiendo si afecta al mínimo. |
| 3 | `Usuario` confirma la baja; el sistema lo retira del plan, libera `Calendario` y dispara alarma `RF-29` si cae bajo `minimoAsistentes`. |

### Flujos alternativos y excepciones

| Punto de desviación | Descripción y resolución del sistema |
|-|-|
| Paso 2 (Plan `EN CURSO` o `REALIZADO`) | Impide darse de baja de un plan ya en marcha o finalizado. |
| Paso 3 (Cancelación) | Mantiene la inscripción y retorna a `PLAN_ABIERTO`. |

## Notas de diseño y trazabilidad

- **Alarma por mínimo (`RF-29`, `RN-09`)**: sigue el ejemplo de `Revision01` sección `4.6` (*Escape Room* de 4 personas vs salida sin mínimo).

## Referencias

- [Diagrama de contexto de `Usuario`](../../01-actores-casos-uso/diagramaContextoUsuario.puml) — `PLAN_ABIERTO --> PLAN_ABIERTO : salirsePlan()`
- [Estados de `Plan`](../../../00-modelo-del-dominio/estados-entidades/plan.puml) — baja y aviso de mínimo
- [Revision01](../../../../docs/sesiones/revision01.md) — `RF-29`, `RN-09`

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
