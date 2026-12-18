<div align="right">

<sub>[Inicio](../../../../README.md) · [Estructura](../../../../ESTRUCTURA.md) · [RUP](../../../README.md) [ [Modelo del dominio](../../../00-modelo-del-dominio/README.md) · [Actores y casos de uso](../../01-actores-casos-uso/README.md) · [Priorización](../../02-priorizar-casos-uso/README.md) · [Detalle](../README.md) [ **`crearPlan()`** ] · [Prototipo navegable](../../04-prototipo-navegable/README.md) ] · [Documentación](../../../../docs/README.md)</sub>

</div>

# Planificador inteligente de planes > `crearPlan()`

<div align="center">

**[Información del caso de uso](#información-del-caso-de-uso)** &nbsp;·&nbsp; **[Flujo de eventos](#flujo-de-eventos)** &nbsp;·&nbsp; **[Notas de diseño](#notas-de-diseño-y-trazabilidad)** &nbsp;·&nbsp; **[Referencias](#referencias)**

</div>

Especificación y prototipado del caso de uso `crearPlan()` (lote `L0`, estado: `✅ completado`).

<div align="center">

| ![Especificación de `crearPlan()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/crearPlan/especificacion.svg) |
|-|
| <div align="right"><sup>Código fuente: [especificacion.puml](especificacion.puml)</sup></div> |

</div>

<div align="center">

| ![Wireframe de `crearPlan()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/crearPlan/wireframe.svg) |
|-|
| <div align="right"><sup>Código fuente: [wireframes.puml](wireframes.puml)</sup></div> |

</div>

## Información del caso de uso

<div align="center">

| Atributo | Valor |
|-|-|
| **Actor** | `Usuario` (pasa a ser `Promotor` del plan creado) |
| **Objetivo** | Proponer un nuevo `Plan` dentro de un `Grupo`, configurando horario, coste, mínimo de asistentes y registro automático en `Calendario` (`RF-06`, `RF-24`, `RF-27`) |
| **Tipo** | Primario, esencial |
| **Nivel** | Objetivo de usuario |

</div>

## Flujo de eventos

### Flujo principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
|:-:|-|
| 1 | `Usuario` solicita crear un plan desde `GRUPO_ABIERTO`. |
| 2 | El sistema permite introducir nombre, ubicación, coste aproximado, fecha, horario y configuración de mínimo de asistentes (`RF-27`). |
| 3 | `Usuario` introduce los datos y solicita crear. |
| 4 | El sistema crea `Plan` (`origen = miembro`, `estado = propuesto`), lo registra en `Calendario` (`RF-24`), asigna al usuario como `Promotor` y abre `PLAN_ABIERTO`. |

### Flujos alternativos y excepciones

| Punto de desviación | Descripción y resolución del sistema |
|-|-|
| Paso 4 (Datos inválidos) | Si faltan campos obligatorios, la hora de fin no es posterior o el mínimo es incoherente, retorna a `GRUPO_ABIERTO` con error. |
| Paso 3 (Cancelación) | Descarta los datos y vuelve a `GRUPO_ABIERTO`. |

## Notas de diseño y trazabilidad

- **Mínimo de asistentes (`RF-27`)**: definido al crear el plan según `Revision01` sección `4.6` para habilitar alarmas de `RN-09`.
- **Sin entidad `Día` (`RF-24`)**: escribe directamente sobre `Plan` y su registro en `Calendario`.

## Referencias

- [Diagrama de contexto de `Usuario`](../../01-actores-casos-uso/diagramaContextoUsuario.puml) — `GRUPO_ABIERTO --> PLAN_ABIERTO : crearPlan()`
- [Estados de `Plan`](../../../00-modelo-del-dominio/estados-entidades/plan.puml) — `[*] --> Propuesto`
- [Revision01](../../../../docs/sesiones/revision01.md) — `RF-24`, `RF-27`, sección `4.6`

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
