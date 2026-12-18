<div align="right">

<sub>[Inicio](../../../../README.md) · [Estructura](../../../../ESTRUCTURA.md) · [RUP](../../../README.md) [ [Modelo del dominio](../../../00-modelo-del-dominio/README.md) · [Actores y casos de uso](../../01-actores-casos-uso/README.md) · [Priorización](../../02-priorizar-casos-uso/README.md) · [Detalle](../README.md) [ **`registrarUsuario()`** ] · [Prototipo navegable](../../04-prototipo-navegable/README.md) ] · [Documentación](../../../../docs/README.md)</sub>

</div>

# Planificador inteligente de planes > `registrarUsuario()`

<div align="center">

**[Información del caso de uso](#información-del-caso-de-uso)** &nbsp;·&nbsp; **[Flujo de eventos](#flujo-de-eventos)** &nbsp;·&nbsp; **[Notas de diseño](#notas-de-diseño-y-trazabilidad)** &nbsp;·&nbsp; **[Referencias](#referencias)**

</div>

Especificación y prototipado del caso de uso `registrarUsuario()` (lote `L1`, estado: `✅ completado`).

<div align="center">

| ![Especificación de `registrarUsuario()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/registrarUsuario/especificacion.svg) |
|-|
| <div align="right"><sup>Código fuente: [especificacion.puml](especificacion.puml)</sup></div> |

</div>

<div align="center">

| Formulario de registro | Error de validación |
|:-:|:-:|
| ![Wireframe `Formulario de registro` de `registrarUsuario()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/registrarUsuario/wireframe.svg) | ![Wireframe `Error de validación` de `registrarUsuario()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/registrarUsuario/wireframe-error.svg) |
| <div align="right"><sup>Código fuente: [wireframes.puml](wireframes.puml)</sup></div> |

</div>

## Información del caso de uso

<div align="center">

| Atributo | Valor |
|-|-|
| **Actor** | `UsuarioNoRegistrado` |
| **Objetivo** | Crear una nueva cuenta de `Usuario` (con `Calendario` inicial asociado) y ofrecer opcionalmente `caracterizarUsuario()` |
| **Tipo** | Primario, esencial |
| **Nivel** | Objetivo de usuario |

</div>

## Flujo de eventos

### Flujo principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
|:-:|-|
| 1 | `UsuarioNoRegistrado` solicita registrarse desde `SESION_CERRADA`. |
| 2 | El sistema permite introducir nombre, correo, contraseña, ubicación habitual y presupuesto máximo. |
| 3 | `UsuarioNoRegistrado` introduce sus datos y solicita confirmar el registro. |
| 4 | El sistema valida que el correo no esté duplicado, crea `Usuario` y su `Calendario` (`1:1`), presenta la confirmación (ofreciendo extender a `caracterizarUsuario()`) y retorna a `SESION_CERRADA`. |

### Flujos alternativos y excepciones

| Punto de desviación | Descripción y resolución del sistema |
|-|-|
| Paso 4 (Correo duplicado o datos inválidos) | Si el correo ya existe o falta un dato obligatorio, el sistema presenta un mensaje de error y retorna a `SESION_CERRADA` sin crear cuenta. |
| Paso 3 (Cancelación) | Si `UsuarioNoRegistrado` solicita cancelar, el sistema descarta los datos y retorna a `SESION_CERRADA`. |

## Notas de diseño y trazabilidad

- **Reglas aplicadas**: unicidad de correo por `Usuario` y creación automática del `Calendario` personal asociado (`1:1` en `diagramaDeClasesFormal.puml`), conforme a `RF-01` y `RF-02`.
- **Extensión *cold start***: tras completar el alta, el flujo puede extender (`<<extend>>`) hacia [`caracterizarUsuario()`](../caracterizarUsuario/README.md) según `RF-30`.

## Referencias

- [`actoresCasosUsoPerfil.puml`](../../01-actores-casos-uso/actoresCasosUsoPerfil.puml) — catálogo de casos de uso del bloque `Perfil` (`registrarUsuario ..> caracterizarUsuario : <<extend>>`)
- [Priorización de casos de uso](../../02-priorizar-casos-uso/README.md) — clasificado en el lote `L1`
- [Modelo del dominio](../../../00-modelo-del-dominio/diagramaDeClasesFormal.puml) — entidades `Usuario` y `Calendario`
- [Propuesta inicial](../../../../docs/propuesta/README.md) — requisitos `RF-01`, `RF-02`

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
