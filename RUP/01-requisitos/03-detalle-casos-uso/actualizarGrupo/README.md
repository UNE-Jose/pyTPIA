<div align="right">

<sub>[Inicio](../../../../README.md) · [Estructura](../../../../ESTRUCTURA.md) · [RUP](../../../README.md) [ [Modelo del dominio](../../../00-modelo-del-dominio/README.md) · [Actores y casos de uso](../../01-actores-casos-uso/README.md) · [Priorización](../../02-priorizar-casos-uso/README.md) · [Detalle](../README.md) [ **`actualizarGrupo()`** ] · [Prototipo navegable](../../04-prototipo-navegable/README.md) ] · [Documentación](../../../../docs/README.md)</sub>

</div>

# Planificador inteligente de planes > `actualizarGrupo()`

<div align="center">

**[Información del caso de uso](#información-del-caso-de-uso)** &nbsp;·&nbsp; **[Flujo de eventos](#flujo-de-eventos)** &nbsp;·&nbsp; **[Notas de diseño](#notas-de-diseño-y-trazabilidad)** &nbsp;·&nbsp; **[Referencias](#referencias)**

</div>

Especificación y prototipado del caso de uso `actualizarGrupo()` (lote `L2`, estado: `✅ completado`).

<div align="center">

| ![Especificación de `actualizarGrupo()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/actualizarGrupo/especificacion.svg) |
|-|
| <div align="right"><sup>Código fuente: [especificacion.puml](especificacion.puml)</sup></div> |

</div>

<div align="center">

| ![Wireframe de `actualizarGrupo()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/actualizarGrupo/wireframe.svg) |
|-|
| <div align="right"><sup>Código fuente: [wireframes.puml](wireframes.puml)</sup></div> |

</div>

## Información del caso de uso

<div align="center">

| Atributo | Valor |
|-|-|
| **Actor** | `AdminGrupo` (heredado por `DuenoGrupo`) |
| **Objetivo** | Editar nombre, descripción y orden de prioridad multicriterio (`disponibilidad, distancia, precio, preferencias`) del `Grupo` |
| **Tipo** | Primario, esencial |
| **Nivel** | Objetivo de usuario |

</div>

## Flujo de eventos

### Flujo principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
|:-:|-|
| 1 | `AdminGrupo` (o `DuenoGrupo`) solicita actualizar grupo desde `GRUPO_ABIERTO`. |
| 2 | El sistema muestra los datos actuales y permite editar nombre, descripción y `ordenPrioridad`. |
| 3 | `AdminGrupo` introduce los cambios y confirma guardar. |
| 4 | El sistema valida y actualiza `Grupo`, retornando a `GRUPO_ABIERTO`. |

### Flujos alternativos y excepciones

| Punto de desviación | Descripción y resolución del sistema |
|-|-|
| Paso 4 (Datos inválidos o criterios repetidos) | Muestra error y vuelve a `GRUPO_ABIERTO` sin cambios. |
| Paso 3 (Cancelación) | Retorna a `GRUPO_ABIERTO` sin guardar cambios. |

## Notas de diseño y trazabilidad

- **Permisos (`AdminGrupo`)**: heredado por `DuenoGrupo` y reflejado en `diagramaContextoDuenoGrupo.puml`, ausente en `Usuario` y `Promotor`.

## Referencias

- [Diagrama de contexto de `DuenoGrupo`](../../01-actores-casos-uso/diagramaContextoDuenoGrupo.puml) — `GRUPO_ABIERTO --> GRUPO_ABIERTO : actualizarGrupo()`
- [`actoresCasosUsoGrupos.puml`](../../01-actores-casos-uso/actoresCasosUsoGrupos.puml) — actor `AdminGrupo`
- [Propuesta inicial](../../../../docs/propuesta/README.md) — `RF-03`, `RF-11`, `RN-02`

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
