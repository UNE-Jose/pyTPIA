<!--
  PLANTILLA DE CASO DE USO · PYTPIA (basada en SDR / pyCelda)
  ===========================================================
  Cómo usarla:
  1. Copia la carpeta `plantillaFolder/` completa dentro de `RUP/01-requisitos/03-detalle-casos-uso/`
     y renómbrala como `<nombreCasoUso>` (en camelCase, sin paréntesis, ej. `crearPlan`).
  2. Sustituye todo lo que va entre <ANGULOS>, incluidas las rutas relativas y los nombres de archivo SVG.
  3. Rellena primero `especificacion.puml`, después `wireframes.puml` y por último este `README.md`.
  4. Exporta los `.svg` a `images/RUP/01-requisitos/03-detalle-casos-uso/<nombreCasoUso>/`.
  5. Borra los bloques opcionales que no apliquen (comentarios HTML, notas o variantes de wireframe).
  6. Marca el avance del caso en `RUP/README.md` y enlázalo en `03-detalle-casos-uso/README.md`.

  Recordatorio de reglas (ver `ESTRUCTURA.md` y `03-detalle-casos-uso/README.md`):
  - Usa siempre rutas relativas (`../../../../`); nunca rutas que empiecen por `/images/` ni URLs a ramas de GitHub.
  - Deja una línea en blanco antes y después de encabezados, tablas, listas, citas y etiquetas `<div>`.
  - Dentro de `<div>`, deja también una línea en blanco antes y después del contenido Markdown.
  - Todo `.svg` debe incluir un texto alternativo (`alt`) descriptivo y enlazar a su `.puml` fuente.
-->

<div align="right">

<sub>[Inicio](../../../../README.md) · [Estructura](../../../../ESTRUCTURA.md) · [RUP](../../../README.md) [ [Modelo del dominio](../../../00-modelo-del-dominio/README.md) · [Actores y casos de uso](../../01-actores-casos-uso/README.md) · [Priorización](../../02-priorizar-casos-uso/README.md) · [Detalle](../README.md) [ **`<nombreCasoUso>()`** ] · [Prototipo navegable](../../04-prototipo-navegable/README.md) ] · [Documentación](../../../../docs/README.md)</sub>

</div>

# Planificador inteligente de planes > `<nombreCasoUso>()`

<div align="center">

**[Información del caso de uso](#información-del-caso-de-uso)** &nbsp;·&nbsp; **[Flujo de eventos](#flujo-de-eventos)** &nbsp;·&nbsp; **[Notas de diseño](#notas-de-diseño-y-trazabilidad)** &nbsp;·&nbsp; **[Referencias](#referencias)**

</div>

Especificación y prototipado del caso de uso `<nombreCasoUso>()` (lote `<L0 / L1 / L2 / L3>`, estado: `⏳ pendiente` / `🟡 en curso` / `✅ completado`).

<div align="center">

| ![Especificación de `<nombreCasoUso>()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/<nombreCasoUso>/especificacion.svg) |
|-|
| <div align="right"><sup>Código fuente: [especificacion.puml](especificacion.puml)</sup></div> |

</div>

<!-- Caso con un único wireframe (borra el bloque de múltiples variantes si solo hay una pantalla): -->
<div align="center">

| ![Wireframe de `<nombreCasoUso>()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/<nombreCasoUso>/wireframe.svg) |
|-|
| <div align="right"><sup>Código fuente: [wireframes.puml](wireframes.puml)</sup></div> |

</div>

<!--
  Caso con múltiples variantes de wireframe (por ejemplo éxito/error o recomendación/confirmación):
  sustituye el bloque anterior por esta tabla y ajusta los nombres `wireframe-<variante>.svg`:

<div align="center">

| <Variante 1 (ej. Formulario / Listado)> | <Variante 2 (ej. Error / Recomendación)> |
|:-:|:-:|
| ![Wireframe `<variante1>` de `<nombreCasoUso>()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/<nombreCasoUso>/wireframe-<variante1>.svg) | ![Wireframe `<variante2>` de `<nombreCasoUso>()`](../../../../images/RUP/01-requisitos/03-detalle-casos-uso/<nombreCasoUso>/wireframe-<variante2>.svg) |
| | <div align="right"><sup>Código fuente: [wireframes.puml](wireframes.puml)</sup></div> |

</div>
-->

## Información del caso de uso

<div align="center">

| Atributo | Valor |
|-|-|
| **Actor** | `<UsuarioNoRegistrado / Usuario / Tiempo>` |
| **Objetivo** | <Verbo en infinitivo + qué consigue el actor con la entidad del dominio> |
| **Tipo** | `<Primario / Secundario>`, `<esencial / real>` |
| **Nivel** | `<Objetivo de usuario / Subfunción>` |

</div>

## Flujo de eventos

### Flujo principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
|:-:|-|
| 1 | `<Actor>` solicita `<acción del caso de uso>` desde `<ESTADO_ORIGEN>`. |
| 2 | El sistema presenta `<pantalla, listado o campos a introducir>`. |
| 3 | `<Actor>` `<introduce / selecciona>` `<datos o selección>` y solicita `<confirmar / guardar / ejecutar>`. |
| 4 | El sistema `<valida / presenta el resultado>` y transiciona a `<ESTADO_DESTINO>`. |

### Flujos alternativos y excepciones

| Punto de desviación | Descripción y resolución del sistema |
|-|-|
| Paso `<N>` (`<Condición de fallo o regla de negocio>`) | Si `<condición evaluada en <<choice>>>`, el sistema presenta `<mensaje de error o bloqueo>` y transiciona a `<ESTADO_SALIDA>`. |
| Paso `<N>` (`<Cancelación explícita, solo si aplica>`) | Si `<Actor>` solicita cancelar en la confirmación, el sistema no aplica cambios y retorna a `<ESTADO_SALIDA>`. |

## Notas de diseño y trazabilidad

- **Reglas aplicadas**: `<Criterio de validación, equidad grupal o regla de negocio RN-xx heredada del modelo del dominio>`.
- **Correspondencia con el wireframe**: `<Aclaraciones sobre campos obligatorios, explicaciones IA o botones condicionales que no quepan en Salt>`.

## Referencias

- [Diagrama de contexto de `Usuario`](../../01-actores-casos-uso/diagramaContextoUsuario.puml) — `<ESTADO_ORIGEN> --> <ESTADO_DESTINO> : <nombreCasoUso>()`
- [`actoresCasosUso<Bloque>.puml`](../../01-actores-casos-uso/actoresCasosUso<Bloque>.puml) — catálogo de casos de uso del bloque `<Perfil / Grupos / Tiempo / Planes / Actividades>`
- [Priorización de casos de uso](../../02-priorizar-casos-uso/README.md) — clasificado en el lote `<L0 / L1 / L2 / L3>`
- [Modelo del dominio](../../../00-modelo-del-dominio/diagramaDeClasesFormal.puml) — `<Entidad>` y relaciones implicadas
- [Estados de `<Entidad>`](../../../00-modelo-del-dominio/estados-entidades/<entidad>.puml) — `<transición de estado asociada (borrar si no aplica)>`
- [Propuesta inicial](../../../../docs/propuesta/README.md) — requisitos `<RF-xx / RNF-xx / RN-xx>` o decisión `<D-xx>`

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
