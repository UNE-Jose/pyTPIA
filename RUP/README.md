<div align="right">

<sub>[Inicio](../README.md) · [Estructura](../ESTRUCTURA.md) · **RUP** [ [Modelo del dominio](00-modelo-del-dominio/README.md) · [Actores y casos de uso](01-requisitos/01-actores-casos-uso/README.md) · [Priorización](01-requisitos/02-priorizar-casos-uso/README.md) · [Detalle](01-requisitos/03-detalle-casos-uso/README.md) · [Prototipo navegable](01-requisitos/04-prototipo-navegable/README.md) ] · [Documentación](../docs/README.md)</sub>

</div>

# RUP · Planificador inteligente de planes

<div align="center">

**[Artefactos](#artefactos-concentradores)** &nbsp;·&nbsp; **[Fases](#fases)** &nbsp;·&nbsp; **[Trazabilidad](#trazabilidad-por-caso-de-uso)**

</div>

Página concentradora de los artefactos de ingeniería del proyecto **pyTPIA**, organizados siguiendo la estructura RUP de `26-27-IdSw1-SDR` y `pyCelda`: cada fuente `.puml` vive aquí junto a su ficha `README.md`, y su imagen `.svg` exportada se refleja en [`images/RUP/`](../images/RUP/).

> [!NOTE]
> El repositorio cubre al completo la **disciplina de requisitos** (modelo del dominio v3, estados de entidades, actores y casos de uso, diagramas de contexto por rol, priorización y detalle completo con especificaciones y wireframes Salt de los **48 casos de uso**) derivada de [`docs/propuesta/`](../docs/propuesta/README.md), [`bocetoInicial.jpeg`](../images/pizarras/bocetoInicial.jpeg) y [`Revision01`](../docs/sesiones/revision01.md), quedando lista la base para avanzar hacia Análisis, Diseño y Desarrollo del motor de IA.

## Artefactos concentradores

<div align="center">

| Modelo del dominio | Actores y casos de uso | Contexto | Priorización | Detalle y prototipado | Prototipo navegable |
|:-:|:-:|:-:|:-:|:-:|:-:|
| [Modelo del dominio (v3)](00-modelo-del-dominio/README.md) | [Perfil](01-requisitos/01-actores-casos-uso/README.md#bloque-perfil) | [Contexto (`Usuario`)](01-requisitos/01-actores-casos-uso/README.md#usuario) | [Priorización de casos de uso](01-requisitos/02-priorizar-casos-uso/README.md) | [Catálogo detallado (48 CdU)](01-requisitos/03-detalle-casos-uso/README.md) | [`Usuario`](01-requisitos/04-prototipo-navegable/usuario/iniciarSesion.md) |
| [Estados de Plan](00-modelo-del-dominio/estados-entidades/plan.puml) | [Grupos](01-requisitos/01-actores-casos-uso/README.md#bloque-grupos) | [Contexto (`DuenoGrupo`)](01-requisitos/01-actores-casos-uso/README.md#dueño-de-grupo-duenogrupo) | — | — | [`DuenoGrupo`](01-requisitos/04-prototipo-navegable/duenoGrupo/iniciarSesion.md) |
| [Estados de Actividad](00-modelo-del-dominio/estados-entidades/actividad.puml) | [Tiempo](01-requisitos/01-actores-casos-uso/README.md#bloque-tiempo) | [Contexto (`Promotor`)](01-requisitos/01-actores-casos-uso/README.md#promotor-promotor) | — | — | [`Promotor`](01-requisitos/04-prototipo-navegable/promotor/iniciarSesion.md) |
| [Diagrama de objetos (ejemplo)](00-modelo-del-dominio/README.md#diagrama-de-objetos) | [Planes](01-requisitos/01-actores-casos-uso/README.md#bloque-planes) | — | — | — | [Índice completo](01-requisitos/04-prototipo-navegable/README.md) |
| — | [Actividades](01-requisitos/01-actores-casos-uso/README.md#bloque-actividades) | — | — | — | — |

</div>

## Fases

<div align="center">

| Carpeta | Disciplina / actividad | Estado | Contenido |
|-|-|:-:|-|
| [`00-modelo-del-dominio/`](00-modelo-del-dominio/README.md) | Modelo del dominio y estados de entidades | ✅ | `diagramaDeClases.puml`, `diagramaDeClasesFormal.puml` (v3, sin `Día`), `diagramaDeObjetos.puml` y máquinas de estados de `Plan` y `Actividad` |
| [`01-requisitos/01-actores-casos-uso/`](01-requisitos/01-actores-casos-uso/README.md) | Actores, casos de uso y diagramas de contexto | ✅ | 5 diagramas de casos de uso (48 CdU) y 3 diagramas de contexto (`Usuario`, `DuenoGrupo`, `Promotor`) |
| [`01-requisitos/02-priorizar-casos-uso/`](01-requisitos/02-priorizar-casos-uso/README.md) | Priorización de casos de uso | ✅ | Lotes `L0`–`L3` para los 48 casos de uso según relevancia y dependencias |
| [`01-requisitos/03-detalle-casos-uso/`](01-requisitos/03-detalle-casos-uso/README.md) | Detalle y prototipado de casos de uso | ✅ | 48 carpetas con `especificacion.puml`, `wireframes.puml`, `README.md` y SVG exportados |
| [`01-requisitos/04-prototipo-navegable/`](01-requisitos/04-prototipo-navegable/README.md) | Prototipo navegable interactivo | ✅ | 98 pantallas Markdown enlazadas por rol (`Usuario`, `DuenoGrupo`, `Promotor`) y estado de contexto |

</div>

> [!TIP]
> La [priorización de casos de uso](01-requisitos/02-priorizar-casos-uso/README.md) organiza los casos por lotes (`L0`–`L3`) siguiendo la convención de `SDR` y `pyCelda`. Consulta [`ESTRUCTURA.md`](../ESTRUCTURA.md) para ver cómo escalará el repositorio hacia `02-analisis/`, `03-diseño/` y `04-desarrollo/`.

## Trazabilidad por caso de uso

Inventario de los **48 casos de uso** recogidos en los diagramas de [`01-actores-casos-uso/`](01-requisitos/01-actores-casos-uso/README.md).

`✅` incluido en el artefacto · `🟡` en curso · `⏳` pendiente de elaborar · `—` no aplica en esta etapa.

<details open>
<summary><b>Matriz completa por bloque</b> (48 casos de uso)</summary>
<br>

| Bloque | Caso de uso | Actor principal | Actores y CdU | Contexto | Detalle | Análisis / Diseño |
|-|-|-|:-:|:-:|:-:|:-:|
| **Perfil** | `registrarUsuario()` | `UsuarioNoRegistrado` | ✅ | — | [✅](01-requisitos/03-detalle-casos-uso/registrarUsuario/README.md) | — |
| **Perfil** | `caracterizarUsuario()` | `UsuarioNoRegistrado` / `Usuario` | ✅ | — | [✅](01-requisitos/03-detalle-casos-uso/caracterizarUsuario/README.md) | — |
| **Perfil** | `iniciarSesion()` | `UsuarioNoRegistrado` | ✅ | ✅ | [✅](01-requisitos/03-detalle-casos-uso/iniciarSesion/README.md) | — |
| **Perfil** | `cerrarSesion()` | `Usuario` | ✅ | ✅ | [✅](01-requisitos/03-detalle-casos-uso/cerrarSesion/README.md) | — |
| **Perfil** | `abrirInicio()` | `Usuario` | ✅ | ✅ | [✅](01-requisitos/03-detalle-casos-uso/abrirInicio/README.md) | — |
| **Perfil** | `abrirPerfil()` | `Usuario` | ✅ | ✅ | [✅](01-requisitos/03-detalle-casos-uso/abrirPerfil/README.md) | — |
| **Perfil** | `actualizarPerfil()` | `Usuario` | ✅ | ✅ | [✅](01-requisitos/03-detalle-casos-uso/actualizarPerfil/README.md) | — |
| **Perfil** | `resetearIntereses()` | `Usuario` | ✅ | ✅ | [✅](01-requisitos/03-detalle-casos-uso/resetearIntereses/README.md) | — |
| **Perfil** | `eliminarPerfil()` | `Usuario` | ✅ | ✅ | [✅](01-requisitos/03-detalle-casos-uso/eliminarPerfil/README.md) | — |
| **Grupos** | `verGrupos()` | `Usuario` | ✅ | ✅ | [✅](01-requisitos/03-detalle-casos-uso/verGrupos/README.md) | — |
| **Grupos** | `crearGrupo()` | `Usuario` | ✅ | ✅ | [✅](01-requisitos/03-detalle-casos-uso/crearGrupo/README.md) | — |
| **Grupos** | `verGrupo()` | `Usuario` | ✅ | ✅ | [✅](01-requisitos/03-detalle-casos-uso/verGrupo/README.md) | — |
| **Grupos** | `unirseGrupo()` | `Usuario` | ✅ | ✅ | [✅](01-requisitos/03-detalle-casos-uso/unirseGrupo/README.md) | — |
| **Grupos** | `solicitarUnirseGrupo()` | `Usuario` | ✅ | ✅ | [✅](01-requisitos/03-detalle-casos-uso/solicitarUnirseGrupo/README.md) | — |
| **Grupos** | `salirGrupo()` | `Usuario` | ✅ | ✅ | [✅](01-requisitos/03-detalle-casos-uso/salirGrupo/README.md) | — |
| **Grupos** | `actualizarGrupo()` | `AdminGrupo` | ✅ | ✅ | [✅](01-requisitos/03-detalle-casos-uso/actualizarGrupo/README.md) | — |
| **Grupos** | `invitarGrupo()` | `AdminGrupo` | ✅ | ✅ | [✅](01-requisitos/03-detalle-casos-uso/invitarGrupo/README.md) | — |
| **Grupos** | `responderSolicitudGrupo()` | `AdminGrupo` | ✅ | ✅ | [✅](01-requisitos/03-detalle-casos-uso/responderSolicitudGrupo/README.md) | — |
| **Grupos** | `eliminarGrupo()` | `DuenoGrupo` | ✅ | ✅ | [✅](01-requisitos/03-detalle-casos-uso/eliminarGrupo/README.md) | — |
| **Grupos** | `asignarAdministrador()` | `DuenoGrupo` | ✅ | ✅ | [✅](01-requisitos/03-detalle-casos-uso/asignarAdministrador/README.md) | — |
| **Grupos** | `retirarAdministrador()` | `DuenoGrupo` | ✅ | ✅ | [✅](01-requisitos/03-detalle-casos-uso/retirarAdministrador/README.md) | — |
| **Tiempo** | `verCalendario()` | `Usuario` | ✅ | ✅ | [✅](01-requisitos/03-detalle-casos-uso/verCalendario/README.md) | — |
| **Tiempo** | `actualizarCalendario()` | `Usuario`, `Tiempo` | ✅ | ✅ | [✅](01-requisitos/03-detalle-casos-uso/actualizarCalendario/README.md) | — |
| **Planes** | `consultarPlanes()` | `Usuario` | ✅ | — | [✅](01-requisitos/03-detalle-casos-uso/consultarPlanes/README.md) | — |
| **Planes** | `crearPlan()` | `Usuario` | ✅ | ✅ | [✅](01-requisitos/03-detalle-casos-uso/crearPlan/README.md) | — |
| **Planes** | `consultarPlan()` | `Usuario` | ✅ | ✅ | [✅](01-requisitos/03-detalle-casos-uso/consultarPlan/README.md) | — |
| **Planes** | `unirsePlan()` | `Usuario` | ✅ | ✅ | [✅](01-requisitos/03-detalle-casos-uso/unirsePlan/README.md) | — |
| **Planes** | `salirsePlan()` | `Usuario` | ✅ | ✅ | [✅](01-requisitos/03-detalle-casos-uso/salirsePlan/README.md) | — |
| **Planes** | `confirmarAsistencia()` | `Usuario` | ✅ | ✅ | [✅](01-requisitos/03-detalle-casos-uso/confirmarAsistencia/README.md) | — |
| **Planes** | `indicarPreferenciaPlan()` | `Usuario` | ✅ | ✅ | [✅](01-requisitos/03-detalle-casos-uso/indicarPreferenciaPlan/README.md) | — |
| **Planes** | `valorarPlan()` | `Usuario` | ✅ | ✅ | [✅](01-requisitos/03-detalle-casos-uso/valorarPlan/README.md) | — |
| **Planes** | `editarPlan()` | `Promotor` | ✅ | ✅ | [✅](01-requisitos/03-detalle-casos-uso/editarPlan/README.md) | — |
| **Planes** | `designarPromotor()` | `Promotor` | ✅ | ✅ | [✅](01-requisitos/03-detalle-casos-uso/designarPromotor/README.md) | — |
| **Planes** | `eliminarPlan()` | `Promotor` | ✅ | ✅ | [✅](01-requisitos/03-detalle-casos-uso/eliminarPlan/README.md) | — |
| **Planes** | `recomendarPlan()` | `Promotor`, `Tiempo` | ✅ | ✅ | [✅](01-requisitos/03-detalle-casos-uso/recomendarPlan/README.md) | — |
| **Planes** | `confirmarPlan()` | `Promotor`, `Tiempo` | ✅ | ✅ | [✅](01-requisitos/03-detalle-casos-uso/confirmarPlan/README.md) | — |
| **Planes** | `cancelarPlan()` | `Promotor`, `Tiempo` | ✅ | ✅ | [✅](01-requisitos/03-detalle-casos-uso/cancelarPlan/README.md) | — |
| **Planes** | `posponerPlan()` | `Promotor` | ✅ | ✅ | [✅](01-requisitos/03-detalle-casos-uso/posponerPlan/README.md) | — |
| **Planes** | `finalizarPlan()` | `Tiempo` | ✅ | — | [✅](01-requisitos/03-detalle-casos-uso/finalizarPlan/README.md) | — |
| **Actividades** | `consultarActividades()` | `Usuario` | ✅ | ✅ | [✅](01-requisitos/03-detalle-casos-uso/consultarActividades/README.md) | — |
| **Actividades** | `seleccionarActividad()` | `Usuario` | ✅ | ✅ | [✅](01-requisitos/03-detalle-casos-uso/seleccionarActividad/README.md) | — |
| **Actividades** | `valorarActividad()` | `Usuario` | ✅ | ✅ | [✅](01-requisitos/03-detalle-casos-uso/valorarActividad/README.md) | — |
| **Actividades** | `crearActividad()` | `Promotor` | ✅ | ✅ | [✅](01-requisitos/03-detalle-casos-uso/crearActividad/README.md) | — |
| **Actividades** | `editarActividad()` | `Promotor` | ✅ | ✅ | [✅](01-requisitos/03-detalle-casos-uso/editarActividad/README.md) | — |
| **Actividades** | `eliminarActividad()` | `Promotor` | ✅ | ✅ | [✅](01-requisitos/03-detalle-casos-uso/eliminarActividad/README.md) | — |
| **Actividades** | `asignarActividad()` | `Promotor` | ✅ | ✅ | [✅](01-requisitos/03-detalle-casos-uso/asignarActividad/README.md) | — |
| **Actividades** | `desasignarActividad()` | `Promotor` | ✅ | ✅ | [✅](01-requisitos/03-detalle-casos-uso/desasignarActividad/README.md) | — |
| **Actividades** | `recomendarActividad()` | `Promotor` | ✅ | ✅ | [✅](01-requisitos/03-detalle-casos-uso/recomendarActividad/README.md) | — |

</details>

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
