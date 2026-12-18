<div align="right">

<sub>[Inicio](../../../../README.md) · [Estructura](../../../../ESTRUCTURA.md) · [RUP](../../../README.md) [ [Modelo del dominio](../../../00-modelo-del-dominio/README.md) · [Actores y casos de uso](../../01-actores-casos-uso/README.md) · [Priorización](../../02-priorizar-casos-uso/README.md) · [Detalle](../README.md) [ **`retirarAdministrador()`** ] · [Prototipo navegable](../../04-prototipo-navegable/README.md) ] · [Documentación](../../../../docs/README.md)</sub>

</div>

# Planificador inteligente de planes > `retirarAdministrador()`

<div align="center">

**[Información del caso de uso](#información-del-caso-de-uso)** &nbsp;·&nbsp; **[Flujo de eventos](#flujo-de-eventos)** &nbsp;·&nbsp; **[Notas de diseño](#notas-de-diseño-y-trazabilidad)** &nbsp;·&nbsp; **[Referencias](#referencias)**

</div>

Especificación y prototipado del caso de uso `retirarAdministrador()` (lote `L2`, estado: `✅ completado`).

<div align="center">

| ![Especificación de `retirarAdministrador()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/retirarAdministrador/especificacion.svg) |
|-|
| <div align="right"><sup>Código fuente: [especificacion.puml](especificacion.puml)</sup></div> |

</div>

<div align="center">

| ![Wireframe de `retirarAdministrador()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/retirarAdministrador/wireframe.svg) |
|-|
| <div align="right"><sup>Código fuente: [wireframes.puml](wireframes.puml)</sup></div> |

</div>

## Información del caso de uso

<div align="center">

| Atributo | Valor |
|-|-|
| **Actor** | `DuenoGrupo` (exclusivo) |
| **Objetivo** | Revocar el rol de `AdminGrupo` a un administrador designado devolviéndolo a miembro `Usuario` |
| **Tipo** | Primario, esencial |
| **Nivel** | Objetivo de usuario |

</div>

## Flujo de eventos

### Flujo principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
|:-:|-|
| 1 | `DuenoGrupo` solicita retirar administrador desde `GRUPO_ABIERTO`. |
| 2 | El sistema muestra los `AdminGrupo` actuales distintos del `DuenoGrupo`. |
| 3 | `DuenoGrupo` selecciona al administrador, revoca el rol y retorna a `GRUPO_ABIERTO`. |

### Flujos alternativos y excepciones

| Punto de desviación | Descripción y resolución del sistema |
|-|-|
| Paso 2 (Sin administradores delegados) | Informa que no existen administradores designados y vuelve a `GRUPO_ABIERTO`. |
| Paso 3 (Cancelación) | Retorna sin revocar permisos. |

## Notas de diseño y trazabilidad

- **Exclusividad**: reservado exclusivamente a `DuenoGrupo`, impidiendo la autoretirada del dueño.

## Referencias

- [Diagrama de contexto de `DuenoGrupo`](../../01-actores-casos-uso/diagramaContextoDuenoGrupo.puml) — `GRUPO_ABIERTO --> GRUPO_ABIERTO : retirarAdministrador()`
- [`actoresCasosUsoGrupos.puml`](../../01-actores-casos-uso/actoresCasosUsoGrupos.puml) — actor `DuenoGrupo`

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
