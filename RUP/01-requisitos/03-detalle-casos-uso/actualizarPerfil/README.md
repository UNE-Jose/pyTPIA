<div align="right">

<sub>[Inicio](../../../../README.md) · [Estructura](../../../../ESTRUCTURA.md) · [RUP](../../../README.md) [ [Modelo del dominio](../../../00-modelo-del-dominio/README.md) · [Actores y casos de uso](../../01-actores-casos-uso/README.md) · [Priorización](../../02-priorizar-casos-uso/README.md) · [Detalle](../README.md) [ **`actualizarPerfil()`** ] · [Prototipo navegable](../../04-prototipo-navegable/README.md) ] · [Documentación](../../../../docs/README.md)</sub>

</div>

# Planificador inteligente de planes > `actualizarPerfil()`

<div align="center">

**[Información del caso de uso](#información-del-caso-de-uso)** &nbsp;·&nbsp; **[Flujo de eventos](#flujo-de-eventos)** &nbsp;·&nbsp; **[Notas de diseño](#notas-de-diseño-y-trazabilidad)** &nbsp;·&nbsp; **[Referencias](#referencias)**

</div>

Especificación y prototipado del caso de uso `actualizarPerfil()` (lote `L2`, estado: `✅ completado`).

<div align="center">

| ![Especificación de `actualizarPerfil()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/actualizarPerfil/especificacion.svg) |
|-|
| <div align="right"><sup>Código fuente: [especificacion.puml](especificacion.puml)</sup></div> |

</div>

<div align="center">

| ![Wireframe de `actualizarPerfil()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/actualizarPerfil/wireframe.svg) |
|-|
| <div align="right"><sup>Código fuente: [wireframes.puml](wireframes.puml)</sup></div> |

</div>

## Información del caso de uso

<div align="center">

| Atributo | Valor |
|-|-|
| **Actor** | `Usuario` (heredado por `AdminGrupo`, `DuenoGrupo` y `Promotor`) |
| **Objetivo** | Modificar los datos personales, ubicación habitual, presupuesto máximo o preferencias generales del usuario |
| **Tipo** | Primario, esencial |
| **Nivel** | Objetivo de usuario |

</div>

## Flujo de eventos

### Flujo principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
|:-:|-|
| 1 | `Usuario` solicita actualizar perfil desde `PERFIL_ABIERTO`. |
| 2 | El sistema muestra los valores actuales y permite modificar nombre, ubicación habitual, presupuesto máximo y preferencias. |
| 3 | `Usuario` introduce los cambios y solicita guardar. |
| 4 | El sistema valida los datos, actualiza `Usuario` y retorna a `PERFIL_ABIERTO`. |

### Flujos alternativos y excepciones

| Punto de desviación | Descripción y resolución del sistema |
|-|-|
| Paso 4 (Datos inválidos) | Si el nombre o la ubicación quedan vacíos o el presupuesto es negativo, el sistema muestra error y no guarda cambios. |
| Paso 3 (Cancelación) | Si `Usuario` solicita cancelar, vuelve a `PERFIL_ABIERTO` conservando los datos previos. |

## Notas de diseño y trazabilidad

- **Impacto en recomendaciones (`RN-05`)**: las actualizaciones de `ubicacionHabitual`, `presupuestoMaximo` y `preferencias` se emplean directamente en las siguientes ejecuciones de `recomendarPlan()`.

## Referencias

- [Diagrama de contexto de `Usuario`](../../01-actores-casos-uso/diagramaContextoUsuario.puml) — `PERFIL_ABIERTO --> PERFIL_ABIERTO : actualizarPerfil()`
- [Priorización de casos de uso](../../02-priorizar-casos-uso/README.md) — clasificado en el lote `L2`
- [Propuesta inicial](../../../../docs/propuesta/README.md) — `RF-01`, `RF-02`, `RN-05`

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
