<div align="right">

<sub>[Inicio](../../../../README.md) · [Estructura](../../../../ESTRUCTURA.md) · [RUP](../../../README.md) [ [Modelo del dominio](../../../00-modelo-del-dominio/README.md) · [Actores y casos de uso](../../01-actores-casos-uso/README.md) · [Priorización](../../02-priorizar-casos-uso/README.md) · [Detalle](../README.md) [ **`iniciarSesion()`** ] · [Prototipo navegable](../../04-prototipo-navegable/README.md) ] · [Documentación](../../../../docs/README.md)</sub>

</div>

# Planificador inteligente de planes > `iniciarSesion()`

<div align="center">

**[Información del caso de uso](#información-del-caso-de-uso)** &nbsp;·&nbsp; **[Flujo de eventos](#flujo-de-eventos)** &nbsp;·&nbsp; **[Notas de diseño](#notas-de-diseño-y-trazabilidad)** &nbsp;·&nbsp; **[Referencias](#referencias)**

</div>

Especificación y prototipado del caso de uso `iniciarSesion()` (lote `L1`, estado: `✅ completado`).

<div align="center">

| ![Especificación de `iniciarSesion()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/iniciarSesion/especificacion.svg) |
|-|
| <div align="right"><sup>Código fuente: [especificacion.puml](especificacion.puml)</sup></div> |

</div>

<div align="center">

| Acceso normal | Credenciales inválidas |
|:-:|:-:|
| ![Wireframe `Acceso normal` de `iniciarSesion()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/iniciarSesion/wireframe.svg) | ![Wireframe `Credenciales inválidas` de `iniciarSesion()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/iniciarSesion/wireframe-error.svg) |
| <div align="right"><sup>Código fuente: [wireframes.puml](wireframes.puml)</sup></div> |

</div>

## Información del caso de uso

<div align="center">

| Atributo | Valor |
|-|-|
| **Actor** | `UsuarioNoRegistrado` |
| **Objetivo** | Autenticar las credenciales del usuario y abrir su panel principal (`SESION_INICIADA`) |
| **Tipo** | Primario, esencial |
| **Nivel** | Objetivo de usuario |

</div>

## Flujo de eventos

### Flujo principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
|:-:|-|
| 1 | `UsuarioNoRegistrado` solicita iniciar sesión en `SESION_CERRADA`. |
| 2 | El sistema permite introducir correo y contraseña. |
| 3 | `UsuarioNoRegistrado` introduce sus credenciales y solicita acceder. |
| 4 | El sistema valida las credenciales, abre la sesión y transiciona a `SESION_INICIADA` ejecutando `abrirInicio()`. |

### Flujos alternativos y excepciones

| Punto de desviación | Descripción y resolución del sistema |
|-|-|
| Paso 4 (Credenciales inválidas) | Si el correo o la contraseña no coinciden, el sistema presenta error de autenticación y permanece en `SESION_CERRADA`. |

## Notas de diseño y trazabilidad

- **Correspondencia con el contexto**: reproduce el par `SESION_CERRADA --> SESION_INICIADA : iniciarSesion()` y `SESION_CERRADA --> SESION_CERRADA : iniciarSesion()` de los tres diagramas de contexto.
- **Aterrizaje en inicio**: tras autenticarse, el usuario aterriza en [`abrirInicio()`](../abrirInicio/README.md) (`RF-21`).

## Referencias

- [Diagrama de contexto de `Usuario`](../../01-actores-casos-uso/diagramaContextoUsuario.puml) — `SESION_CERRADA --> SESION_INICIADA / SESION_CERRADA : iniciarSesion()`
- [`actoresCasosUsoPerfil.puml`](../../01-actores-casos-uso/actoresCasosUsoPerfil.puml) — bloque `Perfil`
- [Priorización de casos de uso](../../02-priorizar-casos-uso/README.md) — clasificado en el lote `L1`
- [Propuesta inicial](../../../../docs/propuesta/README.md) — `RF-01`, `RNF-03`

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
