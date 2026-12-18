<div align="right">

<sub>[Inicio](../../../../README.md) · [Estructura](../../../../ESTRUCTURA.md) · [RUP](../../../README.md) [ [Modelo del dominio](../../../00-modelo-del-dominio/README.md) · [Actores y casos de uso](../../01-actores-casos-uso/README.md) · [Priorización](../../02-priorizar-casos-uso/README.md) · [Detalle](../README.md) [ **`unirseGrupo()`** ] · [Prototipo navegable](../../04-prototipo-navegable/README.md) ] · [Documentación](../../../../docs/README.md)</sub>

</div>

# Planificador inteligente de planes > `unirseGrupo()`

<div align="center">

**[Información del caso de uso](#información-del-caso-de-uso)** &nbsp;·&nbsp; **[Flujo de eventos](#flujo-de-eventos)** &nbsp;·&nbsp; **[Notas de diseño](#notas-de-diseño-y-trazabilidad)** &nbsp;·&nbsp; **[Referencias](#referencias)**

</div>

Especificación y prototipado del caso de uso `unirseGrupo()` (lote `L1`, estado: `✅ completado`).

<div align="center">

| ![Especificación de `unirseGrupo()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/unirseGrupo/especificacion.svg) |
|-|
| <div align="right"><sup>Código fuente: [especificacion.puml](especificacion.puml)</sup></div> |

</div>

<div align="center">

| ![Wireframe de `unirseGrupo()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/unirseGrupo/wireframe.svg) |
|-|
| <div align="right"><sup>Código fuente: [wireframes.puml](wireframes.puml)</sup></div> |

</div>

## Información del caso de uso

<div align="center">

| Atributo | Valor |
|-|-|
| **Actor** | `Usuario` (heredado por `AdminGrupo`, `DuenoGrupo` y `Promotor`) |
| **Objetivo** | Incorporarse directamente a un `Grupo` mediante código de invitación o enlace directo (`RF-20`) |
| **Tipo** | Primario, esencial |
| **Nivel** | Objetivo de usuario |

</div>

## Flujo de eventos

### Flujo principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
|:-:|-|
| 1 | `Usuario` solicita unirse por código desde `GRUPOS_ABIERTO`. |
| 2 | El sistema permite introducir `codigoInvitacion` o enlace. |
| 3 | `Usuario` introduce el código y confirma. |
| 4 | El sistema valida el código, añade la relación `Usuario -- Grupo : pertenece` y abre `GRUPO_ABIERTO`. |

### Flujos alternativos y excepciones

| Punto de desviación | Descripción y resolución del sistema |
|-|-|
| Paso 4 (Código inválido o usuario ya miembro) | Presenta error y permanece en `GRUPOS_ABIERTO`. |
| Paso 3 (Cancelación) | Retorna a `GRUPOS_ABIERTO` sin cambios. |

## Notas de diseño y trazabilidad

- **Acceso privado (`RF-20`)**: evita un buscador público abierto, apoyándose en código/enlace compartible entre amigos (`Revision01` sección `4.1`).

## Referencias

- [Diagrama de contexto de `Usuario`](../../01-actores-casos-uso/diagramaContextoUsuario.puml) — `GRUPOS_ABIERTO --> GRUPO_ABIERTO : unirseGrupo()`
- [Priorización de casos de uso](../../02-priorizar-casos-uso/README.md) — clasificado en el lote `L1`
- [Revision01](../../../../docs/sesiones/revision01.md) — requisito `RF-20`

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
