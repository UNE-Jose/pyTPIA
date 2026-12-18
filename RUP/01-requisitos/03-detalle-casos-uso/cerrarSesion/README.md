<div align="right">

<sub>[Inicio](../../../../README.md) · [Estructura](../../../../ESTRUCTURA.md) · [RUP](../../../README.md) [ [Modelo del dominio](../../../00-modelo-del-dominio/README.md) · [Actores y casos de uso](../../01-actores-casos-uso/README.md) · [Priorización](../../02-priorizar-casos-uso/README.md) · [Detalle](../README.md) [ **`cerrarSesion()`** ] · [Prototipo navegable](../../04-prototipo-navegable/README.md) ] · [Documentación](../../../../docs/README.md)</sub>

</div>

# Planificador inteligente de planes > `cerrarSesion()`

<div align="center">

**[Información del caso de uso](#información-del-caso-de-uso)** &nbsp;·&nbsp; **[Flujo de eventos](#flujo-de-eventos)** &nbsp;·&nbsp; **[Notas de diseño](#notas-de-diseño-y-trazabilidad)** &nbsp;·&nbsp; **[Referencias](#referencias)**

</div>

Especificación y prototipado del caso de uso `cerrarSesion()` (lote `L2`, estado: `✅ completado`).

<div align="center">

| ![Especificación de `cerrarSesion()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/cerrarSesion/especificacion.svg) |
|-|
| <div align="right"><sup>Código fuente: [especificacion.puml](especificacion.puml)</sup></div> |

</div>

<div align="center">

| ![Wireframe de `cerrarSesion()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/cerrarSesion/wireframe.svg) |
|-|
| <div align="right"><sup>Código fuente: [wireframes.puml](wireframes.puml)</sup></div> |

</div>

## Información del caso de uso

<div align="center">

| Atributo | Valor |
|-|-|
| **Actor** | `Usuario` (heredado por `AdminGrupo`, `DuenoGrupo` y `Promotor`) |
| **Objetivo** | Finalizar la sesión activa del usuario y retornar al estado `SESION_CERRADA` |
| **Tipo** | Secundario, esencial |
| **Nivel** | Subfunción |

</div>

## Flujo de eventos

### Flujo principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
|:-:|-|
| 1 | `Usuario` solicita cerrar sesión desde `SESION_INICIADA`. |
| 2 | El sistema invalida la sesión actual y presenta la vista inicial de acceso (`SESION_CERRADA`). |

## Notas de diseño y trazabilidad

- **Correspondencia con el contexto**: único retorno directo `SESION_INICIADA --> SESION_CERRADA : cerrarSesion()` en los tres diagramas de contexto.

## Referencias

- [Diagrama de contexto de `Usuario`](../../01-actores-casos-uso/diagramaContextoUsuario.puml) — `SESION_INICIADA --> SESION_CERRADA : cerrarSesion()`
- [`actoresCasosUsoPerfil.puml`](../../01-actores-casos-uso/actoresCasosUsoPerfil.puml) — bloque `Perfil`
- [Priorización de casos de uso](../../02-priorizar-casos-uso/README.md) — clasificado en el lote `L2`

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
