<div align="right">

<sub>[Inicio](../../README.md) · [Estructura](../../ESTRUCTURA.md) · [RUP](../README.md) [ **Modelo del dominio** · [Actores y casos de uso](../01-requisitos/01-actores-casos-uso/README.md) · [Priorización](../01-requisitos/02-priorizar-casos-uso/README.md) · [Detalle](../01-requisitos/03-detalle-casos-uso/README.md) · [Prototipo navegable](../01-requisitos/04-prototipo-navegable/README.md) ] · [Documentación](../../docs/README.md)</sub>

</div>

# Modelo del dominio

<div align="center">

**[Diagrama de clases](#diagrama-de-clases-v3)** &nbsp;·&nbsp; **[Diagrama de clases formal](#diagrama-de-clases-formal-v3)** &nbsp;·&nbsp; **[Bloques y entidades](#bloques-y-entidades)** &nbsp;·&nbsp; **[Estados de entidades](#diagramas-de-estados-de-entidades)** &nbsp;·&nbsp; **[Diagrama de objetos](#diagrama-de-objetos)** &nbsp;·&nbsp; **[Decisiones y evolución](#decisiones-y-evolución)**

</div>

Representación conceptual del dominio de **pyTPIA** (vocabulario común, entidades, atributos y relaciones), independiente de la implementación tecnológica o del algoritmo concreto de IA.

El modelo vigente (**v3**) actualiza la versión v2 con los cambios acordados en [`Revision01`](../../docs/sesiones/revision01.md) (eliminación de `Día`, incorporación de `promotor`, estacionalidad en `Actividad`, mínimo de asistentes en `Plan`, valoración contextualizada al `Plan` y estados `SIN PLANIFICAR` / cancelar / posponer), manteniendo dos diagramas de clases equivalentes (conceptual sin atributos y formal con atributos), las máquinas de estados de `Plan` y `Actividad`, y un [diagrama de objetos](#diagrama-de-objetos) ilustrativo sobre un plan real del equipo.

## Diagrama de clases (v3)

Solo las clases y sus relaciones, sin atributos ni multiplicidades.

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
| **Grupos y Planes** | `Grupo`, `Plan`, `Actividad` | Los grupos de amigos (`nombre`, `descripcion`, `codigoInvitacion`, `ordenPrioridad`), vinculados bidireccionalmente con `Usuario` mediante pertenencia (`pertenece >`: `1..*` miembros por `0..*` grupos) y gestión (`administra >`: `1` dueño y `0..*` administradores del grupo), los planes del grupo (asociados por separado a `Usuario` mediante `promueve >` —`1..*` si `origen = miembro`, `0..*` si `origen = ia`— y `asiste >`, con `fecha`, `horaInicio`, `horaFin`, `tieneMinimoAsistentes`, `minimoAsistentes`, `origen` y `estado`) y las actividades contenidas en ellos con su `estacionalidad`. |
| **Inteligencia y Valoración** | `Valoración`, `Recomendación` | Las preferencias previas emitidas antes de celebrar un `Plan` propuesto (`preferencia_previa`) y las valoraciones posteriores (`valoracion_posterior`) ligadas a `1 Plan` y `0..1 Actividad` (`RN-10`), junto con las recomendaciones explicables generadas por la IA al consultar `Calendario`, `Usuario` (`ubicacionHabitual`, `presupuestoMaximo`, `preferencias`) y analizar `Valoración` (`tipo`, `puntuacionGlobal`, puntuaciones parciales, `explicacion`, `fechaPropuesta` y `fechaGeneracion`). |

> [!NOTE]
> No confundir los intereses generales del perfil (`Usuario.preferencias`, capturados en el alta o al resetear intereses) con la preferencia emitida sobre un `Plan` propuesto antes de celebrarse (`Valoración.tipo = preferencia_previa`, `RF-09`). Una vez realizado el plan (`Plan.estado = realizado`), las valoraciones posteriores (`Valoración.tipo = valoracion_posterior`) del `Plan` y de cada `Actividad` dentro de él (`RN-10`) retroalimentan futuras sugerencias de la IA (`RN-03`, `RN-06`).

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
| **`Plan`** | `PLAN PENDIENTE` (`PROPUESTO` · `RECOMENDADO` · `CONFIRMADO`) · `SIN PLANIFICAR` · `EN CURSO` · `REALIZADO` |
| **`Actividad`** | `ACTIVIDAD ACTIVA` (`PROPUESTA` · `ASIGNADA`) · `REALIZADA` |

## Diagrama de objetos

Ejemplo ilustrativo de instancias concretas del dominio v3 para un plan invernal entre amigos: **ir a patinar sobre hielo y tomar chocolate con churros** (instantánea tras celebrarse con `Plan.estado = realizado`). Pulsa en el diagrama para verlo en grande.

<div align="center">

<a href="../../images/RUP/00-modelo-del-dominio/diagramaDeObjetos.svg"><img src="../../images/RUP/00-modelo-del-dominio/diagramaDeObjetos.svg" width="100%" alt="Diagrama de objetos de ejemplo: patinar sobre hielo y chocolate con churros"></a>

<sub>Código fuente: [diagramaDeObjetos.puml](diagramaDeObjetos.puml)</sub>

</div>

| Paquete | Instancias incluidas | Qué ejemplifica |
|-|-|-|
| **Perfil y Tiempo** | `joseLuis`, `alejandro`, `daniel` (`Usuario`) y `calJose`, `calAle`, `calDan` (`Calendario`) | Muestra `fechasOcupadas`, `presupuestoMaximo` y por qué el sábado `2026-12-12` (`17:30–21:00`) encaja para los tres. |
| **Grupos y Planes** | `grupoAmigos` (`Grupo`), `planHieloChurros` (`Plan`), `actPatinaje` y `actChurros` (`Actividad`) | Ejemplifica la gestión del grupo (`joseLuis` como dueño, `alejandro` como administrador y `daniel` como miembro), diferencia promotor y asistentes, valida `minimoAsistentes = 2` y asigna `estacionalidad = invierno` y costes (`12 + 6 = 18`). |
| **Inteligencia y Valoración** | `recPlan1` (`Recomendación`) y `valPrevia`, `valPlan`, `valActPatinaje` (`Valoración`) | Ilustra la recomendación multicriterio explicable (`mejor_plan`), la `preferencia_previa` y las valoraciones posteriores del `Plan` y de una `Actividad` ligada al `Plan` (`RN-10`). |

## Decisiones y evolución

### Decisiones clave reflejadas en el modelo

- **Conservación del núcleo de negocio e incorporación de `Valoración` y `Recomendación` (`D-01`, `D-02`)**: se mantienen `Usuario`, `Calendario`, `Grupo`, `Plan` y `Actividad` (normalizada en singular), junto con `Valoración` y `Recomendación` para el motor multicriterio explicable y el aprendizaje histórico.
- **Eliminación de `Día` y enlace directo `Calendario` ↔ `Plan` (`D-06`, `RF-24`, `RN-11`)**: tras la reunión con Masías y [`Revision01`](../../docs/sesiones/revision01.md), `Calendario` gestiona directamente `fechasOcupadas` y el registro de planes (`fecha`, `horaInicio`, `horaFin`).
- **Roles en `Grupo` y tipo de asociaciones (`--` con `>` vs `-->`)**: en un `Grupo`, los usuarios mantienen dos asociaciones bidireccionales con sentido de lectura hacia el grupo (`Usuario` -- `Grupo`): `pertenece >` (miembros) y `administra >` (dueño `1` y administradores `0..*`). Se conservan como asociaciones bidireccionales con sentido de lectura explícito (`>`, p. ej. `Plan -- Actividad : contiene >`, `Plan -- Valoración : recibe >`) las relaciones estructurales y de participación, manteniendo las flechas unidireccionales (`-->`) exclusivamente para las acciones de `Recomendación` (`consulta`, `analiza`, `sugiere`, `incluye`), organizadas en tres bloques curvos sin cruces en el centro.
- **Promotores, mínimo de asistentes y estacionalidad (`D-09`, `RF-22`, `RF-25`, `RF-27`)**: `Usuario` se relaciona con `Plan` mediante dos asociaciones independientes con multiplicidad explícita (`promueve` —`1..*` si `Plan.origen = miembro`, `0..*` si nace por `ia`— y `asiste`); `Plan` incluye si requiere `minimoAsistentes` (con alerta ante bajas por debajo del umbral, `RN-09`) y `Actividad` incorpora `estacionalidad` (`RN-12`).
- **Valoración de `Actividad` ligada al `Plan` (`D-10`, `RN-10`)**: las valoraciones posteriores recogen una nota global del `Plan` y la valoración individual de cada `Actividad` dentro de ese contexto concreto.
- **Independencia respecto a los casos de uso (`00-modelo-del-dominio/` → `01-requisitos/`)**: tanto los diagramas de clases como las máquinas de estados de `Plan` y `Actividad` describen conceptos, eventos del dominio (incluidos eventos temporales como vencimiento de fecha o llegada de la fecha y hora del plan) y reglas de transición sin acoplarse a nombres concretos de casos de uso (`verboEntidad()`), que se formalizan posteriormente en [`01-actores-casos-uso/`](../01-requisitos/01-actores-casos-uso/README.md).
- **Ciclo de vida de `Plan` y `Actividad` (`RN-07`, `RN-09`)**: un `Plan` puede pasar de `PROPUESTO` a `RECOMENDADO` tanto mediante sugerencia de la IA como manualmente por su promotor al añadir actividades; puede eliminarse mientras permanece en `PLAN PENDIENTE` (`PROPUESTO`, `RECOMENDADO` o `CONFIRMADO`) o en `SIN PLANIFICAR`, nunca en `EN CURSO` ni `REALIZADO`. La confirmación de asistencia suficiente (o validación) lleva el plan a `CONFIRMADO`; la cancelación, el vencimiento de su fecha desde `PLAN PENDIENTE` y la posposición (p. ej., ante una baja por debajo del mínimo) lo retiran del calendario pasándolo a `SIN PLANIFICAR` para poder reutilizarlo o reprogramarlo sin perder sus actividades `ASIGNADAS`. Tanto `SIN PLANIFICAR` como `REALIZADO` cierran directamente en estado final (sin estados `DESCARTADO` ni `ARCHIVADO`). En `Actividad` (`ACTIVIDAD ACTIVA`: `PROPUESTA` ↔ `ASIGNADA`, `REALIZADA`), se suprime igualmente `DESCARTADA` pasando el borrado directo a `[*]` (solo mientras el `Plan` no esté `EN CURSO` ni `REALIZADO`), se permite desasignar actividades (`ASIGNADA` → `PROPUESTA`) con el plan editable y se cierran automáticamente las `PROPUESTA` no seleccionadas al confirmarse o finalizar el plan.

<details>
<summary><b>Historial de versiones y bocetos previos</b> (v1 → v3)</summary>
<br>

| Versión | Qué cambió | Evidencia |
|:-:|-|-|
| **v1** | Boceto inicial en papel/tableta con las 6 entidades base (`Usuario`, `Calendario`, `Día`, `Grupo`, `Plan`, `Actividades`) | [Ver boceto](../../images/pizarras/bocetoInicial.jpeg) |
| **v2** | Consolidación en PlantUML en 3 bloques: atributos formales desde `email.txt`, singularización de `Actividad`, incorporación de `Valoración` y `Recomendación` y estados de `Plan` y `Actividad` | [Propuesta inicial](../../docs/propuesta/README.md) |
| **v3** | Correcciones tras `Revision01` y refinamiento del modelo: eliminación de `Día` (`D-06`), multiplicidades explícitas en el formal y separación de `pertenece >` / `administra >` (`Usuario` -- `Grupo`, dueño y administradores) y `promueve >` / `asiste >` (`D-09`), estilo visual `pyCelda` (`!theme plain`, `polyline`, lectura `>` en bidireccionales y `-->` en `Recomendación` hacia `Usuario`, `Calendario`, `Valoración`, `Plan` y `Actividad`), `estacionalidad` en `Actividad`, `minimoAsistentes`, valoración contextualizada al `Plan` (`D-10`), recomendación manual o IA, `SIN PLANIFICAR` para cancelación/vencimiento/posposición, eliminación en `PLAN PENDIENTE`/`SIN PLANIFICAR`, supresión de `DESCARTADO`/`DESCARTADA`/`ARCHIVADO`, transiciones desacopladas de casos de uso y diagrama de objetos ilustrativo | [Revision01](../../docs/sesiones/revision01.md) · [Clases](../../images/RUP/00-modelo-del-dominio/diagramaDeClases.svg) · [Formal](../../images/RUP/00-modelo-del-dominio/diagramaDeClasesFormal.svg) · [Objetos](../../images/RUP/00-modelo-del-dominio/diagramaDeObjetos.svg) |

</details>

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
