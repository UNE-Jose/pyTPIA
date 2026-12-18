<div align="right">

<sub>[Inicio](../../../../README.md) · [Estructura](../../../../ESTRUCTURA.md) · [RUP](../../../README.md) [ [Modelo del dominio](../../../00-modelo-del-dominio/README.md) · [Actores y casos de uso](../../01-actores-casos-uso/README.md) · [Priorización](../../02-priorizar-casos-uso/README.md) · [Detalle](../README.md) [ **`caracterizarUsuario()`** ] · [Prototipo navegable](../../04-prototipo-navegable/README.md) ] · [Documentación](../../../../docs/README.md)</sub>

</div>

# Planificador inteligente de planes > `caracterizarUsuario()`

<div align="center">

**[Información del caso de uso](#información-del-caso-de-uso)** &nbsp;·&nbsp; **[Flujo de eventos](#flujo-de-eventos)** &nbsp;·&nbsp; **[Notas de diseño](#notas-de-diseño-y-trazabilidad)** &nbsp;·&nbsp; **[Referencias](#referencias)**

</div>

Especificación y prototipado del caso de uso `caracterizarUsuario()` (lote `L2`, estado: `✅ completado`).

<div align="center">

| ![Especificación de `caracterizarUsuario()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/caracterizarUsuario/especificacion.svg) |
|-|
| <div align="right"><sup>Código fuente: [especificacion.puml](especificacion.puml)</sup></div> |

</div>

<div align="center">

| ![Wireframe de `caracterizarUsuario()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/caracterizarUsuario/wireframe.svg) |
|-|
| <div align="right"><sup>Código fuente: [wireframes.puml](wireframes.puml)</sup></div> |

</div>

## Información del caso de uso

<div align="center">

| Atributo | Valor |
|-|-|
| **Actor** | `UsuarioNoRegistrado` / `Usuario` (extensión de `registrarUsuario()` e inclusión de `resetearIntereses()`) |
| **Objetivo** | Calibrar los gustos iniciales del usuario (*cold start*) mediante selección de planes favoritos y reordenación asistida por IA |
| **Tipo** | Secundario, esencial |
| **Nivel** | Subfunción |

</div>

## Flujo de eventos

### Flujo principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
|:-:|-|
| 1 | Al extender `registrarUsuario()` o incluir desde `resetearIntereses()`, el sistema inicia `caracterizarUsuario()`. |
| 2 | El sistema presenta ejemplos de planes y actividades por estacionalidad y permite seleccionar favoritos. |
| 3 | El actor selecciona sus opciones preferidas y solicita la sugerencia de ordenación de la IA. |
| 4 | El sistema muestra el ranking sugerido y permite reordenar manualmente las preferencias. |
| 5 | El actor confirma su orden definitivo y el sistema actualiza `Usuario.preferencias`. |

### Flujos alternativos y excepciones

| Punto de desviación | Descripción y resolución del sistema |
|-|-|
| Paso 5 (Sin selección) | Si no se marca ninguna preferencia, el sistema presenta aviso y no modifica `Usuario.preferencias`. |
| Paso 3/5 (Omitir) | Si el actor solicita omitir el proceso, el sistema cierra el asistente sin guardar preferencias. |

## Notas de diseño y trazabilidad

- **Reglas aplicadas**: cubre `RF-30` (*cold start* de 3–5 minutos acordado en `Revision01` sección 4.8) y `RF-25` (estacionalidad por temporadas); la IA forma parte del sistema (`D-05`).
- **Integración**: reutilizado tanto desde `registrarUsuario()` (`<<extend>>`) como desde `resetearIntereses()` (`<<include>>`).

## Referencias

- [`actoresCasosUsoPerfil.puml`](../../01-actores-casos-uso/actoresCasosUsoPerfil.puml) — relaciones `<<extend>>` e `<<include>>`
- [Priorización de casos de uso](../../02-priorizar-casos-uso/README.md) — clasificado en el lote `L2`
- [Modelo del dominio](../../../00-modelo-del-dominio/diagramaDeClasesFormal.puml) — atributo `preferencias` de `Usuario`
- [Revision01](../../../../docs/sesiones/revision01.md) — requisito `RF-30` y sección `4.8`

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
