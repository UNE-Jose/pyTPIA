<div align="right">

<sub>[Inicio](../../../../README.md) · [Estructura](../../../../ESTRUCTURA.md) · [RUP](../../../README.md) [ [Modelo del dominio](../../../00-modelo-del-dominio/README.md) · [Actores y casos de uso](../../01-actores-casos-uso/README.md) · [Priorización](../../02-priorizar-casos-uso/README.md) · [Detalle](../README.md) [ **`crearGrupo()`** ] · [Prototipo navegable](../../04-prototipo-navegable/README.md) ] · [Documentación](../../../../docs/README.md)</sub>

</div>

# Planificador inteligente de planes > `crearGrupo()`

<div align="center">

**[Información del caso de uso](#información-del-caso-de-uso)** &nbsp;·&nbsp; **[Flujo de eventos](#flujo-de-eventos)** &nbsp;·&nbsp; **[Notas de diseño](#notas-de-diseño-y-trazabilidad)** &nbsp;·&nbsp; **[Referencias](#referencias)**

</div>

Especificación y prototipado del caso de uso `crearGrupo()` (lote `L0`, estado: `✅ completado`).

<div align="center">

| ![Especificación de `crearGrupo()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/crearGrupo/especificacion.svg) |
|-|
| <div align="right"><sup>Código fuente: [especificacion.puml](especificacion.puml)</sup></div> |

</div>

<div align="center">

| ![Wireframe de `crearGrupo()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/crearGrupo/wireframe.svg) |
|-|
| <div align="right"><sup>Código fuente: [wireframes.puml](wireframes.puml)</sup></div> |

</div>

## Información del caso de uso

<div align="center">

| Atributo | Valor |
|-|-|
| **Actor** | `Usuario` (pasa a ser `DuenoGrupo` del grupo creado) |
| **Objetivo** | Crear un nuevo `Grupo` definiendo nombre, descripción y orden de prioridad de criterios (`RF-03`, `RF-11`) |
| **Tipo** | Primario, esencial |
| **Nivel** | Objetivo de usuario |

</div>

## Flujo de eventos

### Flujo principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
|:-:|-|
| 1 | `Usuario` solicita crear grupo desde `GRUPOS_ABIERTO`. |
| 2 | El sistema permite introducir nombre, descripción y `ordenPrioridad` (`RN-02`). |
| 3 | `Usuario` introduce los datos y solicita crear. |
| 4 | El sistema crea el `Grupo`, asigna al creador como `DuenoGrupo`, genera `codigoInvitacion` y abre `GRUPO_ABIERTO`. |

### Flujos alternativos y excepciones

| Punto de desviación | Descripción y resolución del sistema |
|-|-|
| Paso 4 (Datos inválidos) | Si falta el nombre, presenta error y retorna a `GRUPOS_ABIERTO` sin crear grupo. |
| Paso 3 (Cancelación) | Si cancela, retorna a `GRUPOS_ABIERTO` sin cambios. |

## Notas de diseño y trazabilidad

- **Orden de prioridad (`RF-11`, `RN-02`)**: permite configurar la jerarquía entre `disponibilidad`, `distancia`, `precio` y `preferencias`.
- **Gobierno (`DuenoGrupo`)**: el creador adquiere inmediatamente las capacidades de `DuenoGrupo` dentro de `GRUPO_ABIERTO`.

## Referencias

- [Diagrama de contexto de `Usuario`](../../01-actores-casos-uso/diagramaContextoUsuario.puml) — `GRUPOS_ABIERTO --> GRUPO_ABIERTO : crearGrupo()`
- [Priorización de casos de uso](../../02-priorizar-casos-uso/README.md) — lote piloto `L0`
- [Modelo del dominio](../../../00-modelo-del-dominio/diagramaDeClasesFormal.puml) — clase `Grupo`

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
