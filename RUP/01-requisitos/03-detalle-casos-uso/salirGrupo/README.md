<div align="right">

<sub>[Inicio](../../../../README.md) · [Estructura](../../../../ESTRUCTURA.md) · [RUP](../../../README.md) [ [Modelo del dominio](../../../00-modelo-del-dominio/README.md) · [Actores y casos de uso](../../01-actores-casos-uso/README.md) · [Priorización](../../02-priorizar-casos-uso/README.md) · [Detalle](../README.md) [ **`salirGrupo()`** ] · [Prototipo navegable](../../04-prototipo-navegable/README.md) ] · [Documentación](../../../../docs/README.md)</sub>

</div>

# Planificador inteligente de planes > `salirGrupo()`

<div align="center">

**[Información del caso de uso](#información-del-caso-de-uso)** &nbsp;·&nbsp; **[Flujo de eventos](#flujo-de-eventos)** &nbsp;·&nbsp; **[Notas de diseño](#notas-de-diseño-y-trazabilidad)** &nbsp;·&nbsp; **[Referencias](#referencias)**

</div>

Especificación y prototipado del caso de uso `salirGrupo()` (lote `L2`, estado: `✅ completado`).

<div align="center">

| ![Especificación de `salirGrupo()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/salirGrupo/especificacion.svg) |
|-|
| <div align="right"><sup>Código fuente: [especificacion.puml](especificacion.puml)</sup></div> |

</div>

<div align="center">

| ![Wireframe de `salirGrupo()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/salirGrupo/wireframe.svg) |
|-|
| <div align="right"><sup>Código fuente: [wireframes.puml](wireframes.puml)</sup></div> |

</div>

## Información del caso de uso

<div align="center">

| Atributo | Valor |
|-|-|
| **Actor** | `Usuario` (heredado por `AdminGrupo`, `DuenoGrupo` y `Promotor`) |
| **Objetivo** | Abandonar voluntariamente un `Grupo` al que pertenece el usuario siempre que no sea su único dueño con más miembros |
| **Tipo** | Primario, esencial |
| **Nivel** | Objetivo de usuario |

</div>

## Flujo de eventos

### Flujo principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
|:-:|-|
| 1 | `Usuario` solicita salir del grupo desde `GRUPO_ABIERTO`. |
| 2 | El sistema verifica que no sea `DuenoGrupo` de un grupo con otros miembros y solicita confirmación. |
| 3 | `Usuario` confirma la baja; el sistema elimina la pertenencia al grupo y retorna a `GRUPOS_ABIERTO`. |

### Flujos alternativos y excepciones

| Punto de desviación | Descripción y resolución del sistema |
|-|-|
| Paso 2 (Es dueño único con miembros) | Bloquea la salida para evitar grupos activos sin dueño (`1`) y retorna a `GRUPO_ABIERTO`. |
| Paso 3 (Cancelación) | Permanece en el grupo y retorna a `GRUPO_ABIERTO`. |

## Notas de diseño y trazabilidad

- **Regla estructural**: coherente con `eliminarPerfil()` y la multiplicidad `1` de dueño en `Grupo`.

## Referencias

- [Diagrama de contexto de `Usuario`](../../01-actores-casos-uso/diagramaContextoUsuario.puml) — `GRUPO_ABIERTO --> GRUPOS_ABIERTO : salirGrupo()`
- [Priorización de casos de uso](../../02-priorizar-casos-uso/README.md) — lote `L2`

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
