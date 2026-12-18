<div align="right">

<sub>[Inicio](../../../../README.md) · [Estructura](../../../../ESTRUCTURA.md) · [RUP](../../../README.md) [ [Modelo del dominio](../../../00-modelo-del-dominio/README.md) · [Actores y casos de uso](../../01-actores-casos-uso/README.md) · [Priorización](../../02-priorizar-casos-uso/README.md) · [Detalle](../README.md) [ **`valorarActividad()`** ] · [Prototipo navegable](../../04-prototipo-navegable/README.md) ] · [Documentación](../../../../docs/README.md)</sub>

</div>

# Planificador inteligente de planes > `valorarActividad()`

<div align="center">

**[Información del caso de uso](#información-del-caso-de-uso)** &nbsp;·&nbsp; **[Flujo de eventos](#flujo-de-eventos)** &nbsp;·&nbsp; **[Notas de diseño](#notas-de-diseño-y-trazabilidad)** &nbsp;·&nbsp; **[Referencias](#referencias)**

</div>

Especificación y prototipado del caso de uso `valorarActividad()` (lote `L3`, estado: `✅ completado`).

<div align="center">

| ![Especificación de `valorarActividad()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/valorarActividad/especificacion.svg) |
|-|
| <div align="right"><sup>Código fuente: [especificacion.puml](especificacion.puml)</sup></div> |

</div>

<div align="center">

| ![Wireframe de `valorarActividad()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/valorarActividad/wireframe.svg) |
|-|
| <div align="right"><sup>Código fuente: [wireframes.puml](wireframes.puml)</sup></div> |

</div>

## Información del caso de uso

<div align="center">

| Atributo | Valor |
|-|-|
| **Actor** | `Usuario` (heredado por `AdminGrupo`, `DuenoGrupo` y `Promotor`) |
| **Objetivo** | Emitir una `Valoración` posterior individual sobre una `Actividad` en el contexto del `Plan` realizado en que se ejecutó (`RN-10`, `RF-15`) |
| **Tipo** | Primario, esencial |
| **Nivel** | Objetivo de usuario |

</div>

## Flujo de eventos

### Flujo principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
|:-:|-|
| 1 | `Usuario` solicita valorar la actividad desde `ACTIVIDAD_ABIERTO`. |
| 2 | El sistema verifica que la actividad esté en estado `REALIZADA` (`Plan` finalizado, `RN-03`) y muestra su vínculo al `Plan` (`RN-10`). |
| 3 | `Usuario` introduce puntuación y comentario; el sistema guarda `Valoracion` vinculada simultáneamente a `Actividad` y `Plan`. |

### Flujos alternativos y excepciones

| Punto de desviación | Descripción y resolución del sistema |
|-|-|
| Paso 2 (Actividad no `REALIZADA`) | Bloquea la valoración y vuelve a `ACTIVIDAD_ABIERTO`. |
| Paso 3 (Cancelación) | Retorna a `ACTIVIDAD_ABIERTO` sin registrar valoración. |

## Notas de diseño y trazabilidad

- **Regla `RN-10` (`Revision01` sección `4.7`)**: desacopla el rendimiento de cada actividad del resultado global del plan para que la IA conserve actividades bien valoradas en futuras combinaciones.

## Referencias

- [Diagrama de contexto de `Usuario`](../../01-actores-casos-uso/diagramaContextoUsuario.puml) — `ACTIVIDAD_ABIERTO --> ACTIVIDAD_ABIERTO : valorarActividad()`
- [Estados de `Actividad`](../../../00-modelo-del-dominio/estados-entidades/actividad.puml) — bucle en `Realizada`
- [Modelo del dominio](../../../00-modelo-del-dominio/diagramaDeClasesFormal.puml) — `Actividad "0..1" -- "0..*" Valoracion : recibe (en Plan)`

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
