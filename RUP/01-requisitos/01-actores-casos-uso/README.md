<div align="right">

<sub>[Inicio](../../../README.md) · [Estructura](../../../ESTRUCTURA.md) · [RUP](../../README.md) [ [Modelo del dominio](../../00-modelo-del-dominio/README.md) · **Actores y casos de uso** · [Priorización](../02-priorizar-casos-uso/README.md) · [Detalle](../03-detalle-casos-uso/README.md) ] · [Documentación](../../../docs/README.md)</sub>

</div>

# Actores y casos de uso

<div align="center">

**[Actores](#actores)** &nbsp;·&nbsp; **[Diagramas de casos de uso](#diagramas-de-casos-de-uso)** &nbsp;·&nbsp; **[Diagrama de contexto](#diagrama-de-contexto)** &nbsp;·&nbsp; **[Nomenclatura y criterios](#nomenclatura-y-criterios)**

</div>

Catálogo de actores, casos de uso agrupados por bloque funcional (**41 casos de uso**) y diagrama de contexto del actor `Usuario` actualizados tras [`Revision01`](../../../docs/sesiones/revision01.md).

## Actores

| Actor | Quién es y qué hace |
|-|-|
| **`UsuarioNoRegistrado`** | Persona antes de iniciar sesión o crear cuenta: puede registrarse (`registrarUsuario()`, extensible mediante `caracterizarUsuario()`) e iniciar sesión (`iniciarSesion()`). |
| **`Usuario`** | Miembro registrado del sistema: gestiona su perfil e intereses, su calendario, descubre o participa en grupos (longitud 0 y 1), propone y gestiona planes y actividades, confirma asistencia, ejecuta o recibe recomendaciones de IA y valora quedadas realizadas. |
| **`Tiempo`** | Actor temporal que dispara acciones automáticas por el paso del tiempo, sin intervención manual (`actualizarCalendario()` —incluido el vencimiento de fecha hacia `SIN PLANIFICAR`—, `recomendarPlan()`, `confirmarPlan()`, `finalizarPlan()`). |

## Diagramas de casos de uso

Organizados en cinco bloques funcionales (`Perfil`, `Grupos`, `Tiempo`, `Planes` y `Actividades`), alineados con el [modelo del dominio v3](../../00-modelo-del-dominio/README.md).

### Bloque Perfil

9 casos de uso: registro, caracterización inicial (*cold start*), inicio y cierre de sesión, acceso al inicio y gestión del perfil personal e intereses (`resetearIntereses()`).

<div align="center">

![Casos de uso · Perfil](../../../images/RUP/01-requisitos/01-actores-casos-uso/actoresCasosUsoPerfil.svg)

<sub>Código fuente: [actoresCasosUsoPerfil.puml](actoresCasosUsoPerfil.puml)</sub>

</div>

### Bloque Grupos

9 casos de uso: consulta de grupos propios (longitud 0) y de amigos (longitud 1), creación, edición, borrado, invitación, unión por código/enlace, solicitud de unión (`solicitarUnirseGrupo()`) y salida.

<div align="center">

![Casos de uso · Grupos](../../../images/RUP/01-requisitos/01-actores-casos-uso/actoresCasosUsoGrupos.svg)

<sub>Código fuente: [actoresCasosUsoGrupos.puml](actoresCasosUsoGrupos.puml)</sub>

</div>

### Bloque Tiempo

2 casos de uso: consulta y actualización de `Calendario` (fechas ocupadas, registro automático de planes y evolución temporal tras eliminar `Día` y `crearCalendario()` en `Revision01`).

<div align="center">

![Casos de uso · Tiempo](../../../images/RUP/01-requisitos/01-actores-casos-uso/actoresCasosUsoTiempo.svg)

<sub>Código fuente: [actoresCasosUsoTiempo.puml](actoresCasosUsoTiempo.puml)</sub>

</div>

### Bloque Planes

14 casos de uso: propuesta semanal de planes, consulta, edición (incluidos copromotores y mínimo de asistentes), adhesión, confirmación de asistencia (`confirmarAsistencia()`), recomendación multicriterio con IA, confirmación del plan (`confirmarPlan()`), cancelación (`cancelarPlan()`), posposición (`posponerPlan()`), finalización y valoración posterior.

<div align="center">

![Casos de uso · Planes](../../../images/RUP/01-requisitos/01-actores-casos-uso/actoresCasosUsoPlanes.svg)

<sub>Código fuente: [actoresCasosUsoPlanes.puml](actoresCasosUsoPlanes.puml)</sub>

</div>

### Bloque Actividades

7 casos de uso: gestión de las actividades incluidas en un plan (con estacionalidad), valoración posterior contextualizada al `Plan` y recomendación automática de nuevas actividades por la IA.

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

Estados: `SESION_CERRADA` · `SESION_INICIADA` · `PERFIL_ABIERTO` · `GRUPOS_ABIERTO` · `GRUPO_ABIERTO` · `CALENDARIO_ABIERTO` · `PLAN_ABIERTO` · `ACTIVIDADES_ABIERTO` · `ACTIVIDAD_ABIERTO`.

## Nomenclatura y criterios

- **Convención `verboEntidad()`**: cada caso de uso se nombra en camelCase con paréntesis respetando el boceto original, el [modelo del dominio v3](../../00-modelo-del-dominio/diagramaDeClasesFormal.puml) y los acuerdos de [`Revision01`](../../../docs/sesiones/revision01.md).
- **Evolución desde el boceto original (`D-03`, `D-04`, `D-06`–`D-11`)**: de los 38 casos iniciales se suprimen 3 (`crearCalendario()`, `seleccionarDia()`, `editarDia()`) al absorber `Calendario` la función de `Día`, y se incorporan 6 casos identificados en `Revision01` (`caracterizarUsuario()`, `resetearIntereses()`, `solicitarUnirseGrupo()`, `confirmarAsistencia()`, `cancelarPlan()`, `posponerPlan()`), alcanzando los **41 casos de uso**.
- **Simplificación de estados del contexto (`D-07`, `D-08`)**: se eliminan `DIA_ABIERTO` (tras retirar `Día`) y `PLANES_ABIERTO` (al integrarse la lista de planes del grupo en `GRUPO_ABIERTO` y los planes unidos en `SESION_INICIADA`), se corrige `ACTIVIDAD_ABIERTO` retirando `seleccionarActividad()` y se conserva `ACTIVIDADES_ABIERTO` + `ACTIVIDAD_ABIERTO` conforme a la indicación docente de Masías.
- **El motor de IA no es un actor (`D-05`)**: la IA forma parte del sistema y ejecuta su lógica dentro de `caracterizarUsuario()`, `recomendarPlan()` y `recomendarActividad()`.

> [!NOTE]
> **Coherencia entre diagramas:** todos los casos de uso del diagrama de contexto pertenecen a los diagramas de casos de uso, y todos los casos de uso de `Usuario` aparecen en `diagramaContextoUsuario.puml` (junto con `iniciarSesion()` desde `SESION_CERRADA`). Quedan fuera del diagrama de contexto el registro inicial (`registrarUsuario()` de `UsuarioNoRegistrado`) y las acciones puramente automáticas del actor `Tiempo` (`finalizarPlan()`).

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
