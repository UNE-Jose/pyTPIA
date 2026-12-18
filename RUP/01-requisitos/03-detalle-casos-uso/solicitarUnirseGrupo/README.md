<div align="right">

<sub>[Inicio](../../../../README.md) · [Estructura](../../../../ESTRUCTURA.md) · [RUP](../../../README.md) [ [Modelo del dominio](../../../00-modelo-del-dominio/README.md) · [Actores y casos de uso](../../01-actores-casos-uso/README.md) · [Priorización](../../02-priorizar-casos-uso/README.md) · [Detalle](../README.md) [ **`solicitarUnirseGrupo()`** ] · [Prototipo navegable](../../04-prototipo-navegable/README.md) ] · [Documentación](../../../../docs/README.md)</sub>

</div>

# Planificador inteligente de planes > `solicitarUnirseGrupo()`

<div align="center">

**[Información del caso de uso](#información-del-caso-de-uso)** &nbsp;·&nbsp; **[Flujo de eventos](#flujo-de-eventos)** &nbsp;·&nbsp; **[Notas de diseño](#notas-de-diseño-y-trazabilidad)** &nbsp;·&nbsp; **[Referencias](#referencias)**

</div>

Especificación y prototipado del caso de uso `solicitarUnirseGrupo()` (lote `L2`, estado: `✅ completado`).

<div align="center">

| ![Especificación de `solicitarUnirseGrupo()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/solicitarUnirseGrupo/especificacion.svg) |
|-|
| <div align="right"><sup>Código fuente: [especificacion.puml](especificacion.puml)</sup></div> |

</div>

<div align="center">

| ![Wireframe de `solicitarUnirseGrupo()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/solicitarUnirseGrupo/wireframe.svg) |
|-|
| <div align="right"><sup>Código fuente: [wireframes.puml](wireframes.puml)</sup></div> |

</div>

## Información del caso de uso

<div align="center">

| Atributo | Valor |
|-|-|
| **Actor** | `Usuario` (heredado por `AdminGrupo`, `DuenoGrupo` y `Promotor`) |
| **Objetivo** | Enviar una solicitud de ingreso a un grupo visible de amigos (longitud `1`) pendiente de aprobación (`RF-19`) |
| **Tipo** | Primario, esencial |
| **Nivel** | Objetivo de usuario |

</div>

## Flujo de eventos

### Flujo principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
|:-:|-|
| 1 | `Usuario` solicita unirse a un grupo de longitud `1` desde `GRUPOS_ABIERTO`. |
| 2 | El sistema verifica que no sea miembro ni exista solicitud pendiente y permite añadir un mensaje opcional. |
| 3 | `Usuario` envía la solicitud; el sistema la registra para `responderSolicitudGrupo()` y permanece en `GRUPOS_ABIERTO`. |

### Flujos alternativos y excepciones

| Punto de desviación | Descripción y resolución del sistema |
|-|-|
| Paso 2 (Solicitud duplicada) | Informa que ya existe una solicitud pendiente y vuelve a `GRUPOS_ABIERTO`. |
| Paso 3 (Cancelación) | Cancela sin enviar solicitud y retorna a `GRUPOS_ABIERTO`. |

## Notas de diseño y trazabilidad

- **Par solicitud / respuesta (`RF-19`)**: se complementa con [`responderSolicitudGrupo()`](../responderSolicitudGrupo/README.md) del lado de `AdminGrupo`.

## Referencias

- [Diagrama de contexto de `Usuario`](../../01-actores-casos-uso/diagramaContextoUsuario.puml) — `GRUPOS_ABIERTO --> GRUPOS_ABIERTO : solicitarUnirseGrupo()`
- [Revision01](../../../../docs/sesiones/revision01.md) — `RF-19`, sección `4.1`

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
