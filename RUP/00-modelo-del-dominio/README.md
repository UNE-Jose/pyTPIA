<div align="right">

<sub>[Inicio](../../README.md) · [Estructura](../../ESTRUCTURA.md) · [RUP](../README.md) [ **Modelo del dominio** · [Actores y casos de uso](../01-requisitos/01-actores-casos-uso/README.md) · [Priorización](../01-requisitos/02-priorizar-casos-uso/README.md) · [Detalle](../01-requisitos/03-detalle-casos-uso/README.md) ] · [Documentación](../../docs/README.md)</sub>

</div>

# Modelo del dominio

<div align="center">

**[Diagrama de clases](#diagrama-de-clases-v2)** &nbsp;·&nbsp; **[Diagrama de clases formal](#diagrama-de-clases-formal-v2)** &nbsp;·&nbsp; **[Bloques y entidades](#bloques-y-entidades)** &nbsp;·&nbsp; **[Estados de entidades](#diagramas-de-estados-de-entidades)** &nbsp;·&nbsp; **[Decisiones y evolución](#decisiones-y-evolución)**

</div>

Representación conceptual del dominio de **pyTPIA** (vocabulario común, entidades, atributos y relaciones), independiente de la implementación tecnológica o del algoritmo concreto de IA.

El modelo vigente (**v2**) formaliza el boceto inicial ([`bocetoInicial.jpeg`](../../images/pizarras/bocetoInicial.jpeg)) junto con los requisitos de [`email.txt`](../../docs/propuesta/email.txt), en dos diagramas con exactamente las mismas clases y relaciones: una vista conceptual sin atributos y otra formal con todos los atributos.

## Diagrama de clases (v2)

Solo las clases y sus relaciones, sin atributos.

<div align="center">

![Diagrama de clases v2](../../images/RUP/00-modelo-del-dominio/diagramaDeClases.svg)

<sub>Código fuente: [diagramaDeClases.puml](diagramaDeClases.puml)</sub>

</div>

## Diagrama de clases formal (v2)

Todas las clases con sus atributos.

<div align="center">

![Diagrama de clases formal v2](../../images/RUP/00-modelo-del-dominio/diagramaDeClasesFormal.svg)

<sub>Código fuente: [diagramaDeClasesFormal.puml](diagramaDeClasesFormal.puml)</sub>

</div>

## Bloques y entidades

El modelo **v2** organiza las entidades del sistema en **tres paquetes**:

| Bloque | Entidades | Qué modela |
|-|-|-|
| **Perfil y Tiempo** | `Usuario`, `Calendario`, `Día` | Los miembros del sistema (`nombre`, `correo`, `ubicacionHabitual`, `presupuestoMaximo`, `preferencias`), su calendario personal y cada día con sus franjas de disponibilidad horaria. |
| **Grupos y Planes** | `Grupo`, `Plan`, `Actividad` | Los grupos de amigos (con su orden de prioridad entre criterios), los planes propuestos o recomendados (`nombre`, `ubicacion`, `costeAproximado`, fecha y hora) y las actividades concretas que contiene cada plan. |
| **Inteligencia y Valoración** | `Valoración`, `Recomendación` | Las preferencias previas y valoraciones posteriores de los miembros sobre planes o actividades, así como el resultado explicable generado por el motor de IA (`puntuacionGlobal`, puntuaciones parciales y `explicacion`). |

> [!NOTE]
> Las preferencias emitidas antes de la quedada alimentan la selección de propuestas (`Valoración.tipo = preferencia_previa`), mientras que las emitidas tras celebrar el plan (`Valoración.tipo = valoracion_posterior`) retroalimentan el aprendizaje de nuevas sugerencias de IA (`RN-03`, `RN-06`).

## Diagramas de estados de entidades

Entidades del dominio cuyo ciclo de vida evoluciona desde la propuesta hasta su cierre y valoración:

<div align="center">

| Estados de `Plan` | Estados de `Actividad` |
|:-:|:-:|
| ![Diagrama de estados de Plan](../../images/RUP/00-modelo-del-dominio/estados-entidades/plan.svg) | ![Diagrama de estados de Actividad](../../images/RUP/00-modelo-del-dominio/estados-entidades/actividad.svg) |
| <sub>Código fuente: [estados-entidades/plan.puml](estados-entidades/plan.puml)</sub> | <sub>Código fuente: [estados-entidades/actividad.puml](estados-entidades/actividad.puml)</sub> |

</div>

| Entidad | Estados modelados |
|-|-|
| **`Plan`** | `PLAN PENDIENTE` (`PROPUESTO` · `RECOMENDADO` · `CONFIRMADO`) · `EN CURSO` · `REALIZADO` · `DESCARTADO` · `ARCHIVADO` |
| **`Actividad`** | `ACTIVIDAD ACTIVA` (`PROPUESTA` · `ASIGNADA`) · `REALIZADA` · `DESCARTADA` |

## Decisiones y evolución

### Decisiones clave reflejadas en el modelo

- **Conservación íntegra del núcleo del boceto v1**: se mantienen las 6 clases originales (`Usuario`, `Calendario`, `Día`, `Grupo`, `Plan`, `Actividad`) y todas sus relaciones (`Usuario -- Calendario : tiene`, `Calendario -- Día : tiene`, `Usuario -- Grupo : pertenece`, `Grupo -- Plan : tiene`, `Día -- Plan : contiene`, `Plan -- Actividad : contiene`).
- **Normalización de `Actividades` → `Actividad` (`D-02`)**: se adopta el nombre en singular siguiendo el estándar UML y los casos de uso del boceto (`crearActividad()`, `editarActividad()`).
- **Incorporación de `Valoración` y `Recomendación` (`D-01`)**: añade soporte explícito al análisis multicriterio (disponibilidad, distancia, precio, preferencias), la equidad grupal, la explicación de motivos y el aprendizaje histórico descritos en [`docs/propuesta/email.txt`](../../docs/propuesta/email.txt).
- **Disponibilidad modelada en `Día`**: cada miembro gestiona su disponibilidad de días y horarios a través de `Calendario` → `Día` (`horaInicioDisponible`, `horaFinDisponible`, `disponible`), mientras que `Plan` se ubica en un `Día` dentro del `Grupo`.
- **Ciclo de vida de `Plan` y `Actividad`**: `Plan` solo admite `eliminarPlan()` mientras está en `PLAN PENDIENTE` (`PROPUESTO`, `RECOMENDADO` o `CONFIRMADO`), nunca cuando está `EN CURSO` ni `REALIZADO`; los planes vencidos sin confirmar pasan a `DESCARTADO` y los planes cerrados o realizados se conservan como `ARCHIVADO` sin borrarse. En `Actividad`, la selección asigna la actividad al plan (`PROPUESTA` → `ASIGNADA`), manteniendo `editarActividad()` dentro de su estado actual.

<details>
<summary><b>Historial de versiones y bocetos previos</b> (v1 → v2)</summary>
<br>

| Versión | Qué cambió | Evidencia |
|:-:|-|-|
| **v1** | Boceto inicial en papel/tableta con las 6 entidades base (`Usuario`, `Calendario`, `Día`, `Grupo`, `Plan`, `Actividades`) | [Ver boceto](../../images/pizarras/bocetoInicial.jpeg) |
| **v2** | Consolidación en PlantUML en 3 bloques: atributos formales desde `email.txt`, singularización de `Actividad`, incorporación de `Valoración` y `Recomendación` y estados de `Plan` y `Actividad` | [Clases](../../images/RUP/00-modelo-del-dominio/diagramaDeClases.svg) · [Formal](../../images/RUP/00-modelo-del-dominio/diagramaDeClasesFormal.svg) · [Fuente](diagramaDeClasesFormal.puml) |

</details>

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
