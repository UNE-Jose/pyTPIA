<div align="right">

<sub>[Inicio](../../../../README.md) · [Estructura](../../../../ESTRUCTURA.md) · [RUP](../../../README.md) [ [Modelo del dominio](../../../00-modelo-del-dominio/README.md) · [Actores y casos de uso](../../01-actores-casos-uso/README.md) · [Priorización](../../02-priorizar-casos-uso/README.md) · [Detalle](../README.md) [ **`verGrupos()`** ] · [Prototipo navegable](../../04-prototipo-navegable/README.md) ] · [Documentación](../../../../docs/README.md)</sub>

</div>

# Planificador inteligente de planes > `verGrupos()`

<div align="center">

**[Información del caso de uso](#información-del-caso-de-uso)** &nbsp;·&nbsp; **[Flujo de eventos](#flujo-de-eventos)** &nbsp;·&nbsp; **[Notas de diseño](#notas-de-diseño-y-trazabilidad)** &nbsp;·&nbsp; **[Referencias](#referencias)**

</div>

Especificación y prototipado del caso de uso `verGrupos()` (lote `L1`, estado: `✅ completado`).

<div align="center">

| ![Especificación de `verGrupos()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/verGrupos/especificacion.svg) |
|-|
| <div align="right"><sup>Código fuente: [especificacion.puml](especificacion.puml)</sup></div> |

</div>

<div align="center">

| ![Wireframe de `verGrupos()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/verGrupos/wireframe.svg) |
|-|
| <div align="right"><sup>Código fuente: [wireframes.puml](wireframes.puml)</sup></div> |

</div>

## Información del caso de uso

<div align="center">

| Atributo | Valor |
|-|-|
| **Actor** | `Usuario` (heredado por `AdminGrupo`, `DuenoGrupo` y `Promotor`) |
| **Objetivo** | Consultar los grupos propios (longitud `0`) y los grupos de amigos (longitud `1`), habilitando creación, acceso y solicitudes (`RF-19`) |
| **Tipo** | Primario, esencial |
| **Nivel** | Objetivo de usuario |

</div>

## Flujo de eventos

### Flujo principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
|:-:|-|
| 1 | `Usuario` solicita ver grupos desde `SESION_INICIADA` o `GRUPO_ABIERTO`. |
| 2 | El sistema muestra los grupos propios (`longitud 0`) y los de amigos (`longitud 1`, `RF-19`), habilitando creación, acceso por código y solicitudes. |

## Notas de diseño y trazabilidad

- **Visibilidad de longitud `0` y `1` (`RF-19`)**: sigue literalmente la propuesta del revisor en `Revision01` sección `4.1`. Aunque en `SESION_INICIADA` ya aparecen tus grupos de longitud `0` con acceso rápido vía `verGrupo()`, `verGrupos()` despliega el directorio completo junto con el descubrimiento de grupos de amigos (`longitud 1`), creación (`crearGrupo()`), unión por código (`unirseGrupo()`) y solicitudes (`solicitarUnirseGrupo()`).
- **Permisos por rol**: el botón `[Eliminar]` solo aplica en el contexto de `DuenoGrupo` (`diagramaContextoDuenoGrupo.puml`).

## Referencias

- [Diagrama de contexto de `Usuario`](../../01-actores-casos-uso/diagramaContextoUsuario.puml) — `SESION_INICIADA` / `GRUPO_ABIERTO --> GRUPOS_ABIERTO : verGrupos()`
- [Diagrama de contexto de `DuenoGrupo`](../../01-actores-casos-uso/diagramaContextoDuenoGrupo.puml) — `eliminarGrupo()` en `GRUPOS_ABIERTO`
- [`actoresCasosUsoGrupos.puml`](../../01-actores-casos-uso/actoresCasosUsoGrupos.puml) — bloque `Grupos`
- [Revision01](../../../../docs/sesiones/revision01.md) — `RF-19`, sección `4.1`

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
