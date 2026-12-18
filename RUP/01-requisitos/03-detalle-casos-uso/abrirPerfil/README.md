<div align="right">

<sub>[Inicio](../../../../README.md) · [Estructura](../../../../ESTRUCTURA.md) · [RUP](../../../README.md) [ [Modelo del dominio](../../../00-modelo-del-dominio/README.md) · [Actores y casos de uso](../../01-actores-casos-uso/README.md) · [Priorización](../../02-priorizar-casos-uso/README.md) · [Detalle](../README.md) [ **`abrirPerfil()`** ] · [Prototipo navegable](../../04-prototipo-navegable/README.md) ] · [Documentación](../../../../docs/README.md)</sub>

</div>

# Planificador inteligente de planes > `abrirPerfil()`

<div align="center">

**[Información del caso de uso](#información-del-caso-de-uso)** &nbsp;·&nbsp; **[Flujo de eventos](#flujo-de-eventos)** &nbsp;·&nbsp; **[Notas de diseño](#notas-de-diseño-y-trazabilidad)** &nbsp;·&nbsp; **[Referencias](#referencias)**

</div>

Especificación y prototipado del caso de uso `abrirPerfil()` (lote `L1`, estado: `✅ completado`).

<div align="center">

| ![Especificación de `abrirPerfil()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/abrirPerfil/especificacion.svg) |
|-|
| <div align="right"><sup>Código fuente: [especificacion.puml](especificacion.puml)</sup></div> |

</div>

<div align="center">

| ![Wireframe de `abrirPerfil()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/abrirPerfil/wireframe.svg) |
|-|
| <div align="right"><sup>Código fuente: [wireframes.puml](wireframes.puml)</sup></div> |

</div>

## Información del caso de uso

<div align="center">

| Atributo | Valor |
|-|-|
| **Actor** | `Usuario` (heredado por `AdminGrupo`, `DuenoGrupo` y `Promotor`) |
| **Objetivo** | Consultar los datos personales, ubicación habitual, presupuesto máximo y preferencias del usuario (`PERFIL_ABIERTO`) |
| **Tipo** | Primario, esencial |
| **Nivel** | Objetivo de usuario |

</div>

## Flujo de eventos

### Flujo principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
|:-:|-|
| 1 | `Usuario` solicita abrir su perfil desde `SESION_INICIADA`. |
| 2 | El sistema muestra nombre, correo, ubicación habitual, presupuesto máximo y preferencias, habilitando `actualizarPerfil()`, `resetearIntereses()`, `eliminarPerfil()` y `abrirInicio()`. |

## Notas de diseño y trazabilidad

- **Correspondencia con el dominio**: expone exactamente los cinco atributos de `Usuario` en [`diagramaDeClasesFormal.puml`](../../../00-modelo-del-dominio/diagramaDeClasesFormal.puml).

## Referencias

- [Diagrama de contexto de `Usuario`](../../01-actores-casos-uso/diagramaContextoUsuario.puml) — `SESION_INICIADA --> PERFIL_ABIERTO : abrirPerfil()`
- [`actoresCasosUsoPerfil.puml`](../../01-actores-casos-uso/actoresCasosUsoPerfil.puml) — bloque `Perfil`
- [Priorización de casos de uso](../../02-priorizar-casos-uso/README.md) — clasificado en el lote `L1`
- [Modelo del dominio](../../../00-modelo-del-dominio/diagramaDeClasesFormal.puml) — clase `Usuario`

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
