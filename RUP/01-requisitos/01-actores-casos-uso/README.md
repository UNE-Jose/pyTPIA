<div align="right">

<sub>[Inicio](../../../README.md) · [Estructura](../../../ESTRUCTURA.md) · [RUP](../../README.md) [ [Modelo del dominio](../../00-modelo-del-dominio/README.md) · **Actores y casos de uso** · [Priorización](../02-priorizar-casos-uso/README.md) · [Detalle](../03-detalle-casos-uso/README.md) ] · [Documentación](../../../docs/README.md)</sub>

</div>

# Actores y casos de uso

<div align="center">

**[Actores](#actores)** &nbsp;·&nbsp; **[Diagramas de casos de uso](#diagramas-de-casos-de-uso)** &nbsp;·&nbsp; **[Diagrama de contexto](#diagrama-de-contexto)** &nbsp;·&nbsp; **[Nomenclatura y criterios](#nomenclatura-y-criterios)**

</div>

Catálogo de actores, jerarquía de roles, casos de uso agrupados por bloque funcional (**48 casos de uso**) y diagrama de contexto del actor `Usuario` actualizados tras el [modelo del dominio v3](../../00-modelo-del-dominio/README.md) y [`Revision01`](../../../docs/sesiones/revision01.md).

## Actores

| Actor | Herencia | Quién es y qué hace |
|-|:-:|-|
| **`UsuarioNoRegistrado`** | — | Persona antes de autenticarse: se registra (`registrarUsuario()`, extensible con `caracterizarUsuario()`) e inicia sesión (`iniciarSesion()`). |
| **`Usuario`** | — | Miembro autenticado del sistema: gestiona perfil e intereses, calendario personal (`Calendario`), descubrimiento y pertenencia a grupos (longitud `0` y `1`), adhesión a planes, confirmación de asistencia (`confirmarAsistencia()`), preferencias previas (`indicarPreferenciaPlan()`) y valoraciones posteriores (`valorarPlan()`, `valorarActividad()`). |
| **`AdminGrupo`** | `Usuario` | Administrador designado de un `Grupo`: actualiza configuración del grupo (`actualizarGrupo()`), invita miembros (`invitarGrupo()`) y responde solicitudes de acceso (`responderSolicitudGrupo()`). |
| **`DuenoGrupo`** | `AdminGrupo` | Creador y dueño (`1`) del `Grupo`: conserva las capacidades de administración y gestiona en exclusiva la designación/retirada de administradores (`asignarAdministrador()`, `retirarAdministrador()`) y la eliminación del grupo (`eliminarGrupo()`). |
| **`Promotor`** | `Usuario` | Miembro que promueve un `Plan` (y copromotores designados mediante `designarPromotor()`): edita o elimina el plan, lanza recomendaciones IA o manuales (`recomendarPlan()`, `recomendarActividad()`), crea/edita/asigna o desasigna actividades (`asignarActividad()`, `desasignarActividad()`), confirma, pospone o cancela el plan. |
| **`Tiempo`** | — | Actor temporal automático: actualiza calendario y vencimientos (`actualizarCalendario()`), dispara recomendaciones o cierres por fecha (`recomendarPlan()`, `confirmarPlan()`, `cancelarPlan()`) y finaliza planes tras su hora de fin (`finalizarPlan()`). |

## Diagramas de casos de uso

Organizados en cinco bloques funcionales (`Perfil`, `Grupos`, `Tiempo`, `Planes` y `Actividades`), alineados con el [modelo del dominio v3](../../00-modelo-del-dominio/README.md).

### Bloque Perfil

9 casos de uso: registro, caracterización inicial (*cold start*), inicio y cierre de sesión, acceso al inicio y gestión del perfil personal e intereses (`resetearIntereses()`).

<div align="center">

![Casos de uso · Perfil](../../../images/RUP/01-requisitos/01-actores-casos-uso/actoresCasosUsoPerfil.svg)

<sub>Código fuente: [actoresCasosUsoPerfil.puml](actoresCasosUsoPerfil.puml)</sub>

</div>

### Bloque Grupos

12 casos de uso: consulta de grupos propios (longitud 0) y de amigos (longitud 1), creación, acceso por invitación o solicitud, salida, administración (`actualizarGrupo()`, `invitarGrupo()`, `responderSolicitudGrupo()`) y gobierno del dueño (`asignarAdministrador()`, `retirarAdministrador()`, `eliminarGrupo()`).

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

16 casos de uso: consulta, propuesta (`crearPlan()`), edición (incluido mínimo de asistentes y `designarPromotor()`), adhesión, confirmación de asistencia (`confirmarAsistencia()`), preferencia previa (`indicarPreferenciaPlan()`), recomendación IA/manual, confirmación, cancelación (`cancelarPlan()`), posposición (`posponerPlan()`), finalización y valoración posterior.

<div align="center">

![Casos de uso · Planes](../../../images/RUP/01-requisitos/01-actores-casos-uso/actoresCasosUsoPlanes.svg)

<sub>Código fuente: [actoresCasosUsoPlanes.puml](actoresCasosUsoPlanes.puml)</sub>

</div>

### Bloque Actividades

9 casos de uso: consulta (`consultarActividades()`, `seleccionarActividad()`), creación/edición/borrado, asignación y desasignación al `Plan` (`asignarActividad()`, `desasignarActividad()`, alineados con `ACTIVIDAD ACTIVA`), valoración posterior ligada al `Plan` y recomendación por IA.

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

- **Convención `verboEntidad()` y estilo `pyCelda`**: cada caso de uso se nombra en camelCase con paréntesis tomando el sustantivo del [modelo del dominio v3](../../00-modelo-del-dominio/diagramaDeClasesFormal.puml) y los acuerdos de [`Revision01`](../../../docs/sesiones/revision01.md); todos los diagramas emplean `!theme plain` y `linetype polyline`.
- **Evolución hasta 48 casos de uso (`D-03`–`D-11`)**: frente a los 38 casos iniciales se suprimieron 3 (`crearCalendario()`, `seleccionarDia()`, `editarDia()` al desaparecer `Día`), se sumaron 6 en `Revision01` (`caracterizarUsuario()`, `resetearIntereses()`, `solicitarUnirseGrupo()`, `confirmarAsistencia()`, `cancelarPlan()`, `posponerPlan()`) y se añadieron 7 para cubrir sin huecos los roles `AdminGrupo`/`DuenoGrupo`/`Promotor`, la preferencia previa y la Opción A de `Actividad` (`responderSolicitudGrupo()`, `asignarAdministrador()`, `retirarAdministrador()`, `indicarPreferenciaPlan()`, `designarPromotor()`, `asignarActividad()`, `desasignarActividad()`).
- **Simplificación de estados del contexto (`D-07`, `D-08`)**: se eliminan `DIA_ABIERTO` y `PLANES_ABIERTO`, se retira `seleccionarActividad()` de las acciones internas de `ACTIVIDAD_ABIERTO` (dejándola solo como entrada desde `ACTIVIDADES_ABIERTO`) y se conserva `ACTIVIDADES_ABIERTO` + `ACTIVIDAD_ABIERTO` conforme a la indicación docente de Masías.
- **El motor de IA no es un actor (`D-05`)**: la IA forma parte del sistema y ejecuta su lógica dentro de `caracterizarUsuario()`, `recomendarPlan()` y `recomendarActividad()`.

> [!NOTE]
> **Coherencia entre diagramas:** los `46` casos de uso interactivos de `Usuario` (y sus roles especializados `AdminGrupo`, `DuenoGrupo` y `Promotor`) aparecen reflejados en [`diagramaContextoUsuario.puml`](diagramaContextoUsuario.puml) (junto con `iniciarSesion()` desde `SESION_CERRADA`). Quedan fuera del diagrama de contexto el registro inicial (`registrarUsuario()` de `UsuarioNoRegistrado`) y la transición automática puramente temporal (`finalizarPlan()` de `Tiempo`). La clasificación de estos `48` casos de uso en lotes `L0`–`L3` se mantiene sincronizada en [Priorización](../02-priorizar-casos-uso/README.md).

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
