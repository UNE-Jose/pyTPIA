<div align="right">

<sub>[Inicio](../../../../README.md) · [Estructura](../../../../ESTRUCTURA.md) · [RUP](../../../README.md) [ [Modelo del dominio](../../../00-modelo-del-dominio/README.md) · [Actores y casos de uso](../../01-actores-casos-uso/README.md) · [Priorización](../../02-priorizar-casos-uso/README.md) · [Detalle](../README.md) [ **`eliminarPerfil()`** ] · [Prototipo navegable](../../04-prototipo-navegable/README.md) ] · [Documentación](../../../../docs/README.md)</sub>

</div>

# Planificador inteligente de planes > `eliminarPerfil()`

<div align="center">

**[Información del caso de uso](#información-del-caso-de-uso)** &nbsp;·&nbsp; **[Flujo de eventos](#flujo-de-eventos)** &nbsp;·&nbsp; **[Notas de diseño](#notas-de-diseño-y-trazabilidad)** &nbsp;·&nbsp; **[Referencias](#referencias)**

</div>

Especificación y prototipado del caso de uso `eliminarPerfil()` (lote `L2`, estado: `✅ completado`).

<div align="center">

| ![Especificación de `eliminarPerfil()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/eliminarPerfil/especificacion.svg) |
|-|
| <div align="right"><sup>Código fuente: [especificacion.puml](especificacion.puml)</sup></div> |

</div>

<div align="center">

| Confirmación | Bloqueado por dueño de grupo |
|:-:|:-:|
| ![Wireframe `Confirmación` de `eliminarPerfil()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/eliminarPerfil/wireframe.svg) | ![Wireframe `Bloqueado por dueño de grupo` de `eliminarPerfil()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/eliminarPerfil/wireframe-bloqueada.svg) |
| <div align="right"><sup>Código fuente: [wireframes.puml](wireframes.puml)</sup></div> |

</div>

## Información del caso de uso

<div align="center">

| Atributo | Valor |
|-|-|
| **Actor** | `Usuario` (heredado por `AdminGrupo`, `DuenoGrupo` y `Promotor`) |
| **Objetivo** | Dar de baja definitivamente la cuenta del usuario siempre que no deje grupos activos sin dueño |
| **Tipo** | Primario, esencial |
| **Nivel** | Objetivo de usuario |

</div>

## Flujo de eventos

### Flujo principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
|:-:|-|
| 1 | `Usuario` solicita eliminar su perfil desde `PERFIL_ABIERTO`. |
| 2 | El sistema comprueba que no sea dueño de grupos activos con otros integrantes y muestra advertencia de borrado irreversible. |
| 3 | `Usuario` confirma la eliminación. |
| 4 | El sistema elimina la cuenta y su calendario, cierra la sesión y transiciona a `SESION_CERRADA`. |

### Flujos alternativos y excepciones

| Punto de desviación | Descripción y resolución del sistema |
|-|-|
| Paso 2 (Es dueño de grupo activo) | Si el usuario es `DuenoGrupo` de un `Grupo` con otros miembros, el sistema bloquea la operación y retorna a `PERFIL_ABIERTO`. |
| Paso 3 (Cancelación) | Si `Usuario` cancela en la confirmación, retorna a `PERFIL_ABIERTO` sin cambios. |

## Notas de diseño y trazabilidad

- **Regla de integridad del dominio**: en `diagramaDeClasesFormal.puml` la figura de dueño es `1` por grupo; siguiendo el mismo criterio que `eliminarPerfil()` en `SDR`, se impide dejar un grupo activo huérfano de dueño.

## Referencias

- [Diagrama de contexto de `Usuario`](../../01-actores-casos-uso/diagramaContextoUsuario.puml) — `PERFIL_ABIERTO --> SESION_CERRADA : eliminarPerfil()`
- [Priorización de casos de uso](../../02-priorizar-casos-uso/README.md) — clasificado en el lote `L2`
- [Modelo del dominio](../../../00-modelo-del-dominio/diagramaDeClasesFormal.puml) — `Usuario`, `Grupo` y `Calendario`

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
