<div align="right">

<sub>[Inicio](../../../README.md) · [Estructura](../../../ESTRUCTURA.md) · [RUP](../../README.md) [ [Modelo del dominio](../../00-modelo-del-dominio/README.md) · [Actores y casos de uso](../01-actores-casos-uso/README.md) · **Priorización** · [Detalle](../03-detalle-casos-uso/README.md) · [Prototipo navegable](../04-prototipo-navegable/README.md) ] · [Documentación](../../../docs/README.md)</sub>

</div>

# Priorización de casos de uso

<div align="center">

**[Criterios](#criterios-de-priorización)** &nbsp;·&nbsp; **[Priorización por lotes](#priorización-por-lotes)**

</div>

Clasificación vigente de los **48 casos de uso** del planificador inteligente de planes (estado: `✅` actualizada con el [modelo del dominio v3](../../00-modelo-del-dominio/README.md), [`Revision01`](../../../docs/sesiones/revision01.md) y el catálogo de [Actores y casos de uso](../01-actores-casos-uso/README.md)). Los casos se organizan en cuatro lotes (`L0`–`L3`) para guiar el trabajo posterior de especificación y prototipado según su relevancia y dependencias.

## Criterios de priorización

A partir de los [actores y casos de uso](../01-actores-casos-uso/README.md) y del [diagrama de contexto de `Usuario`](../01-actores-casos-uso/diagramaContextoUsuario.puml), se sigue exactamente la organización por lotes de referencia de `26-27-IdSw1-SDR` y `pyCelda`:

| Lote | Criterio |
|:-:|-|
| **`L0`** | Casos de uso piloto / calibración, seleccionados para validar de forma temprana el núcleo representativo del sistema. |
| **`L1`** | Casos de uso raíz independientes dentro de la clasificación de dependencias; no dependen de lotes anteriores. |
| **`L2`** | Casos de uso que dependen de funcionalidades del lote `L1`. |
| **`L3`** | Casos de uso que dependen de funcionalidades del lote `L2` (gestión detallada y recomendación IA de actividades sobre un plan). |

El lote `L0` actúa como muestra piloto, no como requisito previo de `L1`. Por ejemplo, `crearGrupo()`, `crearPlan()` y `recomendarPlan()` permiten validar desde el inicio la propuesta grupal y la recomendación multicriterio de IA, mientras que `abrirInicio()` valida el acceso al panel principal del usuario (incluida la vista de planes unidos). Los lotes `L1`–`L3` reflejan el orden de dependencias estructurales del dominio.

## Priorización por lotes

La siguiente tabla recoge la clasificación de los **48 casos de uso** alineada con el catálogo actualizado de [`01-actores-casos-uso/`](../01-actores-casos-uso/README.md).

| **`L0`** · Lote piloto | **`L1`** · Casos raíz | **`L2`** · Dependen de `L1` | **`L3`** · Dependen de `L2` |
|-|-|-|-|
| `abrirInicio()` | `registrarUsuario()` | `cerrarSesion()` | `crearActividad()` |
| `crearGrupo()` | `iniciarSesion()` | `caracterizarUsuario()` | `seleccionarActividad()` |
| `crearPlan()` | `abrirPerfil()` | `actualizarPerfil()` | `editarActividad()` |
| `recomendarPlan()` | `verGrupos()` | `resetearIntereses()` | `eliminarActividad()` |
| | `unirseGrupo()` | `eliminarPerfil()` | `asignarActividad()` |
| | `verCalendario()` | `verGrupo()` | `desasignarActividad()` |
| | `actualizarCalendario()` | `actualizarGrupo()` | `valorarActividad()` |
| | `consultarPlanes()` | `eliminarGrupo()` | `recomendarActividad()` |
| | | `invitarGrupo()` | |
| | | `solicitarUnirseGrupo()` | |
| | | `responderSolicitudGrupo()` | |
| | | `asignarAdministrador()` | |
| | | `retirarAdministrador()` | |
| | | `salirGrupo()` | |
| | | `consultarPlan()` | |
| | | `editarPlan()` | |
| | | `designarPromotor()` | |
| | | `eliminarPlan()` | |
| | | `unirsePlan()` | |
| | | `salirsePlan()` | |
| | | `confirmarAsistencia()` | |
| | | `indicarPreferenciaPlan()` | |
| | | `confirmarPlan()` | |
| | | `cancelarPlan()` | |
| | | `posponerPlan()` | |
| | | `finalizarPlan()` | |
| | | `valorarPlan()` | |
| | | `consultarActividades()` | |

| Lote | Casos de uso |
|:-:|-:|
| `L0` | 4 |
| `L1` | 8 |
| `L2` | 28 |
| `L3` | 8 |
| **Total** | **48** |

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
