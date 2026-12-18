<div align="right">

<sub>**Inicio** · [Estructura](ESTRUCTURA.md) · [RUP](RUP/README.md) · [Documentación](docs/README.md)</sub>

</div>

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="images/portada/portada-oscuro.svg">
  <img src="images/portada/portada-claro.svg" alt="Planificador inteligente de planes · pyTPIA · UNEATLANTICO">
</picture>

<div align="center">

**[Por dónde empezar](#por-dónde-empezar)** &nbsp;·&nbsp; **[La idea](#la-idea-en-un-día)** &nbsp;·&nbsp; **[Documentación inicial](#documentación-y-propuesta)** &nbsp;·&nbsp; **[Estado](#estado-del-trabajo)** &nbsp;·&nbsp; **[Equipo](#el-proyecto-y-el-equipo)**

</div>

## Por dónde empezar

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="images/portada/mapa-oscuro.svg">
  <img src="images/portada/mapa-claro.svg" alt="Arquitectura del repositorio basada en SDR y pyCelda: docs/, RUP/ e images/">
</picture>

<br>

| Si quieres... | Empieza por |
|-|-|
| Entender cómo funciona la organización de carpetas, nombres y flujo | [Guía completa de estructura (`ESTRUCTURA.md`)](ESTRUCTURA.md) |
| Ver el índice de ingeniería RUP y la matriz de los 48 casos de uso | [Página concentradora de RUP](RUP/README.md) |
| Estudiar el modelo del dominio vigente (v3) y los ciclos de vida | [Modelo del dominio](RUP/00-modelo-del-dominio/README.md) |
| Explorar actores, los 5 bloques de casos de uso y los 3 contextos de rol | [Actores y casos de uso](RUP/01-requisitos/01-actores-casos-uso/README.md) |
| Consultar la priorización por lotes (`L0`–`L3`) de los 48 casos de uso | [Priorización de casos de uso](RUP/01-requisitos/02-priorizar-casos-uso/README.md) |
| Explorar especificaciones y wireframes de los 48 casos de uso | [Detalle de casos de uso](RUP/01-requisitos/03-detalle-casos-uso/README.md) |
| Recorrer las pantallas de la app clicando rol a rol (`Usuario`, `DuenoGrupo`, `Promotor`) | [Prototipo navegable](RUP/01-requisitos/04-prototipo-navegable/README.md) · [`Usuario`](RUP/01-requisitos/04-prototipo-navegable/usuario/iniciarSesion.md) · [`DuenoGrupo`](RUP/01-requisitos/04-prototipo-navegable/duenoGrupo/iniciarSesion.md) · [`Promotor`](RUP/01-requisitos/04-prototipo-navegable/promotor/iniciarSesion.md) |
| Leer la propuesta inicial del correo, la revisión 01 y las plantillas | [Documentación](docs/README.md) · [Propuesta inicial](docs/propuesta/README.md) |
| Revisar el boceto original de dominio y casos de uso | [Galería de pizarras](images/pizarras/) |

<div align="center">

| [📁 Documentación (`docs/`)](docs/README.md) | [📐 Dominio (`RUP/00-`)](RUP/00-modelo-del-dominio/README.md) | [🧩 Requisitos (`RUP/01-`)](RUP/01-requisitos/01-actores-casos-uso/README.md) | [🗺️ Guía (`ESTRUCTURA.md`)](ESTRUCTURA.md) |
|:-:|:-:|:-:|:-:|
| Propuesta inicial (`email.txt`), `Revision01` (acta y transcript) y plantillas | Modelo conceptual **v3** (sin `Día`) y máquinas de estados de `Plan` y `Actividad` | 5 bloques de casos de uso (**48 CdU**), contextos (`Usuario`, `DuenoGrupo`, `Promotor`), priorización (`L0`–`L3`) y **48** casos detallados y prototipados | Reglas de nombrado, espejo `.puml` ↔ `.svg` y trazabilidad entre carpetas |

</div>

## La idea en un día

> *"Nuestra propuesta consiste en crear un planificador inteligente de planes entre amigos, cuyo objetivo sería facilitar la organización de las quedadas y encontrar el plan que mejor se adapte al conjunto del grupo."*
>
> — Propuesta inicial ([`docs/propuesta/email.txt`](docs/propuesta/email.txt))

El sistema organiza quedadas grupales combinando **planificación colaborativa** e **inteligencia artificial** con equidad entre todos los miembros del grupo.

| | Qué tiene que hacer la aplicación |
|:-:|-|
| 📅 | **Recoger disponibilidad y restricciones**: cada miembro indica su ubicación habitual, sus días y horarios disponibles en su `Calendario`, su presupuesto máximo y sus preferencias sobre los planes propuestos. |
| 💡 | **Proponer planes y actividades**: semanalmente (por ejemplo, cada lunes), cualquier miembro puede proponer un `Plan` indicando nombre, lugar (`ubicacion`), coste aproximado y sus `Actividades` asociadas. |
| 🤖 | **Elegir el mejor plan con IA multicriterio**: analizar todas las propuestas según cuatro aspectos priorizados (**disponibilidad** → **distancia** → **precio** → **preferencias**) dando el mismo peso a cada miembro del grupo. |
| 💬 | **Recomendar y explicar la decisión**: proponer el plan, el día y la hora más adecuados detallando los motivos de la elección para que el grupo entienda el criterio seguido. |
| ⭐ | **Aprender de valoraciones posteriores**: permitir valorar el `Plan` y las `Actividades` tras cada quedada para que la IA aprenda de los gustos del grupo y recomiende nuevos planes sin propuesta previa. |

> [!NOTE]
> Siguen pendientes de cerrar con el profesor/cliente el algoritmo de IA más adecuado, el ajuste de prioridades entre los cuatro criterios y los detalles de alcance para la fase de implementación ([ver dudas abiertas](docs/propuesta/README.md#6-preguntas-abiertas-para-validar)).

## Documentación y propuesta

| Documento | Fecha / Origen | De qué trata | Documento | Fuente original |
|-|-|-|-|-|
| **Propuesta inicial** | Correo del equipo (`docs/email.txt`) | Idea del planificador inteligente con IA, criterios (disponibilidad, distancia, precio, preferencias), explicabilidad, aprendizaje y requisitos extraídos (`RF-01`–`RF-18`, `RNF-01`–`RNF-04`, `RN-01`–`RN-06`) | [📄 Leer](docs/propuesta/README.md) | [✉️ Ver email](docs/propuesta/email.txt) |
| **Boceto inicial** | Pizarra (`Image_...jpeg`) | Primer modelo del dominio (6 entidades) y diagrama inicial de actores y 28 casos de uso | [📐 Ver modelado](RUP/00-modelo-del-dominio/README.md) | [🖼️ Ver boceto](images/pizarras/bocetoInicial.jpeg) |
| **Revision01** | 16/12/2026 · Grabación (`21:46`) | Revisión técnica RUP: grupos de longitud 1, eliminación de `Día` del dominio, `promotor`, estacionalidad, `confirmarAsistencia()`, `cancelarPlan()`, `posponerPlan()`, mínimos y `caracterizarUsuario()` (`RF-19`–`RF-31`, `RN-07`–`RN-12`, `D-06`–`D-11`) | [📄 Leer acta](docs/sesiones/revision01.md) | [🎙️ transcript](docs/sesiones/transcripts/revision01.md) |

Las reuniones de seguimiento y revisión utilizan la [plantilla de acta](docs/sesiones/README.md) y la [plantilla de transcripción](docs/sesiones/transcripts/README.md) para registrar asistencia, citas literales, requisitos incrementales, decisiones `D-xx` y glosario. Ver índice completo en [`docs/`](docs/README.md).

## Estado del trabajo

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="images/portada/estado-oscuro.svg">
  <img src="images/portada/estado-claro.svg" alt="Estado del trabajo: modelo del dominio, estados de entidades, actores y casos de uso y priorización hechos; glosario en curso; detallar, prototipar y estructurar pendientes">
</picture>

<details>
<summary><b>Detalle de cada actividad</b></summary>
<br>

| Actividad | Estado | Enlace |
|-|-|-|
| Modelo del dominio | ✅ v3 actualizado tras `Revision01` (sin `Día`, `promotor`, `estacionalidad`, `minimoAsistentes`, `Valoración` contextualizada) | [`RUP/00-modelo-del-dominio/`](RUP/00-modelo-del-dominio/README.md) |
| Diagramas de estados del dominio | ✅ `Plan` (`SIN PLANIFICAR`, cancelar/posponer, mínimos) y `Actividad` | [`estados-entidades/`](RUP/00-modelo-del-dominio/README.md#diagramas-de-estados-de-entidades) |
| Glosario | 🟡 Glosario inicial de `email.txt` ampliado con los términos de `Revision01` | [`docs/propuesta/`](docs/propuesta/README.md#5-glosario-inicial) · [`Revision01`](docs/sesiones/revision01.md#8-glosario-términos-nuevos-o-corregidos) |
| Encontrar actores y casos de uso | ✅ 5 diagramas por bloque (48 CdU) y 3 diagramas de contexto (`Usuario`, `DuenoGrupo`, `Promotor`) | [`RUP/01-requisitos/01-actores-casos-uso/`](RUP/01-requisitos/01-actores-casos-uso/README.md) |
| Priorizar casos de uso | ✅ Lotes `L0`–`L3` actualizados para los 48 CdU | [`RUP/01-requisitos/02-priorizar-casos-uso/`](RUP/01-requisitos/02-priorizar-casos-uso/README.md) |
| Detallar casos de uso | ✅ 48 especificaciones `especificacion.puml` + fichas `README.md` | [`RUP/01-requisitos/03-detalle-casos-uso/`](RUP/01-requisitos/03-detalle-casos-uso/README.md) |
| Prototipar casos de uso | ✅ 54 wireframes Salt (`pyTPIA · Planificador de amigos`) y prototipo navegable (98 pantallas) | [`03-detalle-casos-uso/`](RUP/01-requisitos/03-detalle-casos-uso/README.md) · [`04-prototipo-navegable/`](RUP/01-requisitos/04-prototipo-navegable/README.md) |
| Estructurar el modelo de casos de uso | ⏳ Pendiente (`include` / `extend` tras el detalle) | [`RUP/01-requisitos/03-detalle-casos-uso/`](RUP/01-requisitos/03-detalle-casos-uso/README.md) |

</details>

## El proyecto y el equipo

<table>
<tr>
<td valign="top" width="50%">

**Ficha**

| | |
|-|-|
| **Proyecto** | `pyTPIA` · Planificador inteligente de planes entre amigos |
| **Profesor / Cliente** | Por confirmar |
| **Ámbito** | Desarrollo con Inteligencia Artificial · UNEATLANTICO |
| **Encargo** | Definición, análisis y modelado de requisitos (con vistas a implementación con IA) |

</td>
<td valign="top" width="50%">

**Equipo**

| Integrante | GitHub |
|-|-|
| Alejandro de la Peña | [@alejandrodelapena](https://github.com/alejandrodelapena) |
| José Luis de la Asunción | [@UNE-Jose](https://github.com/UNE-Jose) |
| Tercer integrante *(«yo» en `email.txt`)* | *Por confirmar* |

</td>
</tr>
</table>

## Cómo trabajamos

- **Base documental trazable**: toda necesidad parte de [`docs/propuesta/email.txt`](docs/propuesta/email.txt), del boceto [`bocetoInicial.jpeg`](images/pizarras/bocetoInicial.jpeg) y de las actas de [`docs/sesiones/`](docs/sesiones/revision01.md). Los requisitos llevan identificador continuo (`RF-01`…) y etiqueta de origen:

  | Etiqueta | Significa |
  |:-:|-|
  | **C** | Confirmado / consolidado en la definición |
  | **P** | Propuesto por el equipo en la idea inicial |
  | **Q** | Pendiente de validar o decidir |
  | **X** | Descartado |

- **Separación entre propuesta y decisiones propias**: lo que proviene textualmente de `email.txt` o del boceto original se distingue de las decisiones de modelado del grupo (`D-xx`) añadidas al estructurar RUP.
- **Diagramas en PlantUML con espejo SVG**: las fuentes `.puml` viven en [`RUP/`](RUP/README.md) junto a su `README.md`, y sus imágenes `.svg` exportadas en la ruta equivalente de [`images/RUP/`](images/RUP/). Consulta [`ESTRUCTURA.md`](ESTRUCTURA.md) para ver todas las reglas.

<details>
<summary><b>Mapa rápido de carpetas</b> (ver guía completa en <code>ESTRUCTURA.md</code>)</summary>
<br>

| Carpeta o archivo | Contenido |
|-|-|
| [`ESTRUCTURA.md`](ESTRUCTURA.md) | Guía detallada de cómo funciona la estructura, convenciones y flujo de trabajo |
| [`RUP/README.md`](RUP/README.md) | Concentrador de fases RUP y matriz de trazabilidad de los 41 casos de uso |
| [`RUP/00-modelo-del-dominio/`](RUP/00-modelo-del-dominio/README.md) | Modelo del dominio vigente (v3): `diagramaDeClases.puml`, `diagramaDeClasesFormal.puml`, `diagramaDeObjetos.puml` y estados de `Plan` y `Actividad` (`estados-entidades/`) |
| [`RUP/01-requisitos/01-actores-casos-uso/`](RUP/01-requisitos/01-actores-casos-uso/README.md) | Diagramas de actores y casos de uso por bloque (`actoresCasosUso*.puml`) y diagrama de contexto (`diagramaContextoUsuario.puml`) |
| [`RUP/01-requisitos/02-priorizar-casos-uso/`](RUP/01-requisitos/02-priorizar-casos-uso/README.md) | Priorización por lotes (`L0`–`L3`) de los 41 casos de uso según relevancia y dependencias |
| [`RUP/01-requisitos/03-detalle-casos-uso/`](RUP/01-requisitos/03-detalle-casos-uso/README.md) | Espacio y plantilla (`plantillaFolder/`) preparados para detallar y prototipar cada caso de uso |
| [`docs/`](docs/README.md) | Propuesta inicial (`propuesta/`), actas y transcripciones (`sesiones/`) y plantillas (`plantilla-md.md`, `sesiones/README.md`, `sesiones/transcripts/README.md`) |
| [`images/RUP/`](images/RUP/) | Diagramas exportados en `.svg`, espejo 1:1 de `RUP/` |
| [`images/pizarras/`](images/pizarras/) | Boceto original en papel/tableta previo a PlantUML (`bocetoInicial.jpeg`) |
| [`images/portada/`](images/portada/) | Gráficos de portada, arquitectura y estado en variantes clara y oscura |

</details>

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027 · Estructura basada en <a href="https://github.com/mmasias/pyCeldaPublico">pyCelda</a> y SDR</sub>

</div>
