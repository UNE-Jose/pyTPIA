<div align="right">

<sub>[Inicio](../README.md) · [Estructura](../ESTRUCTURA.md) · **RUP** [ [Modelo del dominio](00-modelo-del-dominio/README.md) · [Actores y casos de uso](01-requisitos/01-actores-casos-uso/README.md) · [Priorización](01-requisitos/02-priorizar-casos-uso/README.md) · [Detalle](01-requisitos/03-detalle-casos-uso/README.md) ] · [Documentación](../docs/README.md)</sub>

</div>

# RUP · Planificador inteligente de planes

<div align="center">

**[Artefactos](#artefactos-concentradores)** &nbsp;·&nbsp; **[Fases](#fases)** &nbsp;·&nbsp; **[Trazabilidad](#trazabilidad-por-caso-de-uso)**

</div>

Página concentradora de los artefactos de ingeniería del proyecto **pyTPIA**, organizados siguiendo la estructura RUP de `26-27-IdSw1-SDR` y `pyCelda`: cada fuente `.puml` vive aquí junto a su ficha `README.md`, y su imagen `.svg` exportada se refleja en [`images/RUP/`](../images/RUP/).

> [!NOTE]
> El repositorio cubre actualmente la **disciplina de requisitos** (modelo del dominio v3, estados de entidades, actores y casos de uso, diagrama de contexto y priorización) derivada de [`docs/propuesta/`](../docs/propuesta/README.md), [`bocetoInicial.jpeg`](../images/pizarras/bocetoInicial.jpeg) y [`Revision01`](../docs/sesiones/revision01.md), dejando preparada la estructura para detallar los **41 casos de uso** y avanzar hacia Análisis, Diseño y Desarrollo del motor de IA.

## Artefactos concentradores

<div align="center">

| Modelo del dominio | Actores y casos de uso | Contexto | Priorización | Detalle y prototipado | Fases posteriores |
|:-:|:-:|:-:|:-:|:-:|:-:|
| [Modelo del dominio (v3)](00-modelo-del-dominio/README.md) | [Perfil](01-requisitos/01-actores-casos-uso/README.md#bloque-perfil) | [Diagrama de contexto (`Usuario`)](01-requisitos/01-actores-casos-uso/README.md#diagrama-de-contexto) | [Priorización de casos de uso](01-requisitos/02-priorizar-casos-uso/README.md) | [Guía de detalle](01-requisitos/03-detalle-casos-uso/README.md) | Análisis *(pendiente)* |
| [Estados de Plan](00-modelo-del-dominio/estados-entidades/plan.puml) | [Grupos](01-requisitos/01-actores-casos-uso/README.md#bloque-grupos) | — | — | — | Diseño *(pendiente)* |
| [Estados de Actividad](00-modelo-del-dominio/estados-entidades/actividad.puml) | [Tiempo](01-requisitos/01-actores-casos-uso/README.md#bloque-tiempo) | — | — | — | Desarrollo *(pendiente)* |
| [Diagrama de objetos (ejemplo)](00-modelo-del-dominio/README.md#diagrama-de-objetos) | [Planes](01-requisitos/01-actores-casos-uso/README.md#bloque-planes) | — | — | — | — |
| — | [Actividades](01-requisitos/01-actores-casos-uso/README.md#bloque-actividades) | — | — | — | — |

</div>

## Fases

<div align="center">

| Carpeta | Disciplina / actividad | Estado | Contenido |
|-|-|:-:|-|
| [`00-modelo-del-dominio/`](00-modelo-del-dominio/README.md) | Modelo del dominio y estados de entidades | ✅ | `diagramaDeClases.puml`, `diagramaDeClasesFormal.puml` (v3, sin `Día`), `diagramaDeObjetos.puml` y máquinas de estados de `Plan` y `Actividad` |
| [`01-requisitos/01-actores-casos-uso/`](01-requisitos/01-actores-casos-uso/README.md) | Actores, casos de uso y diagrama de contexto | ✅ | 5 diagramas de casos de uso (41 CdU) y `diagramaContextoUsuario.puml` |
| [`01-requisitos/02-priorizar-casos-uso/`](01-requisitos/02-priorizar-casos-uso/README.md) | Priorización de casos de uso | ✅ | Lotes `L0`–`L3` para los 41 casos de uso según relevancia y dependencias |
| [`01-requisitos/03-detalle-casos-uso/`](01-requisitos/03-detalle-casos-uso/README.md) | Detalle y prototipado de casos de uso | ⏳ | Pendiente de iniciar (`plantillaFolder/` preparada para los 41 CdU) |

</div>

> [!TIP]
> La [priorización de casos de uso](01-requisitos/02-priorizar-casos-uso/README.md) organiza los casos por lotes (`L0`–`L3`) siguiendo la convención de `SDR` y `pyCelda`. Consulta [`ESTRUCTURA.md`](../ESTRUCTURA.md) para ver cómo escalará el repositorio hacia `02-analisis/`, `03-diseño/` y `04-desarrollo/`.

## Trazabilidad por caso de uso

Inventario de los **41 casos de uso** recogidos en los diagramas de [`01-actores-casos-uso/`](01-requisitos/01-actores-casos-uso/README.md).

`✅` incluido en el artefacto · `🟡` en curso · `⏳` pendiente de elaborar · `—` no aplica en esta etapa.

<details open>
<summary><b>Matriz completa por bloque</b> (41 casos de uso)</summary>
<br>

| Bloque | Caso de uso | Actor principal | Actores y CdU | Contexto | Detalle | Análisis / Diseño |
|-|-|-|:-:|:-:|:-:|:-:|
| **Perfil** | `registrarUsuario()` | `UsuarioNoRegistrado` | ✅ | — | ⏳ | — |
| **Perfil** | `caracterizarUsuario()` | `Usuario` | ✅ | ✅ | ⏳ | — |
| **Perfil** | `iniciarSesion()` | `UsuarioNoRegistrado` | ✅ | ✅ | ⏳ | — |
| **Perfil** | `cerrarSesion()` | `Usuario` | ✅ | ✅ | ⏳ | — |
| **Perfil** | `abrirInicio()` | `Usuario` | ✅ | ✅ | ⏳ | — |
| **Perfil** | `abrirPerfil()` | `Usuario` | ✅ | ✅ | ⏳ | — |
| **Perfil** | `actualizarPerfil()` | `Usuario` | ✅ | ✅ | ⏳ | — |
| **Perfil** | `resetearIntereses()` | `Usuario` | ✅ | ✅ | ⏳ | — |
| **Perfil** | `eliminarPerfil()` | `Usuario` | ✅ | ✅ | ⏳ | — |
| **Grupos** | `verGrupos()` | `Usuario` | ✅ | ✅ | ⏳ | — |
| **Grupos** | `crearGrupo()` | `Usuario` | ✅ | ✅ | ⏳ | — |
| **Grupos** | `verGrupo()` | `Usuario` | ✅ | ✅ | ⏳ | — |
| **Grupos** | `actualizarGrupo()` | `Usuario` | ✅ | ✅ | ⏳ | — |
| **Grupos** | `eliminarGrupo()` | `Usuario` | ✅ | ✅ | ⏳ | — |
| **Grupos** | `invitarGrupo()` | `Usuario` | ✅ | ✅ | ⏳ | — |
| **Grupos** | `unirseGrupo()` | `Usuario` | ✅ | ✅ | ⏳ | — |
| **Grupos** | `solicitarUnirseGrupo()` | `Usuario` | ✅ | ✅ | ⏳ | — |
| **Grupos** | `salirGrupo()` | `Usuario` | ✅ | ✅ | ⏳ | — |
| **Tiempo** | `verCalendario()` | `Usuario` | ✅ | ✅ | ⏳ | — |
| **Tiempo** | `actualizarCalendario()` | `Usuario`, `Tiempo` | ✅ | ✅ | ⏳ | — |
| **Planes** | `consultarPlanes()` | `Usuario` | ✅ | ✅ | ⏳ | — |
| **Planes** | `crearPlan()` | `Usuario` | ✅ | ✅ | ⏳ | — |
| **Planes** | `consultarPlan()` | `Usuario` | ✅ | ✅ | ⏳ | — |
| **Planes** | `editarPlan()` | `Usuario` | ✅ | ✅ | ⏳ | — |
| **Planes** | `eliminarPlan()` | `Usuario` | ✅ | ✅ | ⏳ | — |
| **Planes** | `unirsePlan()` | `Usuario` | ✅ | ✅ | ⏳ | — |
| **Planes** | `salirsePlan()` | `Usuario` | ✅ | ✅ | ⏳ | — |
| **Planes** | `confirmarAsistencia()` | `Usuario` | ✅ | ✅ | ⏳ | — |
| **Planes** | `recomendarPlan()` | `Usuario`, `Tiempo` | ✅ | ✅ | ⏳ | — |
| **Planes** | `confirmarPlan()` | `Usuario`, `Tiempo` | ✅ | ✅ | ⏳ | — |
| **Planes** | `cancelarPlan()` | `Usuario` | ✅ | ✅ | ⏳ | — |
| **Planes** | `posponerPlan()` | `Usuario` | ✅ | ✅ | ⏳ | — |
| **Planes** | `finalizarPlan()` | `Tiempo` | ✅ | — | ⏳ | — |
| **Planes** | `valorarPlan()` | `Usuario` | ✅ | ✅ | ⏳ | — |
| **Actividades** | `consultarActividades()` | `Usuario` | ✅ | ✅ | ⏳ | — |
| **Actividades** | `crearActividad()` | `Usuario` | ✅ | ✅ | ⏳ | — |
| **Actividades** | `seleccionarActividad()` | `Usuario` | ✅ | ✅ | ⏳ | — |
| **Actividades** | `editarActividad()` | `Usuario` | ✅ | ✅ | ⏳ | — |
| **Actividades** | `eliminarActividad()` | `Usuario` | ✅ | ✅ | ⏳ | — |
| **Actividades** | `valorarActividad()` | `Usuario` | ✅ | ✅ | ⏳ | — |
| **Actividades** | `recomendarActividad()` | `Usuario` | ✅ | ✅ | ⏳ | — |

</details>

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
