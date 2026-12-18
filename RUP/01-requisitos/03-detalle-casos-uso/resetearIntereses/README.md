<div align="right">

<sub>[Inicio](../../../../README.md) · [Estructura](../../../../ESTRUCTURA.md) · [RUP](../../../README.md) [ [Modelo del dominio](../../../00-modelo-del-dominio/README.md) · [Actores y casos de uso](../../01-actores-casos-uso/README.md) · [Priorización](../../02-priorizar-casos-uso/README.md) · [Detalle](../README.md) [ **`resetearIntereses()`** ] · [Prototipo navegable](../../04-prototipo-navegable/README.md) ] · [Documentación](../../../../docs/README.md)</sub>

</div>

# Planificador inteligente de planes > `resetearIntereses()`

<div align="center">

**[Información del caso de uso](#información-del-caso-de-uso)** &nbsp;·&nbsp; **[Flujo de eventos](#flujo-de-eventos)** &nbsp;·&nbsp; **[Notas de diseño](#notas-de-diseño-y-trazabilidad)** &nbsp;·&nbsp; **[Referencias](#referencias)**

</div>

Especificación y prototipado del caso de uso `resetearIntereses()` (lote `L2`, estado: `✅ completado`).

<div align="center">

| ![Especificación de `resetearIntereses()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/resetearIntereses/especificacion.svg) |
|-|
| <div align="right"><sup>Código fuente: [especificacion.puml](especificacion.puml)</sup></div> |

</div>

<div align="center">

| ![Wireframe de `resetearIntereses()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/resetearIntereses/wireframe.svg) |
|-|
| <div align="right"><sup>Código fuente: [wireframes.puml](wireframes.puml)</sup></div> |

</div>

## Información del caso de uso

<div align="center">

| Atributo | Valor |
|-|-|
| **Actor** | `Usuario` (heredado por `AdminGrupo`, `DuenoGrupo` y `Promotor`) |
| **Objetivo** | Borrar las preferencias actuales del usuario y reiniciar su calibración mediante `caracterizarUsuario()` (`RF-31`) |
| **Tipo** | Primario, esencial |
| **Nivel** | Objetivo de usuario |

</div>

## Flujo de eventos

### Flujo principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
|:-:|-|
| 1 | `Usuario` solicita resetear intereses desde `PERFIL_ABIERTO`. |
| 2 | El sistema presenta advertencia y solicita confirmación. |
| 3 | `Usuario` confirma; el sistema limpia `Usuario.preferencias` e incluye `caracterizarUsuario()`, regresando finalmente a `PERFIL_ABIERTO`. |

### Flujos alternativos y excepciones

| Punto de desviación | Descripción y resolución del sistema |
|-|-|
| Paso 3 (Cancelación) | Si `Usuario` solicita cancelar, mantiene sus intereses sin cambios y vuelve a `PERFIL_ABIERTO`. |

## Notas de diseño y trazabilidad

- **Relación UML**: incluye obligatoriamente `caracterizarUsuario()` (`<<include>>`) conforme a `actoresCasosUsoPerfil.puml` y `RF-31`.

## Referencias

- [Diagrama de contexto de `Usuario`](../../01-actores-casos-uso/diagramaContextoUsuario.puml) — `PERFIL_ABIERTO --> PERFIL_ABIERTO : resetearIntereses()`
- [`actoresCasosUsoPerfil.puml`](../../01-actores-casos-uso/actoresCasosUsoPerfil.puml) — `resetearIntereses ..> caracterizarUsuario : <<include>>`
- [Priorización de casos de uso](../../02-priorizar-casos-uso/README.md) — clasificado en el lote `L2`
- [Revision01](../../../../docs/sesiones/revision01.md) — requisito `RF-31`

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
