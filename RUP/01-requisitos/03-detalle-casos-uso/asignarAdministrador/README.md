<div align="right">

<sub>[Inicio](../../../../README.md) · [Estructura](../../../../ESTRUCTURA.md) · [RUP](../../../README.md) [ [Modelo del dominio](../../../00-modelo-del-dominio/README.md) · [Actores y casos de uso](../../01-actores-casos-uso/README.md) · [Priorización](../../02-priorizar-casos-uso/README.md) · [Detalle](../README.md) [ **`asignarAdministrador()`** ] · [Prototipo navegable](../../04-prototipo-navegable/README.md) ] · [Documentación](../../../../docs/README.md)</sub>

</div>

# Planificador inteligente de planes > `asignarAdministrador()`

<div align="center">

**[Información del caso de uso](#información-del-caso-de-uso)** &nbsp;·&nbsp; **[Flujo de eventos](#flujo-de-eventos)** &nbsp;·&nbsp; **[Notas de diseño](#notas-de-diseño-y-trazabilidad)** &nbsp;·&nbsp; **[Referencias](#referencias)**

</div>

Especificación y prototipado del caso de uso `asignarAdministrador()` (lote `L2`, estado: `✅ completado`).

<div align="center">

| ![Especificación de `asignarAdministrador()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/asignarAdministrador/especificacion.svg) |
|-|
| <div align="right"><sup>Código fuente: [especificacion.puml](especificacion.puml)</sup></div> |

</div>

<div align="center">

| ![Wireframe de `asignarAdministrador()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/asignarAdministrador/wireframe.svg) |
|-|
| <div align="right"><sup>Código fuente: [wireframes.puml](wireframes.puml)</sup></div> |

</div>

## Información del caso de uso

<div align="center">

| Atributo | Valor |
|-|-|
| **Actor** | `DuenoGrupo` (exclusivo) |
| **Objetivo** | Conceder permisos de `AdminGrupo` a otro miembro perteneciente al `Grupo` |
| **Tipo** | Primario, esencial |
| **Nivel** | Objetivo de usuario |

</div>

## Flujo de eventos

### Flujo principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
|:-:|-|
| 1 | `DuenoGrupo` solicita asignar administrador desde `GRUPO_ABIERTO`. |
| 2 | El sistema presenta los miembros actuales que aún no son `AdminGrupo`. |
| 3 | `DuenoGrupo` selecciona al miembro, el sistema registra el rol `AdminGrupo` y vuelve a `GRUPO_ABIERTO`. |

### Flujos alternativos y excepciones

| Punto de desviación | Descripción y resolución del sistema |
|-|-|
| Paso 2 (Sin miembros elegibles) | Presenta aviso y retorna a `GRUPO_ABIERTO`. |
| Paso 3 (Cancelación) | Retorna a `GRUPO_ABIERTO` sin cambios. |

## Notas de diseño y trazabilidad

- **Jerarquía**: complementado por [`retirarAdministrador()`](../retirarAdministrador/README.md); el dueño único (`1`) sigue conservando los derechos exclusivos.

## Referencias

- [Diagrama de contexto de `DuenoGrupo`](../../01-actores-casos-uso/diagramaContextoDuenoGrupo.puml) — `GRUPO_ABIERTO --> GRUPO_ABIERTO : asignarAdministrador()`
- [`actoresCasosUsoGrupos.puml`](../../01-actores-casos-uso/actoresCasosUsoGrupos.puml) — actor `DuenoGrupo`

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
