<div align="right">

<sub>[Inicio](../../../../README.md) · [Estructura](../../../../ESTRUCTURA.md) · [RUP](../../../README.md) [ [Modelo del dominio](../../../00-modelo-del-dominio/README.md) · [Actores y casos de uso](../../01-actores-casos-uso/README.md) · [Priorización](../../02-priorizar-casos-uso/README.md) · [Detalle](../README.md) [ **`indicarPreferenciaPlan()`** ] · [Prototipo navegable](../../04-prototipo-navegable/README.md) ] · [Documentación](../../../../docs/README.md)</sub>

</div>

# Planificador inteligente de planes > `indicarPreferenciaPlan()`

<div align="center">

**[Información del caso de uso](#información-del-caso-de-uso)** &nbsp;·&nbsp; **[Flujo de eventos](#flujo-de-eventos)** &nbsp;·&nbsp; **[Notas de diseño](#notas-de-diseño-y-trazabilidad)** &nbsp;·&nbsp; **[Referencias](#referencias)**

</div>

Especificación y prototipado del caso de uso `indicarPreferenciaPlan()` (lote `L2`, estado: `✅ completado`).

<div align="center">

| ![Especificación de `indicarPreferenciaPlan()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/indicarPreferenciaPlan/especificacion.svg) |
|-|
| <div align="right"><sup>Código fuente: [especificacion.puml](especificacion.puml)</sup></div> |

</div>

<div align="center">

| ![Wireframe de `indicarPreferenciaPlan()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/indicarPreferenciaPlan/wireframe.svg) |
|-|
| <div align="right"><sup>Código fuente: [wireframes.puml](wireframes.puml)</sup></div> |

</div>

## Información del caso de uso

<div align="center">

| Atributo | Valor |
|-|-|
| **Actor** | `Usuario` (heredado por `AdminGrupo`, `DuenoGrupo` y `Promotor`) |
| **Objetivo** | Registrar la `Valoración` de tipo `preferencia_previa` (`puntuacion` y `comentario`) sobre un `Plan` propuesto para orientar a la IA (`RF-09`) |
| **Tipo** | Primario, esencial |
| **Nivel** | Objetivo de usuario |

</div>

## Flujo de eventos

### Flujo principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
|:-:|-|
| 1 | `Usuario` solicita indicar preferencia previa desde `PLAN_ABIERTO`. |
| 2 | El sistema permite introducir puntuación previa (`1..5`) y comentario. |
| 3 | `Usuario` introduce su preferencia y guarda. |
| 4 | El sistema valida que el plan esté pendiente y registra `Valoracion` (`tipo = preferencia_previa`). |

### Flujos alternativos y excepciones

| Punto de desviación | Descripción y resolución del sistema |
|-|-|
| Paso 4 (Puntuación inválida o plan ya realizado) | Muestra aviso y retorna a `PLAN_ABIERTO` sin cambios. |
| Paso 3 (Cancelación) | Vuelve a `PLAN_ABIERTO` sin guardar. |

## Notas de diseño y trazabilidad

- **Diferencia respecto a `valorarPlan()`**: `preferencia_previa` se emite *antes* de realizar el plan para orientar la selección de IA (`RF-09`), sin requerir estado `REALIZADO` (`RN-03`).

## Referencias

- [Diagrama de contexto de `Usuario`](../../01-actores-casos-uso/diagramaContextoUsuario.puml) — `PLAN_ABIERTO --> PLAN_ABIERTO : indicarPreferenciaPlan()`
- [Modelo del dominio](../../../00-modelo-del-dominio/diagramaDeClasesFormal.puml) — `Valoración` (`tipo: preferencia_previa`)
- [Propuesta inicial](../../../../docs/propuesta/README.md) — `RF-09`

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
