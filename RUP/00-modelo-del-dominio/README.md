<div align="right">

<sub>[Inicio](../../README.md) · [Estructura](../../ESTRUCTURA.md) · [RUP](../README.md) [ **Modelo del dominio** · [Actores y casos de uso](../01-requisitos/01-actores-casos-uso/README.md) · [Priorización](../01-requisitos/02-priorizar-casos-uso/README.md) · [Detalle](../01-requisitos/03-detalle-casos-uso/README.md) ] · [Documentación](../../docs/README.md)</sub>

</div>

# Modelo del dominio

<div align="center">

**[Diagrama de clases](#diagrama-de-clases-v3)** &nbsp;·&nbsp; **[Diagrama de clases formal](#diagrama-de-clases-formal-v3)** &nbsp;·&nbsp; **[Bloques y entidades](#bloques-y-entidades)** &nbsp;·&nbsp; **[Estados de entidades](#diagramas-de-estados-de-entidades)** &nbsp;·&nbsp; **[Decisiones y evolución](#decisiones-y-evolución)**

</div>

Representación conceptual del dominio de **pyTPIA** (vocabulario común, entidades, atributos y relaciones), independiente de la implementación tecnológica o del algoritmo concreto de IA.

El modelo vigente (**v3**) actualiza la versión v2 con los cambios acordados en [`Revision01`](../../docs/sesiones/revision01.md) (eliminación de `Día`, incorporación de `promotor`, estacionalidad en `Actividad`, mínimo de asistentes en `Plan`, valoración contextualizada al `Plan` y estados `SIN PLANIFICAR` / cancelar / posponer), manteniendo dos diagramas con exactamente las mismas clases y relaciones: una vista conceptual sin atributos y otra formal con todos los atributos.

## Diagrama de clases (v3)

Solo las clases y sus relaciones, sin atributos.

<div align="center">

![Diagrama de clases v3](../../images/RUP/00-modelo-del-dominio/diagramaDeClases.svg)

<sub>Código fuente: [diagramaDeClases.puml](diagramaDeClases.puml)</sub>

</div>

## Diagrama de clases formal (v3)

Todas las clases con sus atributos.

<div align="center">

![Diagrama de clases formal v3](../../images/RUP/00-modelo-del-dominio/diagramaDeClasesFormal.svg)

<sub>Código fuente: [diagramaDeClasesFormal.puml](diagramaDeClasesFormal.puml)</sub>

</div>

## Bloques y entidades

El modelo **v3** organiza las entidades del sistema en **tres paquetes**:

| Bloque | Entidades | Qué modela |
|-|-|-|
| **Perfil y Tiempo** | `Usuario`, `Calendario` | Los miembros del sistema (`nombre`, `correo`, `ubicacionHabitual`, `presupuestoMaximo`, `preferencias`) y su calendario personal (`nombre`, `zonaHoraria`, `fechasOcupadas`), que registra directamente los planes y bloqueos de disponibilidad (`D-06`). |
| **Grupos y Planes** | `Grupo`, `Plan`, `Actividad` | Los grupos de amigos (con `codigoInvitacion`, visibilidad de longitud 0/1 y orden de prioridad entre criterios), los planes propuestos o recomendados (promovidos por uno o más `Usuario`, con `fecha`, `horaInicio`, `horaFin`, `tieneMinimoAsistentes`, `minimoAsistentes`) y las actividades concretas con su `estacionalidad`. |
| **Inteligencia y Valoración** | `Valoración`, `Recomendación` | Las preferencias previas y valoraciones posteriores de los miembros sobre planes o actividades (siempre ligadas al `Plan` donde se ejecutaron), así como el resultado explicable generado por el motor de IA (`puntuacionGlobal`, puntuaciones parciales, `fechaPropuesta` y `explicacion`). |

> [!NOTE]
> Las preferencias emitidas antes de la quedada alimentan la selección de propuestas (`Valoración.tipo = preferencia_previa`), mientras que las emitidas tras celebrar el plan (`Valoración.tipo = valoracion_posterior`) retroalimentan el aprendizaje de nuevas sugerencias de IA (`RN-03`, `RN-06`, `RN-10`).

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
| **`Plan`** | `PLAN PENDIENTE` (`PROPUESTO` · `RECOMENDADO` · `CONFIRMADO`) · `SIN PLANIFICAR` · `EN CURSO` · `REALIZADO` · `DESCARTADO` · `ARCHIVADO` |
| **`Actividad`** | `ACTIVIDAD ACTIVA` (`PROPUESTA` · `ASIGNADA`) · `REALIZADA` · `DESCARTADA` |

## Decisiones y evolución

### Decisiones clave reflejadas en el modelo

- **Conservación del núcleo de negocio e incorporación de `Valoración` y `Recomendación` (`D-01`, `D-02`)**: se mantienen `Usuario`, `Calendario`, `Grupo`, `Plan` y `Actividad` (normalizada en singular), junto con `Valoración` y `Recomendación` para el motor multicriterio explicable y el aprendizaje histórico.
- **Eliminación de `Día` y enlace directo `Calendario` ↔ `Plan` (`D-06`, `RF-24`, `RN-11`)**: tras la reunión con Masías y [`Revision01`](../../docs/sesiones/revision01.md), `Calendario` gestiona directamente `fechasOcupadas` y el registro de planes (`fecha`, `horaInicio`, `horaFin`).
- **Promotores, mínimo de asistentes y estacionalidad (`D-09`, `RF-22`, `RF-25`, `RF-27`)**: `Usuario` se relaciona con `Plan` como promotor/copromotor y asistente; `Plan` incluye si requiere `minimoAsistentes` (con alerta ante bajas por debajo del umbral, `RN-09`) y `Actividad` incorpora `estacionalidad` (`RN-12`).
- **Valoración de `Actividad` ligada al `Plan` (`D-10`, `RN-10`)**: las valoraciones posteriores recogen una nota global del `Plan` y la valoración individual de cada `Actividad` dentro de ese contexto concreto.
- **Ciclo de vida de `Plan` y `Actividad` (`RN-07`, `RN-08`)**: `eliminarPlan()` queda restringido a propuestas sin tracción o a `SIN PLANIFICAR` (nunca desde `CONFIRMADO`, `EN CURSO` ni `REALIZADO`); `cancelarPlan()` y `posponerPlan()` retiran el plan del calendario pasándolo a `SIN PLANIFICAR` para poder reutilizarlo o reprogramarlo; y `confirmarAsistencia()` se separa de la transición a `CONFIRMADO` (`confirmarPlan()`).

<details>
<summary><b>Historial de versiones y bocetos previos</b> (v1 → v3)</summary>
<br>

| Versión | Qué cambió | Evidencia |
|:-:|-|-|
| **v1** | Boceto inicial en papel/tableta con las 6 entidades base (`Usuario`, `Calendario`, `Día`, `Grupo`, `Plan`, `Actividades`) | [Ver boceto](../../images/pizarras/bocetoInicial.jpeg) |
| **v2** | Consolidación en PlantUML en 3 bloques: atributos formales desde `email.txt`, singularización de `Actividad`, incorporación de `Valoración` y `Recomendación` y estados de `Plan` y `Actividad` | [Propuesta inicial](../../docs/propuesta/README.md) |
| **v3** | Correcciones tras `Revision01`: eliminación de `Día` (`D-06`), figura de `promotor` (`D-09`), `estacionalidad` en `Actividad`, `minimoAsistentes`, valoración contextualizada al `Plan` (`D-10`), `confirmarAsistencia()`, `cancelarPlan()` y `posponerPlan()` | [Revision01](../../docs/sesiones/revision01.md) · [Clases](../../images/RUP/00-modelo-del-dominio/diagramaDeClases.svg) · [Formal](../../images/RUP/00-modelo-del-dominio/diagramaDeClasesFormal.svg) · [Fuente](diagramaDeClasesFormal.puml) |

</details>

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
