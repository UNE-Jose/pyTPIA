<div align="right">

<sub>[Inicio](../../../README.md) · [Estructura](../../../ESTRUCTURA.md) · [RUP](../../README.md) [ [Modelo del dominio](../../00-modelo-del-dominio/README.md) · [Actores y casos de uso](../01-actores-casos-uso/README.md) · [Priorización](../02-priorizar-casos-uso/README.md) · **Detalle** · [Prototipo navegable](../04-prototipo-navegable/README.md) ] · [Documentación](../../../docs/README.md)</sub>

</div>

# Detalle de casos de uso

<div align="center">

**[Catálogo de casos de uso](#catálogo-de-casos-de-uso)** &nbsp;·&nbsp; **[Estructura por caso de uso](#estructura-por-caso-de-uso)** &nbsp;·&nbsp; **[Convenciones de referencia](#convenciones-de-referencia-sdr--pycelda)**

</div>

Especificación detallada y prototipado Salt de los **48 casos de uso** del planificador inteligente de planes siguiendo la referencia de `26-27-IdSw1-SDR` y `pyCelda`, alineados con los [tres diagramas de contexto](../01-actores-casos-uso/README.md#diagramas-de-contexto) (`Usuario`, `DuenoGrupo`, `Promotor`), el [modelo del dominio v3](../../00-modelo-del-dominio/README.md) y [`Revision01`](../../../docs/sesiones/revision01.md).

> [!TIP]
> **Prototipo navegable interactivo:** puedes recorrer las pantallas conectadas según los permisos de cada rol en [`04-prototipo-navegable/`](../04-prototipo-navegable/README.md) ([`Usuario`](../04-prototipo-navegable/usuario/iniciarSesion.md) · [`DuenoGrupo`](../04-prototipo-navegable/duenoGrupo/iniciarSesion.md) · [`Promotor`](../04-prototipo-navegable/promotor/iniciarSesion.md)).

## Catálogo de casos de uso

<div align="center">

| Lote | Caso de uso | Bloque | Actor | Estado | Ficha |
|:-:|-|-|-|:-:|-|
| `L0` | `abrirInicio()` | Perfil | `Usuario` | ✅ | [Ver detalle](abrirInicio/README.md) |
| `L0` | `crearGrupo()` | Grupos | `Usuario` | ✅ | [Ver detalle](crearGrupo/README.md) |
| `L0` | `crearPlan()` | Planes | `Usuario` | ✅ | [Ver detalle](crearPlan/README.md) |
| `L0` | `recomendarPlan()` | Planes | `Promotor`, `Tiempo` | ✅ | [Ver detalle](recomendarPlan/README.md) |
| `L1` | `registrarUsuario()` | Perfil | `UsuarioNoRegistrado` | ✅ | [Ver detalle](registrarUsuario/README.md) |
| `L1` | `iniciarSesion()` | Perfil | `UsuarioNoRegistrado` | ✅ | [Ver detalle](iniciarSesion/README.md) |
| `L1` | `abrirPerfil()` | Perfil | `Usuario` | ✅ | [Ver detalle](abrirPerfil/README.md) |
| `L1` | `verGrupos()` | Grupos | `Usuario` | ✅ | [Ver detalle](verGrupos/README.md) |
| `L1` | `unirseGrupo()` | Grupos | `Usuario` | ✅ | [Ver detalle](unirseGrupo/README.md) |
| `L1` | `verCalendario()` | Tiempo | `Usuario` | ✅ | [Ver detalle](verCalendario/README.md) |
| `L1` | `actualizarCalendario()` | Tiempo | `Usuario`, `Tiempo` | ✅ | [Ver detalle](actualizarCalendario/README.md) |
| `L1` | `consultarPlanes()` | Planes | `Usuario` | ✅ | [Ver detalle](consultarPlanes/README.md) |
| `L2` | `cerrarSesion()` | Perfil | `Usuario` | ✅ | [Ver detalle](cerrarSesion/README.md) |
| `L2` | `caracterizarUsuario()` | Perfil | `UsuarioNoRegistrado` / `Usuario` (`<<extend>>`/`<<include>>`) | ✅ | [Ver detalle](caracterizarUsuario/README.md) |
| `L2` | `actualizarPerfil()` | Perfil | `Usuario` | ✅ | [Ver detalle](actualizarPerfil/README.md) |
| `L2` | `resetearIntereses()` | Perfil | `Usuario` | ✅ | [Ver detalle](resetearIntereses/README.md) |
| `L2` | `eliminarPerfil()` | Perfil | `Usuario` | ✅ | [Ver detalle](eliminarPerfil/README.md) |
| `L2` | `verGrupo()` | Grupos | `Usuario` | ✅ | [Ver detalle](verGrupo/README.md) |
| `L2` | `actualizarGrupo()` | Grupos | `AdminGrupo` | ✅ | [Ver detalle](actualizarGrupo/README.md) |
| `L2` | `eliminarGrupo()` | Grupos | `DuenoGrupo` | ✅ | [Ver detalle](eliminarGrupo/README.md) |
| `L2` | `invitarGrupo()` | Grupos | `AdminGrupo` | ✅ | [Ver detalle](invitarGrupo/README.md) |
| `L2` | `solicitarUnirseGrupo()` | Grupos | `Usuario` | ✅ | [Ver detalle](solicitarUnirseGrupo/README.md) |
| `L2` | `responderSolicitudGrupo()` | Grupos | `AdminGrupo` | ✅ | [Ver detalle](responderSolicitudGrupo/README.md) |
| `L2` | `asignarAdministrador()` | Grupos | `DuenoGrupo` | ✅ | [Ver detalle](asignarAdministrador/README.md) |
| `L2` | `retirarAdministrador()` | Grupos | `DuenoGrupo` | ✅ | [Ver detalle](retirarAdministrador/README.md) |
| `L2` | `salirGrupo()` | Grupos | `Usuario` | ✅ | [Ver detalle](salirGrupo/README.md) |
| `L2` | `consultarPlan()` | Planes | `Usuario` | ✅ | [Ver detalle](consultarPlan/README.md) |
| `L2` | `editarPlan()` | Planes | `Promotor` | ✅ | [Ver detalle](editarPlan/README.md) |
| `L2` | `designarPromotor()` | Planes | `Promotor` | ✅ | [Ver detalle](designarPromotor/README.md) |
| `L2` | `eliminarPlan()` | Planes | `Promotor` | ✅ | [Ver detalle](eliminarPlan/README.md) |
| `L2` | `unirsePlan()` | Planes | `Usuario` | ✅ | [Ver detalle](unirsePlan/README.md) |
| `L2` | `salirsePlan()` | Planes | `Usuario` | ✅ | [Ver detalle](salirsePlan/README.md) |
| `L2` | `confirmarAsistencia()` | Planes | `Usuario` | ✅ | [Ver detalle](confirmarAsistencia/README.md) |
| `L2` | `indicarPreferenciaPlan()` | Planes | `Usuario` | ✅ | [Ver detalle](indicarPreferenciaPlan/README.md) |
| `L2` | `confirmarPlan()` | Planes | `Promotor`, `Tiempo` | ✅ | [Ver detalle](confirmarPlan/README.md) |
| `L2` | `cancelarPlan()` | Planes | `Promotor`, `Tiempo` | ✅ | [Ver detalle](cancelarPlan/README.md) |
| `L2` | `posponerPlan()` | Planes | `Promotor` | ✅ | [Ver detalle](posponerPlan/README.md) |
| `L2` | `finalizarPlan()` | Planes | `Tiempo` | ✅ | [Ver detalle](finalizarPlan/README.md) |
| `L2` | `valorarPlan()` | Planes | `Usuario` | ✅ | [Ver detalle](valorarPlan/README.md) |
| `L2` | `consultarActividades()` | Actividades | `Usuario` | ✅ | [Ver detalle](consultarActividades/README.md) |
| `L3` | `crearActividad()` | Actividades | `Promotor` | ✅ | [Ver detalle](crearActividad/README.md) |
| `L3` | `seleccionarActividad()` | Actividades | `Usuario` | ✅ | [Ver detalle](seleccionarActividad/README.md) |
| `L3` | `editarActividad()` | Actividades | `Promotor` | ✅ | [Ver detalle](editarActividad/README.md) |
| `L3` | `eliminarActividad()` | Actividades | `Promotor` | ✅ | [Ver detalle](eliminarActividad/README.md) |
| `L3` | `asignarActividad()` | Actividades | `Promotor` | ✅ | [Ver detalle](asignarActividad/README.md) |
| `L3` | `desasignarActividad()` | Actividades | `Promotor` | ✅ | [Ver detalle](desasignarActividad/README.md) |
| `L3` | `valorarActividad()` | Actividades | `Usuario` | ✅ | [Ver detalle](valorarActividad/README.md) |
| `L3` | `recomendarActividad()` | Actividades | `Promotor` | ✅ | [Ver detalle](recomendarActividad/README.md) |

</div>

**Leyenda:** ✅ completado (especificación y wireframes) · 🟡 en curso (falta el wireframe o la ficha) · ⏳ pendiente (sin empezar). Estado actual: **48 completados**, **0 en curso** y **0 pendientes**.

## Estructura por caso de uso

Cada caso de uso se aloja en su carpeta `<nombreCasoUso>/` elaborada a partir de [`plantillaFolder/`](plantillaFolder/README.md), con tres archivos fijos:

| Archivo | Propósito |
|-|-|
| `especificacion.puml` | Diagrama de estados interno del caso de uso (conversación Actor / Sistema y todas las salidas posibles). |
| `wireframes.puml` | Prototipos de interfaz tecnología-agnósticos en PlantUML Salt (`@startsalt`), alineados con la especificación. |
| `README.md` | Ficha del caso de uso: enlaces a los diagramas SVG, tabla `Actor / Objetivo / Tipo / Nivel`, flujo de eventos, notas y referencias. |

Los diagramas `.svg` exportados se guardan en espejo bajo [`images/RUP/01-requisitos/03-detalle-casos-uso/`](../../../images/RUP/01-requisitos/) en su carpeta equivalente `<nombreCasoUso>/`.

## Convenciones de referencia (`SDR` / `pyCelda`)

1. **Especificación primero, wireframe después**: el prototipo no añade botones ni estados que no existan en `especificacion.puml`.
2. **Estados de entrada y salida en `especificacion.puml`**: se usan los nombres exactos de [`diagramaContextoUsuario.puml`](../01-actores-casos-uso/diagramaContextoUsuario.puml), [`diagramaContextoDuenoGrupo.puml`](../01-actores-casos-uso/diagramaContextoDuenoGrupo.puml) y [`diagramaContextoPromotor.puml`](../01-actores-casos-uso/diagramaContextoPromotor.puml), declarando los destinos con sufijo `_SALIDA` (`state ESTADO_SALIDA as "ESTADO"`) para evitar cruces de flechas.
3. **Colores de transición en `especificacion.puml`**:
   - `#green` — camino de éxito.
   - `#red` — fallo de precondición o regla de negocio (`<<choice>>`).
   - `#blue` — cancelación explícita del actor (solo cuando hay confirmación intermedia).
4. **Vocabulario cerrado** para las notas entre Actor y Sistema:

| Actor | Sistema |
|-|-|
| `introduce` | `permite introducir` |
| `solicita introducir` | `permite solicitar` |
| `solicita` | `presenta` / `muestra` / `visualiza` |
| `selecciona` | `presenta selección de` |

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
