<div align="right">

<sub>[Inicio](../../../../README.md) · [Estructura](../../../../ESTRUCTURA.md) · [RUP](../../../README.md) [ [Modelo del dominio](../../../00-modelo-del-dominio/README.md) · [Actores y casos de uso](../../01-actores-casos-uso/README.md) · [Priorización](../../02-priorizar-casos-uso/README.md) · [Detalle](../README.md) [ **`eliminarGrupo()`** ] · [Prototipo navegable](../../04-prototipo-navegable/README.md) ] · [Documentación](../../../../docs/README.md)</sub>

</div>

# Planificador inteligente de planes > `eliminarGrupo()`

<div align="center">

**[Información del caso de uso](#información-del-caso-de-uso)** &nbsp;·&nbsp; **[Flujo de eventos](#flujo-de-eventos)** &nbsp;·&nbsp; **[Notas de diseño](#notas-de-diseño-y-trazabilidad)** &nbsp;·&nbsp; **[Referencias](#referencias)**

</div>

Especificación y prototipado del caso de uso `eliminarGrupo()` (lote `L2`, estado: `✅ completado`).

<div align="center">

| ![Especificación de `eliminarGrupo()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/eliminarGrupo/especificacion.svg) |
|-|
| <div align="right"><sup>Código fuente: [especificacion.puml](especificacion.puml)</sup></div> |

</div>

<div align="center">

| ![Wireframe de `eliminarGrupo()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/eliminarGrupo/wireframe.svg) |
|-|
| <div align="right"><sup>Código fuente: [wireframes.puml](wireframes.puml)</sup></div> |

</div>

## Información del caso de uso

<div align="center">

| Atributo | Valor |
|-|-|
| **Actor** | `DuenoGrupo` (exclusivo) |
| **Objetivo** | Disolver definitivamente el `Grupo` y retirar sus planes pendientes (acción exclusiva de `DuenoGrupo`) |
| **Tipo** | Primario, esencial |
| **Nivel** | Objetivo de usuario |

</div>

## Flujo de eventos

### Flujo principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
|:-:|-|
| 1 | `DuenoGrupo` solicita eliminar el grupo desde `GRUPOS_ABIERTO` o `GRUPO_ABIERTO`. |
| 2 | El sistema verifica la condición de `DuenoGrupo` (`1`) y presenta advertencia de eliminación irreversible. |
| 3 | `DuenoGrupo` confirma; el sistema elimina el grupo, actualiza calendarios y retorna a `GRUPOS_ABIERTO`. |

### Flujos alternativos y excepciones

| Punto de desviación | Descripción y resolución del sistema |
|-|-|
| Paso 2 (Sin rol `DuenoGrupo`) | Deniega la operación y retorna sin cambios. |
| Paso 3 (Cancelación) | Retorna sin eliminar el grupo. |

## Notas de diseño y trazabilidad

- **Exclusividad `DuenoGrupo`**: un `AdminGrupo` no heredero hacia arriba no tiene acceso a este caso de uso (`diagramaContextoDuenoGrupo.puml`).

## Referencias

- [Diagrama de contexto de `DuenoGrupo`](../../01-actores-casos-uso/diagramaContextoDuenoGrupo.puml) — `GRUPOS_ABIERTO` / `GRUPO_ABIERTO --> GRUPOS_ABIERTO : eliminarGrupo()`
- [`actoresCasosUsoGrupos.puml`](../../01-actores-casos-uso/actoresCasosUsoGrupos.puml) — actor `DuenoGrupo`

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
