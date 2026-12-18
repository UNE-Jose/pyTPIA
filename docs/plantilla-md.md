<!--
  PLANTILLA GENERAL DE DOCUMENTO MARKDOWN · PYTPIA
  ================================================
  Cómo usarla:
  1. Copia este archivo en la carpeta destino con su nombre definitivo
     (usa `README.md` si es el índice de una carpeta, o `<nombre-en-kebab-case>.md`).
  2. Sustituye todo lo que va entre <ANGULOS>, incluidas las rutas relativas y anclas.
  3. Borra los bloques opcionales que no apliquen (alertas, diagramas o desplegables).
  4. Mantén siempre: barra de navegación superior, único `# H1`, resumen inicial y pie común.

  Recordatorio de reglas (ver `ESTRUCTURA.md`):
  - Deja una línea en blanco antes y después de encabezados, tablas, listas, citas y etiquetas `<div>` / `<details>`.
  - Dentro de `<div>` o `<details>`, deja también una línea en blanco antes y después del contenido Markdown.
  - Incrusta siempre imágenes `.svg` (nunca `.puml` directamente) con `alt` descriptivo y enlace al `.puml` fuente.
  - Usa rutas relativas para enlaces internos; nunca URLs absolutas a ramas de GitHub.
  - Iconos estándar de estado: ✅ completado · 🟡 en curso · ⏳ pendiente · — no aplica / fuera de alcance.
-->

<!--
  Ajusta <ruta-raiz> según la profundidad del archivo:
  · Raíz del repo:        elimina "<ruta-raiz>/"  -> [Inicio](README.md)
  · 1 nivel (docs/, RUP/): usa ".."                -> [Inicio](../README.md)
  · 2 niveles:            usa "../.."             -> [Inicio](../../README.md)
  · 3 niveles:            usa "../../.."          -> [Inicio](../../../README.md)
  · 4 niveles:            usa "../../../.."       -> [Inicio](../../../../README.md)
  Si el archivo pertenece a RUP/ o docs/, muestra los subenlaces de esa sección entre [ ... ]:
  · Dentro de RUP/:           RUP [ [Modelo del dominio](...) · [Actores y casos de uso](...) · [Priorización](...) · [Detalle](...) · [Prototipo navegable](...) ]
  · Dentro de docs/:          Documentación [ [Propuesta inicial](...) · [Revision01](...) · [Scripts](...) ]

  Barra de navegación superior para copiar al crear el documento (no se incluye activa en esta plantilla para que la plantilla no sea navegable):
  <div align="right">

  <sub>[Inicio](<ruta-raiz>/README.md) · [Estructura](<ruta-raiz>/ESTRUCTURA.md) · [RUP](<ruta-raiz>/RUP/README.md) · [Documentación](<ruta-raiz>/docs/README.md) [ **<Nombre en barra>** ]</sub>

  </div>
-->

# <Título del documento>

<!-- Índice interno: obligatorio cuando el documento tenga 3 o más apartados `##`. -->
<div align="center">

**[Sección 1](#sección-1)** &nbsp;·&nbsp; **[Sección 2](#sección-2)** &nbsp;·&nbsp; **[Referencias](#referencias)**

</div>

<Resumen introductorio de 1 a 3 líneas: qué recoge este documento, cuál es su alcance y en qué estado se encuentra.>

<!-- Aviso opcional (borra este bloque si no aplica). No anides ni encadenes dos alertas seguidas. -->
> [!NOTE]
> <Nota breve sobre alcance, estado de validación o dependencia de otro artefacto.>

## <Sección 1>

<Introducción breve de la sección (1-2 líneas).>

| <Elemento> | <Descripción> | <Estado> | <Referencia> |
|-|-|:-:|-|
| `<Identificador>` | <Detalle conciso> | ✅ | [<Archivo>](<ruta-relativa>) |
| `<Identificador>` | <Detalle conciso> | ⏳ | — |

### <Subsección 1.1>

- **`<Concepto o regla>`**: <explicación clara y directa; si proviene de un documento base, cita la sección o fuente.>
- **`<Decisión D-xx>`**: <criterio adoptado por el grupo y su motivo.>

## <Sección 2>

<!-- Bloque de diagrama opcional: elimina si este documento no incluye gráficos PlantUML. -->
<div align="center">

![<Descripción clara del diagrama>](<ruta-raiz>/images/RUP/<fase>/<actividad>/<nombre>.svg)

<sub>Código fuente: [<nombre>.puml](<nombre>.puml)</sub>

</div>

<!-- Desplegable opcional para tablas largas o historial (borra si no aplica). -->
<details>
<summary><b><Detalle adicional o historial></b></summary>
<br>

| <Versión / Ítem> | <Cambio> | <Evidencia> |
|:-:|-|-|
| `<v1>` | <Qué cambió> | [<Ver>](<ruta-relativa>) |

</details>

## Referencias

- [<Documento o artefacto relacionado>](<ruta-relativa>) — <qué aporta o por qué se enlaza.>

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
