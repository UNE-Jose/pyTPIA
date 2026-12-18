<div align="right">

<sub>[Inicio](../../../../README.md) · [Estructura](../../../../ESTRUCTURA.md) · [RUP](../../../README.md) [ [Modelo del dominio](../../../00-modelo-del-dominio/README.md) · [Actores y casos de uso](../../01-actores-casos-uso/README.md) · [Priorización](../../02-priorizar-casos-uso/README.md) · [Detalle](../README.md) [ **`verGrupo()`** ] · [Prototipo navegable](../../04-prototipo-navegable/README.md) ] · [Documentación](../../../../docs/README.md)</sub>

</div>

# Planificador inteligente de planes > `verGrupo()`

<div align="center">

**[Información del caso de uso](#información-del-caso-de-uso)** &nbsp;·&nbsp; **[Flujo de eventos](#flujo-de-eventos)** &nbsp;·&nbsp; **[Notas de diseño](#notas-de-diseño-y-trazabilidad)** &nbsp;·&nbsp; **[Referencias](#referencias)**

</div>

Especificación y prototipado del caso de uso `verGrupo()` (lote `L2`, estado: `✅ completado`).

<div align="center">

| ![Especificación de `verGrupo()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/verGrupo/especificacion.svg) |
|-|
| <div align="right"><sup>Código fuente: [especificacion.puml](especificacion.puml)</sup></div> |

</div>

<div align="center">

| Vista Usuario | Vista DuenoGrupo |
|:-:|:-:|
| ![Wireframe `Vista Usuario` de `verGrupo()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/verGrupo/wireframe.svg) | ![Wireframe `Vista DuenoGrupo` de `verGrupo()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/verGrupo/wireframe-dueno.svg) |
| <div align="right"><sup>Código fuente: [wireframes.puml](wireframes.puml)</sup></div> |

</div>

## Información del caso de uso

<div align="center">

| Atributo | Valor |
|-|-|
| **Actor** | `Usuario` (heredado por `AdminGrupo`, `DuenoGrupo` y `Promotor`) |
| **Objetivo** | Consultar la ficha del `Grupo`, sus miembros, administradores y listado integrado de planes (`RF-21`, `D-07`) |
| **Tipo** | Primario, esencial |
| **Nivel** | Objetivo de usuario |

</div>

## Flujo de eventos

### Flujo principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
|:-:|-|
| 1 | `Usuario` selecciona un grupo desde `SESION_INICIADA` (`abrirInicio()`), desde `GRUPOS_ABIERTO` o retorna desde `PLAN_ABIERTO`. |
| 2 | El sistema presenta los datos del `Grupo`, sus roles internos y el listado pasivo de planes del grupo (`D-07`), habilitando las acciones permitidas al rol del actor (incluido retorno directo a `SESION_INICIADA` vía `abrirInicio()`). |

## Notas de diseño y trazabilidad

- **Eliminación de `PLANES_ABIERTO` (`D-07`, `Revision01` sección `4.2`)**: `GRUPO_ABIERTO` integra directamente los planes del grupo y el gobierno del mismo.
- **Acceso directo desde Inicio**: coherente con `abrirInicio()`, un usuario entra directamente a cualquiera de sus grupos (`SESION_INICIADA --> GRUPO_ABIERTO : verGrupo()`) y puede volver directo a `SESION_INICIADA` (`abrirInicio()`).
- **Separación estricta de roles**: las acciones de administración (`actualizarGrupo()`, `invitarGrupo()`, `responderSolicitudGrupo()`, `asignarAdministrador()`, `retirarAdministrador()`, `eliminarGrupo()`) solo están activas para `AdminGrupo`/`DuenoGrupo`.

## Referencias

- [Diagrama de contexto de `Usuario`](../../01-actores-casos-uso/diagramaContextoUsuario.puml) — `SESION_INICIADA` / `GRUPOS_ABIERTO` / `PLAN_ABIERTO --> GRUPO_ABIERTO : verGrupo()` y `GRUPO_ABIERTO --> SESION_INICIADA : abrirInicio()`
- [Diagrama de contexto de `DuenoGrupo`](../../01-actores-casos-uso/diagramaContextoDuenoGrupo.puml) — acciones de gobierno sobre `GRUPO_ABIERTO`
- [Revision01](../../../../docs/sesiones/revision01.md) — sección `4.2` y decisión `D-07`

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
