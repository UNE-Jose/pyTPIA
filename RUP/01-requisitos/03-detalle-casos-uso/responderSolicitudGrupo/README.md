<div align="right">

<sub>[Inicio](../../../../README.md) · [Estructura](../../../../ESTRUCTURA.md) · [RUP](../../../README.md) [ [Modelo del dominio](../../../00-modelo-del-dominio/README.md) · [Actores y casos de uso](../../01-actores-casos-uso/README.md) · [Priorización](../../02-priorizar-casos-uso/README.md) · [Detalle](../README.md) [ **`responderSolicitudGrupo()`** ] · [Prototipo navegable](../../04-prototipo-navegable/README.md) ] · [Documentación](../../../../docs/README.md)</sub>

</div>

# Planificador inteligente de planes > `responderSolicitudGrupo()`

<div align="center">

**[Información del caso de uso](#información-del-caso-de-uso)** &nbsp;·&nbsp; **[Flujo de eventos](#flujo-de-eventos)** &nbsp;·&nbsp; **[Notas de diseño](#notas-de-diseño-y-trazabilidad)** &nbsp;·&nbsp; **[Referencias](#referencias)**

</div>

Especificación y prototipado del caso de uso `responderSolicitudGrupo()` (lote `L2`, estado: `✅ completado`).

<div align="center">

| ![Especificación de `responderSolicitudGrupo()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/responderSolicitudGrupo/especificacion.svg) |
|-|
| <div align="right"><sup>Código fuente: [especificacion.puml](especificacion.puml)</sup></div> |

</div>

<div align="center">

| ![Wireframe de `responderSolicitudGrupo()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/responderSolicitudGrupo/wireframe.svg) |
|-|
| <div align="right"><sup>Código fuente: [wireframes.puml](wireframes.puml)</sup></div> |

</div>

## Información del caso de uso

<div align="center">

| Atributo | Valor |
|-|-|
| **Actor** | `AdminGrupo` (heredado por `DuenoGrupo`) |
| **Objetivo** | Aceptar o rechazar las solicitudes pendientes enviadas mediante `solicitarUnirseGrupo()` |
| **Tipo** | Primario, esencial |
| **Nivel** | Objetivo de usuario |

</div>

## Flujo de eventos

### Flujo principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
|:-:|-|
| 1 | `AdminGrupo` solicita responder solicitudes desde `GRUPO_ABIERTO`. |
| 2 | El sistema lista las solicitudes pendientes con amigos en común y mensaje. |
| 3 | `AdminGrupo` selecciona aceptar o rechazar; si acepta, incorpora al solicitante al grupo y vuelve a `GRUPO_ABIERTO`. |

### Flujos alternativos y excepciones

| Punto de desviación | Descripción y resolución del sistema |
|-|-|
| Paso 2 (Sin solicitudes pendientes) | Presenta aviso informativo y retorna a `GRUPO_ABIERTO`. |
| Paso 3 (Volver sin responder) | Retorna a `GRUPO_ABIERTO` dejando las solicitudes en espera. |

## Notas de diseño y trazabilidad

- **Responsabilidad del rol `AdminGrupo`**: descargado del `Usuario` estándar tras el modelado de jerarquías de grupo (`AdminGrupo --|> Usuario`).

## Referencias

- [Diagrama de contexto de `DuenoGrupo`](../../01-actores-casos-uso/diagramaContextoDuenoGrupo.puml) — `GRUPO_ABIERTO --> GRUPO_ABIERTO : responderSolicitudGrupo()`
- [`actoresCasosUsoGrupos.puml`](../../01-actores-casos-uso/actoresCasosUsoGrupos.puml) — actor `AdminGrupo`

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
