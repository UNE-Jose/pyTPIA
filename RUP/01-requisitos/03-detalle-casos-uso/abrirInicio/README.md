<div align="right">

<sub>[Inicio](../../../../README.md) · [Estructura](../../../../ESTRUCTURA.md) · [RUP](../../../README.md) [ [Modelo del dominio](../../../00-modelo-del-dominio/README.md) · [Actores y casos de uso](../../01-actores-casos-uso/README.md) · [Priorización](../../02-priorizar-casos-uso/README.md) · [Detalle](../README.md) [ **`abrirInicio()`** ] · [Prototipo navegable](../../04-prototipo-navegable/README.md) ] · [Documentación](../../../../docs/README.md)</sub>

</div>

# Planificador inteligente de planes > `abrirInicio()`

<div align="center">

**[Información del caso de uso](#información-del-caso-de-uso)** &nbsp;·&nbsp; **[Flujo de eventos](#flujo-de-eventos)** &nbsp;·&nbsp; **[Notas de diseño](#notas-de-diseño-y-trazabilidad)** &nbsp;·&nbsp; **[Referencias](#referencias)**

</div>

Especificación y prototipado del caso de uso `abrirInicio()` (lote `L0`, estado: `✅ completado`).

<div align="center">

| ![Especificación de `abrirInicio()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/abrirInicio/especificacion.svg) |
|-|
| <div align="right"><sup>Código fuente: [especificacion.puml](especificacion.puml)</sup></div> |

</div>

<div align="center">

| ![Wireframe de `abrirInicio()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/abrirInicio/wireframe.svg) |
|-|
| <div align="right"><sup>Código fuente: [wireframes.puml](wireframes.puml)</sup></div> |

</div>

## Información del caso de uso

<div align="center">

| Atributo | Valor |
|-|-|
| **Actor** | `Usuario` (heredado por `AdminGrupo`, `DuenoGrupo` y `Promotor`) |
| **Objetivo** | Mostrar el panel principal (`SESION_INICIADA`) con los accesos de navegación, tus grupos propios (`longitud 0`) y el listado personal de planes unidos (`RF-21`) |
| **Tipo** | Primario, esencial |
| **Nivel** | Subfunción |

</div>

## Flujo de eventos

### Flujo principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
|:-:|-|
| 1 | `Usuario` solicita volver al inicio desde `PERFIL_ABIERTO`, `GRUPOS_ABIERTO`, `GRUPO_ABIERTO`, `CALENDARIO_ABIERTO` o `PLAN_ABIERTO` (o aterriza tras `iniciarSesion()`). |
| 2 | El sistema carga el panel `SESION_INICIADA` mostrando tus grupos propios (`verGrupo()` directo en cada fila), el listado pasivo de planes unidos (`consultarPlanes()` implícito) y los accesos directos permitidos. |

## Notas de diseño y trazabilidad

- **Hub sin auto-bucles (`SDR` / `pyCelda`)**: `SESION_INICIADA` no tiene auto-bucles; presenta directamente tus grupos propios (`longitud 0`) y tus planes unidos (`RF-21`, `D-07`), permitiendo abrir un grupo con `verGrupo()`, un plan con `consultarPlan()`, o expandir el catálogo completo (incluidos grupos de longitud `1`) con `verGrupos()`.
- **Botones estrictamente alineados**: solo muestra `Perfil`, `Grupos`, `Calendario`, `Cerrar sesión`, `Ver grupo` sobre cada grupo y `Consultar plan` sobre cada fila de plan.

## Referencias

- [Diagrama de contexto de `Usuario`](../../01-actores-casos-uso/diagramaContextoUsuario.puml) — retornos a `SESION_INICIADA` mediante `abrirInicio()`
- [`actoresCasosUsoPerfil.puml`](../../01-actores-casos-uso/actoresCasosUsoPerfil.puml) — bloque `Perfil`
- [Priorización de casos de uso](../../02-priorizar-casos-uso/README.md) — clasificado en el lote piloto `L0`
- [Revision01](../../../../docs/sesiones/revision01.md) — requisito `RF-21` y decisión `D-07`

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
