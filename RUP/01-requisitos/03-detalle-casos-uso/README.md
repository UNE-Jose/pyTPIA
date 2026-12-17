<div align="right">

<sub>[Inicio](../../../README.md) · [Estructura](../../../ESTRUCTURA.md) · [RUP](../../README.md) [ [Modelo del dominio](../../00-modelo-del-dominio/README.md) · [Actores y casos de uso](../01-actores-casos-uso/README.md) · [Priorización](../02-priorizar-casos-uso/README.md) · **Detalle** ] · [Documentación](../../../docs/README.md)</sub>

</div>

# Detalle de casos de uso

<div align="center">

**[Catálogo preparado](#catálogo-de-casos-de-uso)** &nbsp;·&nbsp; **[Estructura por caso de uso](#estructura-por-caso-de-uso)** &nbsp;·&nbsp; **[Convenciones de referencia](#convenciones-de-referencia-sdr--pycelda)**

</div>

Convenciones, estructura de carpetas y reglas de especificación y prototipado preparadas para detallar los **41 casos de uso** siguiendo la referencia de `26-27-IdSw1-SDR` y `pyCelda` (estado: `⏳` pendiente de iniciar por el lote `L0`).

> [!NOTE]
> **Siguiente fase (`L0`).** Una vez estabilizados los artefactos tras [`Revision01`](../../../docs/sesiones/revision01.md), cada caso de uso se detallará dentro de su carpeta `<nombreCasoUso>/` a partir de [`plantillaFolder/`](plantillaFolder/README.md), empezando por el lote piloto `L0`.

## Catálogo de casos de uso

<div align="center">

| Lote | Caso de uso | Actor | Estado | Ficha |
|:-:|-|-|:-:|-|
| `L0` | `abrirInicio()` | `Usuario` | ⏳ | — |
| `L0` | `crearGrupo()` | `Usuario` | ⏳ | — |
| `L0` | `crearPlan()` | `Usuario` | ⏳ | — |
| `L0` | `recomendarPlan()` | `Usuario`, `Tiempo` | ⏳ | — |
| `L1` | `registrarUsuario()` | `UsuarioNoRegistrado` | ⏳ | — |
| `L1` | `iniciarSesion()` | `UsuarioNoRegistrado` | ⏳ | — |
| `L1` | `abrirPerfil()` | `Usuario` | ⏳ | — |
| `L1` | `verGrupos()` | `Usuario` | ⏳ | — |
| `L1` | `unirseGrupo()` | `Usuario` | ⏳ | — |
| `L1` | `verCalendario()` | `Usuario` | ⏳ | — |
| `L1` | `actualizarCalendario()` | `Usuario`, `Tiempo` | ⏳ | — |
| `L1` | `consultarPlanes()` | `Usuario` | ⏳ | — |
| `L2` | `cerrarSesion()` | `Usuario` | ⏳ | — |
| `L2` | `caracterizarUsuario()` | `Usuario` | ⏳ | — |
| `L2` | `actualizarPerfil()` | `Usuario` | ⏳ | — |
| `L2` | `resetearIntereses()` | `Usuario` | ⏳ | — |
| `L2` | `eliminarPerfil()` | `Usuario` | ⏳ | — |
| `L2` | `verGrupo()` | `Usuario` | ⏳ | — |
| `L2` | `actualizarGrupo()` | `Usuario` | ⏳ | — |
| `L2` | `eliminarGrupo()` | `Usuario` | ⏳ | — |
| `L2` | `invitarGrupo()` | `Usuario` | ⏳ | — |
| `L2` | `solicitarUnirseGrupo()` | `Usuario` | ⏳ | — |
| `L2` | `salirGrupo()` | `Usuario` | ⏳ | — |
| `L2` | `consultarPlan()` | `Usuario` | ⏳ | — |
| `L2` | `editarPlan()` | `Usuario` | ⏳ | — |
| `L2` | `eliminarPlan()` | `Usuario` | ⏳ | — |
| `L2` | `unirsePlan()` | `Usuario` | ⏳ | — |
| `L2` | `salirsePlan()` | `Usuario` | ⏳ | — |
| `L2` | `confirmarAsistencia()` | `Usuario` | ⏳ | — |
| `L2` | `confirmarPlan()` | `Usuario`, `Tiempo` | ⏳ | — |
| `L2` | `cancelarPlan()` | `Usuario` | ⏳ | — |
| `L2` | `posponerPlan()` | `Usuario` | ⏳ | — |
| `L2` | `finalizarPlan()` | `Tiempo` | ⏳ | — |
| `L2` | `valorarPlan()` | `Usuario` | ⏳ | — |
| `L2` | `consultarActividades()` | `Usuario` | ⏳ | — |
| `L3` | `crearActividad()` | `Usuario` | ⏳ | — |
| `L3` | `seleccionarActividad()` | `Usuario` | ⏳ | — |
| `L3` | `editarActividad()` | `Usuario` | ⏳ | — |
| `L3` | `eliminarActividad()` | `Usuario` | ⏳ | — |
| `L3` | `valorarActividad()` | `Usuario` | ⏳ | — |
| `L3` | `recomendarActividad()` | `Usuario` | ⏳ | — |

</div>

**Leyenda:** ✅ completado (especificación y wireframes) · 🟡 en curso (falta el wireframe o la ficha) · ⏳ pendiente (sin empezar). Estado actual: **0 completados**, **0 en curso** y **41 pendientes**.

## Estructura por caso de uso

Para iniciar un nuevo caso de uso, copia la carpeta plantilla [`plantillaFolder/`](plantillaFolder/README.md) como `<nombreCasoUso>/` aquí dentro, sustituye los marcadores entre `<ANGULOS>` y elimina los bloques opcionales que no apliquen. Cada carpeta mantiene tres archivos fijos:

| Archivo | Propósito |
|-|-|
| `especificacion.puml` | Diagrama de estados interno del caso de uso (conversación Actor / Sistema y todas las salidas posibles). |
| `wireframes.puml` | Prototipos de interfaz tecnología-agnósticos en PlantUML Salt (`@startsalt`), alineados con la especificación. |
| `README.md` | Ficha del caso de uso: enlaces a los diagramas SVG, tabla `Actor / Objetivo / Tipo / Nivel`, flujo de eventos *(opcional)* y referencias. |

Los diagramas `.svg` exportados se guardan en espejo bajo [`images/RUP/01-requisitos/`](../../../images/RUP/01-requisitos/) en su carpeta equivalente `03-detalle-casos-uso/<nombreCasoUso>/`.

## Convenciones de referencia (`SDR` / `pyCelda`)

1. **Especificación primero, wireframe después**: el prototipo no añade botones ni estados que no existan en `especificacion.puml`.
2. **Estados de entrada y salida en `especificacion.puml`**: usa los nombres reales de `diagramaContextoUsuario.puml`, declarando los destinos con sufijo `_SALIDA` (`state ESTADO_SALIDA as "ESTADO"`) para evitar cruces de flechas.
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
