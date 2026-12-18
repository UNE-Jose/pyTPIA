<div align="right">

<sub>[Inicio](../../../../README.md) · [Estructura](../../../../ESTRUCTURA.md) · [RUP](../../../README.md) [ [Modelo del dominio](../../../00-modelo-del-dominio/README.md) · [Actores y casos de uso](../../01-actores-casos-uso/README.md) · [Priorización](../../02-priorizar-casos-uso/README.md) · [Detalle](../README.md) [ **`recomendarPlan()`** ] · [Prototipo navegable](../../04-prototipo-navegable/README.md) ] · [Documentación](../../../../docs/README.md)</sub>

</div>

# Planificador inteligente de planes > `recomendarPlan()`

<div align="center">

**[Información del caso de uso](#información-del-caso-de-uso)** &nbsp;·&nbsp; **[Flujo de eventos](#flujo-de-eventos)** &nbsp;·&nbsp; **[Notas de diseño](#notas-de-diseño-y-trazabilidad)** &nbsp;·&nbsp; **[Referencias](#referencias)**

</div>

Especificación y prototipado del caso de uso `recomendarPlan()` (lote `L0`, estado: `✅ completado`).

<div align="center">

| ![Especificación de `recomendarPlan()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/recomendarPlan/especificacion.svg) |
|-|
| <div align="right"><sup>Código fuente: [especificacion.puml](especificacion.puml)</sup></div> |

</div>

<div align="center">

| Recomendación IA explicada | Sin fechas compatibles |
|:-:|:-:|
| ![Wireframe `Recomendación IA explicada` de `recomendarPlan()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/recomendarPlan/wireframe.svg) | ![Wireframe `Sin fechas compatibles` de `recomendarPlan()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/recomendarPlan/wireframe-sin-compatibilidad.svg) |
| <div align="right"><sup>Código fuente: [wireframes.puml](wireframes.puml)</sup></div> |

</div>

## Información del caso de uso

<div align="center">

| Atributo | Valor |
|-|-|
| **Actor** | `Promotor`, `Tiempo` |
| **Objetivo** | Evaluar las propuestas del `Grupo` (o generar un `nuevo_plan`) con el motor multicriterio IA explicable (`RNF-01`, `RN-01`) o promover manualmente un plan con sus actividades a `RECOMENDADO` |
| **Tipo** | Primario, esencial |
| **Nivel** | Objetivo de usuario |

</div>

## Flujo de eventos

### Flujo principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
|:-:|-|
| 1 | `Promotor` solicita recomendar desde `GRUPO_ABIERTO` o `PLAN_ABIERTO` (o `Tiempo` dispara la evaluación periódica, `RF-18`). |
| 2 | El sistema analiza `Usuario`, `Calendario` (`RN-11`), `Valoración` (`RN-06`) y estacionalidad (`RF-25`) aplicando `Grupo.ordenPrioridad` con peso idéntico por miembro (`RN-01`), o registra la recomendación manual del promotor. |
| 3 | El sistema genera `Recomendacion` con puntuaciones y explicación legible (`RNF-01`), pasa el `Plan` a `RECOMENDADO` y abre `PLAN_ABIERTO`. |

### Flujos alternativos y excepciones

| Punto de desviación | Descripción y resolución del sistema |
|-|-|
| Paso 3 (Sin coincidencia horaria o presupuestaria) | Presenta explicación del bloqueo y retorna sin recomendar. |

## Notas de diseño y trazabilidad

- **IA explicable y equitativa**: implementa `RF-10`, `RF-11`, `RF-12`, `RF-13`, `RF-17`, `RNF-01`, `RNF-02`, `RN-01`, `RN-02` y `D-05`.
- **Recomendación manual del promotor**: alineada con `estados-entidades/plan.puml` (`Propuesto --> Recomendado : recomendación IA o manual del promotor`).

## Referencias

- [Diagrama de contexto de `Promotor`](../../01-actores-casos-uso/diagramaContextoPromotor.puml) — `GRUPO_ABIERTO` / `PLAN_ABIERTO --> PLAN_ABIERTO : recomendarPlan()`
- [Estados de `Plan`](../../../00-modelo-del-dominio/estados-entidades/plan.puml) — paso a `RECOMENDADO`
- [Modelo del dominio](../../../00-modelo-del-dominio/diagramaDeClasesFormal.puml) — clase `Recomendación`

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
