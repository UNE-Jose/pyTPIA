<div align="right">

<sub>[Inicio](../../../README.md) · [Estructura](../../../ESTRUCTURA.md) · [RUP](../../README.md) [ [Modelo del dominio](../../00-modelo-del-dominio/README.md) · **Actores y casos de uso** · [Priorización](../02-priorizar-casos-uso/README.md) · [Detalle](../03-detalle-casos-uso/README.md) ] · [Documentación](../../../docs/README.md)</sub>

</div>

# Actores y casos de uso

<div align="center">

**[Actores](#actores)** &nbsp;·&nbsp; **[Diagramas de casos de uso](#diagramas-de-casos-de-uso)** &nbsp;·&nbsp; **[Diagrama de contexto](#diagrama-de-contexto)** &nbsp;·&nbsp; **[Nomenclatura y criterios](#nomenclatura-y-criterios)**

</div>

Catálogo de actores, casos de uso agrupados por bloque funcional (**38 casos de uso**) y diagrama de contexto del actor `Usuario`.

## Actores

| Actor | Quién es y qué hace |
|-|-|
| **`UsuarioNoRegistrado`** | Persona antes de iniciar sesión o crear cuenta: puede registrarse (`registrarUsuario()`) e iniciar sesión (`iniciarSesion()`). |
| **`Usuario`** | Miembro registrado del sistema: gestiona su perfil y disponibilidad, crea o participa en grupos, propone y consulta planes y actividades, ejecuta o solicita recomendaciones de IA y valora quedadas realizadas. |
| **`Tiempo`** | Actor temporal que dispara acciones automáticas por el paso del tiempo, sin intervención manual (`editarDia()`, `recomendarPlan()`, `finalizarPlan()`). |

## Diagramas de casos de uso

Organizados en cinco bloques funcionales (`Perfil`, `Grupos`, `Tiempo`, `Planes` y `Actividades`), alineados con el [modelo del dominio](../../00-modelo-del-dominio/README.md) y con las seis agrupaciones del boceto original.

### Bloque Perfil

7 casos de uso: registro, inicio y cierre de sesión, acceso al inicio y gestión del perfil personal (incluidas ubicación habitual, presupuesto máximo y preferencias).

<div align="center">

![Casos de uso · Perfil](../../../images/RUP/01-requisitos/01-actores-casos-uso/actoresCasosUsoPerfil.svg)

<sub>Código fuente: [actoresCasosUsoPerfil.puml](actoresCasosUsoPerfil.puml)</sub>

</div>

### Bloque Grupos

8 casos de uso: consulta, creación, edición, borrado, invitación, unión y salida de grupos de amigos.

<div align="center">

![Casos de uso · Grupos](../../../images/RUP/01-requisitos/01-actores-casos-uso/actoresCasosUsoGrupos.svg)

<sub>Código fuente: [actoresCasosUsoGrupos.puml](actoresCasosUsoGrupos.puml)</sub>

</div>

### Bloque Tiempo

5 casos de uso: gestión de `Calendario` y `Día` (disponibilidad horaria del usuario y actualización temporal automática).

<div align="center">

![Casos de uso · Tiempo](../../../images/RUP/01-requisitos/01-actores-casos-uso/actoresCasosUsoTiempo.svg)

<sub>Código fuente: [actoresCasosUsoTiempo.puml](actoresCasosUsoTiempo.puml)</sub>

</div>

### Bloque Planes

11 casos de uso: propuesta semanal de planes, consulta, edición, adhesión, recomendación multicriterio con IA, confirmación, finalización y valoración posterior.

<div align="center">

![Casos de uso · Planes](../../../images/RUP/01-requisitos/01-actores-casos-uso/actoresCasosUsoPlanes.svg)

<sub>Código fuente: [actoresCasosUsoPlanes.puml](actoresCasosUsoPlanes.puml)</sub>

</div>

### Bloque Actividades

7 casos de uso: gestión de las actividades incluidas en un plan, valoración posterior y recomendación automática de nuevas actividades por la IA.

<div align="center">

![Casos de uso · Actividades](../../../images/RUP/01-requisitos/01-actores-casos-uso/actoresCasosUsoActividades.svg)

<sub>Código fuente: [actoresCasosUsoActividades.puml](actoresCasosUsoActividades.puml)</sub>

</div>

## Diagrama de contexto

Modela los estados de disponibilidad de casos de uso para el actor autenticado (independiente de pantallas concretas o tecnología): cada transición lleva el nombre del caso de uso que la dispara. Pulsa en el diagrama para verlo en grande.

### Usuario

<div align="center">

<a href="../../../images/RUP/01-requisitos/01-actores-casos-uso/diagramaContextoUsuario.svg"><img src="../../../images/RUP/01-requisitos/01-actores-casos-uso/diagramaContextoUsuario.svg" width="100%" alt="Diagrama de contexto · Usuario"></a>

<sub>Código fuente: [diagramaContextoUsuario.puml](diagramaContextoUsuario.puml)</sub>

</div>

Estados: `SESION_CERRADA` · `SESION_INICIADA` · `PERFIL_ABIERTO` · `GRUPOS_ABIERTO` · `GRUPO_ABIERTO` · `CALENDARIO_ABIERTO` · `DIA_ABIERTO` · `PLANES_ABIERTO` · `PLAN_ABIERTO` · `ACTIVIDADES_ABIERTO` · `ACTIVIDAD_ABIERTO`.

## Nomenclatura y criterios

- **Convención `verboEntidad()`**: cada caso de uso se nombra en camelCase con paréntesis respetando los nombres del boceto original (`crearPlan()`, `invitarGrupo()`, `seleccionarDia()`, `valorarActividad()`) y del [modelo del dominio](../../00-modelo-del-dominio/diagramaDeClasesFormal.puml).
- **Consolidación del boceto original (`D-03`, `D-04`)**: se conservan los **28 casos de uso** del boceto inicial, agrupando `Calendario` y `Día` en el bloque `Tiempo`, y añadiendo **10 casos de uso** necesarios para completar la navegación en el diagrama de contexto (`cerrarSesion()`, `abrirInicio()`, `abrirPerfil()`, `verGrupos()`, `consultarPlanes()`, `consultarActividades()`) y el flujo de inteligencia artificial de [`email.txt`](../../../docs/propuesta/email.txt) (`recomendarPlan()`, `confirmarPlan()`, `finalizarPlan()`, `recomendarActividad()`).
- **El motor de IA no es un actor (`D-05`)**: la IA forma parte del sistema y ejecuta su lógica dentro de `recomendarPlan()` y `recomendarActividad()`, disparados por `Usuario` o por `Tiempo` (al cerrarse la ventana semanal de propuestas).

> [!NOTE]
> **Coherencia entre diagramas:** todos los casos de uso del diagrama de contexto pertenecen a los diagramas de casos de uso, y todos los casos de uso de `Usuario` aparecen en `diagramaContextoUsuario.puml` (junto con `iniciarSesion()` desde `SESION_CERRADA`). Quedan fuera del diagrama de contexto el registro (`registrarUsuario()` de `UsuarioNoRegistrado`) y las acciones puramente automáticas del actor `Tiempo` (`editarDia()`, `finalizarPlan()`).

<details>
<summary><b>Boceto original previo a PlantUML</b></summary>
<br>

| Evidencia | Contenido | Enlace |
|-|-|:-:|
| Pizarra inicial | Primer modelo del dominio (6 entidades) y mapa inicial de 28 casos de uso por bloques | [Ver boceto](../../../images/pizarras/bocetoInicial.jpeg) |

</details>

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
