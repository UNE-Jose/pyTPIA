<div align="right">

<sub>[Inicio](README.md) · **Estructura** · [RUP](RUP/README.md) · [Documentación](docs/README.md)</sub>

</div>

# Estructura y organización del repositorio

<div align="center">

**[Principios](#principios-de-organización)** &nbsp;·&nbsp; **[Mapa completo](#mapa-completo-del-repositorio)** &nbsp;·&nbsp; **[Cómo funciona cada carpeta](#cómo-funciona-cada-carpeta)** &nbsp;·&nbsp; **[Nomenclatura y reglas](#nomenclatura-y-flujo-de-trabajo)** &nbsp;·&nbsp; **[Normas para `.md`](#cómo-redactar-y-estructurar-archivos-markdown)**

</div>

Guía detallada de cómo está organizado el repositorio `pyTPIA` y qué reglas sigue cada archivo. La estructura adopta la organización del repositorio de referencia **`26-27-IdSw1-SDR`** (basado a su vez en [`pyCelda`](https://github.com/mmasias/pyCeldaPublico)), adaptada al proyecto del **Planificador inteligente de planes entre amigos**.

## Principios de organización

| | Regla estructural | Por qué se organiza así |
|:-:|-|-|
| 🧭 | **Separación entre `RUP/` y `docs/`** | `RUP/` aloja exclusivamente artefactos de ingeniería (modelo del dominio, estados, casos de uso, diagramas de contexto, priorización y futuras especificaciones). `docs/` guarda los documentos de partida, la propuesta inicial, las actas de reunión y las plantillas. |
| 🪞 | **Espejo 1:1 entre fuentes `.puml` y `.svg`** | Los códigos fuente PlantUML viven dentro de `RUP/`; sus diagramas exportados en `.svg` viven en `images/RUP/` replicando exactamente las mismas subcarpetas. Así los fuentes no se mezclan con imágenes generadas. |
| 📑 | **Un `README.md` por nivel** | Cada carpeta relevante tiene su propio `README.md` que indexa su contenido, enlaza los diagramas y documenta las decisiones tomadas en ese nivel, manteniendo ligera la portada principal. |
| 🔗 | **Trazabilidad de extremo a extremo** | Todo requisito nace en [`docs/propuesta/`](docs/propuesta/README.md) o en futuras actas de [`docs/sesiones/`](docs/sesiones/README.md), pasa al vocabulario de [`RUP/00-modelo-del-dominio/`](RUP/00-modelo-del-dominio/README.md), se traduce a acciones en [`RUP/01-requisitos/01-actores-casos-uso/`](RUP/01-requisitos/01-actores-casos-uso/README.md), se prioriza en [`02-priorizar-casos-uso/`](RUP/01-requisitos/02-priorizar-casos-uso/README.md) y mantiene enlace bidireccional con [`RUP/README.md`](RUP/README.md). |
| 🧱 | **Independencia tecnológica** | Ningún artefacto de Requisitos fija frameworks, motores de base de datos, APIs externas o detalles de interfaz concretos. La definición de algoritmos concretos de IA y arquitectura técnica corresponde a fases posteriores (`02-analisis/`, `03-diseño/`, `04-desarrollo/`). |

## Mapa completo del repositorio

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="images/portada/mapa-oscuro.svg">
  <img src="images/portada/mapa-claro.svg" alt="Arquitectura del repositorio pyTPIA: docs/, RUP/ e images/">
</picture>

<br>

```text
pyTPIA/
├── README.md                                     # Portada principal del proyecto y resumen ejecutivo
├── ESTRUCTURA.md                                 # Esta guía de estructura, reglas y flujo de trabajo
├── .gitattributes                                # Configuración de GitHub Linguist (*.md y *.puml)
│
├── RUP/                                          # Artefactos de ingeniería organizados por disciplina RUP
│   ├── README.md                                 # Concentrador de fases y matriz de trazabilidad (47 CdU)
│   ├── 00-modelo-del-dominio/                    # Modelado del dominio
│   │   ├── README.md                             # Explicación del modelo v3, estados, objetos y decisiones
│   │   ├── diagramaDeClases.puml                 # Diagrama de clases (sin atributos)
│   │   ├── diagramaDeClasesFormal.puml           # Diagrama de clases formal (con atributos)
│   │   ├── diagramaDeObjetos.puml                # Diagrama de objetos ilustrativo (plan concreto)
│   │   └── estados-entidades/                    # Máquinas de estados de entidades vivas
│   │       ├── plan.puml                         # Ciclo de vida de Plan
│   │       └── actividad.puml                    # Ciclo de vida de Actividad
│   └── 01-requisitos/                            # Disciplina de Requisitos
│       ├── 01-actores-casos-uso/                 # Actores, casos de uso por bloque y contexto
│       │   ├── README.md                         # Catálogo, diagrama de contexto y criterios
│       │   ├── actoresCasosUsoPerfil.puml        # Casos de uso del bloque Perfil
│       │   ├── actoresCasosUsoGrupos.puml        # Casos de uso del bloque Grupos
│       │   ├── actoresCasosUsoTiempo.puml        # Casos de uso del bloque Tiempo (Calendario)
│       │   ├── actoresCasosUsoPlanes.puml        # Casos de uso del bloque Planes
│       │   ├── actoresCasosUsoActividades.puml   # Casos de uso del bloque Actividades
│       │   ├── diagramaContextoUsuario.puml      # Diagrama de contexto del actor Usuario
│       │   ├── diagramaContextoDuenoGrupo.puml   # Diagrama de contexto del actor DuenoGrupo
│       │   └── diagramaContextoPromotor.puml     # Diagrama de contexto del actor Promotor
│       ├── 02-priorizar-casos-uso/               # Priorización por lotes (L0–L3)
│       │   └── README.md                         # Criterios y clasificación de los 47 CdU
│       ├── 03-detalle-casos-uso/                 # Detalle y prototipado (47/47 completados)
│       │   ├── README.md                         # Convenciones y catálogo de los 47 CdU
│       │   ├── plantillaFolder/                  # Plantilla base (README.md, especificacion.puml, wireframes.puml)
│       │   └── <casoUso>/                        # 47 carpetas con especificación y wireframes Salt
│       └── 04-prototipo-navegable/               # Prototipo interactivo por rol y estado de contexto
│           ├── README.md                         # Índice de recorridos por actor (`Usuario`, `DuenoGrupo`, `Promotor`)
│           ├── usuario/                          # 26 pantallas enlazadas del rol Usuario
│           ├── duenoGrupo/                       # 31 pantallas enlazadas del rol DuenoGrupo
│           └── promotor/                         # 38 pantallas enlazadas del rol Promotor
│
├── docs/                                         # Documentación de apoyo fuera de RUP
│   ├── README.md                                 # Índice de documentación, propuesta y sesiones
│   ├── plantilla-md.md                           # Plantilla oficial para nuevos documentos .md
│   ├── propuesta/                                # Origen de la idea del proyecto
│   │   ├── README.md                             # Análisis estructurado de requisitos, dudas y glosario
│   │   └── email.txt                             # Texto original del correo de propuesta
│   ├── scripts/                                  # Generadores auxiliares del prototipo navegable
│   │   ├── README.md                             # Manual de uso y regeneración del prototipo
│   │   ├── generar_mockup_navegable.ps1          # Generador PowerShell de pantallas por rol
│   │   └── generar_mockup_navegable.py           # Versión Python equivalente del generador
│   └── sesiones/                                 # Actas y transcripciones de revisiones y reuniones
│       ├── README.md                             # Plantilla oficial para nuevas actas (`sesionNN.md` / `revisionNN.md`)
│       ├── revision01.md                         # Acta de la primera revisión técnica RUP (16/12/2026)
│       └── transcripts/                          # Transcripciones literales con marcas de tiempo
│           ├── README.md                         # Plantilla oficial para transcripciones
│           └── revision01.md                     # Transcripción literal de la revisión 01
│
└── images/                                       # Todos los recursos visuales del repositorio
    ├── portada/                                  # Portada, estado y mapa (tema claro y oscuro)
    │   ├── portada-claro.svg
    │   ├── portada-oscuro.svg
    │   ├── estado-claro.svg
    │   ├── estado-oscuro.svg
    │   ├── mapa-claro.svg
    │   └── mapa-oscuro.svg
    ├── pizarras/                                 # Bocetos previos a PlantUML
    │   └── bocetoInicial.jpeg                    # Boceto original de dominio y casos de uso
    └── RUP/                                      # Espejo 1:1 de RUP/ con los diagramas exportados (.svg)
        ├── 00-modelo-del-dominio/
        │   ├── diagramaDeClases.svg
        │   ├── diagramaDeClasesFormal.svg
        │   ├── diagramaDeObjetos.svg
        │   └── estados-entidades/
        │       ├── plan.svg
        │       └── actividad.svg
        └── 01-requisitos/
            ├── 01-actores-casos-uso/
            │   ├── actoresCasosUsoPerfil.svg
            │   ├── actoresCasosUsoGrupos.svg
            │   ├── actoresCasosUsoTiempo.svg
            │   ├── actoresCasosUsoPlanes.svg
            │   ├── actoresCasosUsoActividades.svg
            │   ├── diagramaContextoUsuario.svg
            │   ├── diagramaContextoDuenoGrupo.svg
            │   └── diagramaContextoPromotor.svg
            └── 03-detalle-casos-uso/
                └── <casoUso>/                    # 47 carpetas con especificacion.svg y wireframe*.svg
```

## Cómo funciona cada carpeta

### 1. Raíz del repositorio

| Archivo | Función |
|-|-|
| [`README.md`](README.md) | Punto de entrada visual: resume el problema, el equipo, la propuesta, la foto vigente del modelo y el estado del trabajo. No duplica inventarios técnicos; enlaza hacia `RUP/`, `docs/` y `ESTRUCTURA.md`. |
| [`ESTRUCTURA.md`](ESTRUCTURA.md) | Guía de arquitectura documental del repositorio: explica el porqué de cada carpeta, las reglas de nombrado y cómo añadir nuevos artefactos sin romper la trazabilidad. |
| [`.gitattributes`](.gitattributes) | Indica a GitHub Linguist que contabilice `.md` y `.puml` sin que los `.svg` generados distorsionen las estadísticas. |

### 2. `RUP/` — Ingeniería y trazabilidad

Sigue directamente la numeración y jerarquía adoptada en `SDR` y `pyCelda`:

| Carpeta | Contenido y reglas |
|-|-|
| [`RUP/README.md`](RUP/README.md) | **Índice concentrador**: reúne el estado de cada fase RUP y la matriz completa de trazabilidad de los **47 casos de uso** identificados. |
| [`RUP/00-modelo-del-dominio/`](RUP/00-modelo-del-dominio/README.md) | Contiene el modelo del dominio vigente en dos diagramas con las mismas clases y relaciones: `diagramaDeClases.puml` (sin atributos) y `diagramaDeClasesFormal.puml` (con atributos), sin sufijos de versión en el nombre del archivo para no romper enlaces al iterar, un ejemplo de instancias concretas en `diagramaDeObjetos.puml` y `estados-entidades/` con las máquinas de estados (`plan.puml`, `actividad.puml`) expresadas en términos del dominio e independientes de los casos de uso. |
| [`RUP/01-requisitos/01-actores-casos-uso/`](RUP/01-requisitos/01-actores-casos-uso/README.md) | Contiene los diagramas de actores y casos de uso (`actoresCasosUso<Bloque>.puml`) y los diagramas de contexto por rol (`diagramaContextoUsuario.puml`, `diagramaContextoDuenoGrupo.puml`, `diagramaContextoPromotor.puml`). Cada diagrama de contexto fija en qué estado está disponible cada transición y con qué nombre exacto de caso de uso. |
| [`RUP/01-requisitos/02-priorizar-casos-uso/`](RUP/01-requisitos/02-priorizar-casos-uso/README.md) | Contiene la priorización de los 47 casos de uso por lotes (`L0`–`L3`) atendiendo a relevancia funcional y dependencias estructurales. |
| [`RUP/01-requisitos/03-detalle-casos-uso/`](RUP/01-requisitos/03-detalle-casos-uso/README.md) | Aloja una carpeta por cada caso de uso detallado (`<nombreCasoUso>/`), con tres ficheros por caso (`especificacion.puml`, `wireframes.puml`, `README.md`) — 47/47 completados. Incluye `plantillaFolder/`. |
| [`RUP/01-requisitos/04-prototipo-navegable/`](RUP/01-requisitos/04-prototipo-navegable/README.md) | Prototipo navegable interactivo generado desde los diagramas de contexto y wireframes Salt, organizado por actor (`usuario/`, `duenoGrupo/`, `promotor/`). Conserva en todas sus pantallas la barra superior estándar de `RUP/`. |

<details>
<summary><b>Cómo escala la estructura a fases posteriores</b> (Análisis, Diseño y Desarrollo)</summary>
<br>

Cuando el proyecto avance hacia la implementación de la aplicación y su motor de recomendación con IA, `RUP/` crece añadiendo las carpetas de las fases siguientes sin mover nada de lo anterior:

| Carpeta futura | Disciplina | Qué contiene según `pyCelda` / `SDR` |
|-|-|-|
| `RUP/02-analisis/` | Análisis (MVC agnóstico) | `diagrama-clases-analisis.puml` consolidado y `casos-uso/<cu>/colaboracion.puml` + `README.md` (Vista / Controlador / Modelo). |
| `RUP/03-diseño/` | Diseño (dependiente de tecnología) | `configuracion-proyecto.md`, `modelo-datos/DER.puml`, `diagrama-clases-diseño.puml`, diseño del motor IA, `despliegue/` y `casos-uso/<cu>/secuencia.puml` + `README.md`. |
| `RUP/04-desarrollo/` | Implementación | `casos-uso/<cu>/README.md` con contratos y enlaces al código fuente real (sin duplicarlo). |

</details>

### 3. `docs/` — Documentación de apoyo

| Ruta | Función |
|-|-|
| [`docs/README.md`](docs/README.md) | Índice de la documentación de apoyo fuera de `RUP/`. |
| [`docs/propuesta/README.md`](docs/propuesta/README.md) | Ficha de la propuesta inicial extraída de [`email.txt`](docs/propuesta/email.txt), con requisitos (`RF`, `RNF`, `RN`), decisiones de modelado (`D-xx`), glosario inicial y dudas abiertas. |
| [`docs/scripts/README.md`](docs/scripts/README.md) | Manual y utilidades (`generar_mockup_navegable.ps1` / `.py`) para regenerar el prototipo en [`RUP/01-requisitos/04-prototipo-navegable/`](RUP/01-requisitos/04-prototipo-navegable/README.md). |
| [`docs/plantilla-md.md`](docs/plantilla-md.md) | Plantilla común que debe copiarse al crear cualquier nuevo documento `.md` general o índice `README.md`. |
| [`docs/sesiones/README.md`](docs/sesiones/README.md) | Plantilla común para redactar actas de reunión o revisión (`sesionNN.md` / `revisionNN.md`). |
| [`docs/sesiones/transcripts/README.md`](docs/sesiones/transcripts/README.md) | Plantilla común para transcripciones literales con marcas temporales `[hh:mm:ss]`. |
| [`docs/sesiones/revision01.md`](docs/sesiones/revision01.md) | Acta de `Revision01` (`16/12/2026`) y su [transcripción](docs/sesiones/transcripts/revision01.md). |

### 4. `images/` — Recursos gráficos

| Subcarpeta | Qué guarda | Regla |
|-|-|-|
| `images/RUP/` | Exclusivamente `.svg` exportados desde los `.puml` de `RUP/` | Misma ruta relativa y mismo nombre base que el `.puml` origen (`RUP/X/Y.puml` → `images/RUP/X/Y.svg`). |
| `images/pizarras/` | Fotos de pizarra, bocetos en papel y capturas previas (`bocetoInicial.jpeg`) | Evidencia histórica del boceto inicial antes de su formalización en PlantUML. |
| `images/portada/` | Cabecera, mapa y estado del proyecto en variantes clara y oscura | Recursos consumidos únicamente por las etiquetas `<picture>` de la portada y esta guía. |

## Nomenclatura y flujo de trabajo

### Tabla de nombres estándar

| Tipo de artefacto | Ubicación fuente | Ubicación imagen |
|-|-|-|
| Diagrama de clases (sin atributos) | `RUP/00-modelo-del-dominio/diagramaDeClases.puml` | `images/RUP/00-modelo-del-dominio/diagramaDeClases.svg` |
| Diagrama de clases formal (con atributos) | `RUP/00-modelo-del-dominio/diagramaDeClasesFormal.puml` | `images/RUP/00-modelo-del-dominio/diagramaDeClasesFormal.svg` |
| Diagrama de objetos (ejemplo ilustrativo) | `RUP/00-modelo-del-dominio/diagramaDeObjetos.puml` | `images/RUP/00-modelo-del-dominio/diagramaDeObjetos.svg` |
| Estados de una entidad | `RUP/00-modelo-del-dominio/estados-entidades/<entidad>.puml` | `images/RUP/00-modelo-del-dominio/estados-entidades/<entidad>.svg` |
| Actores y casos de uso | `RUP/01-requisitos/01-actores-casos-uso/actoresCasosUso<Bloque>.puml` | `images/RUP/01-requisitos/01-actores-casos-uso/actoresCasosUso<Bloque>.svg` |
| Diagrama de contexto | `RUP/01-requisitos/01-actores-casos-uso/diagramaContexto<Actor>.puml` | `images/RUP/01-requisitos/01-actores-casos-uso/diagramaContexto<Actor>.svg` |
| Detalle de un caso de uso | `RUP/01-requisitos/03-detalle-casos-uso/<casoUso>/especificacion.puml` | `images/RUP/01-requisitos/03-detalle-casos-uso/<casoUso>/especificacion.svg` |
| Wireframe de un caso de uso | `RUP/01-requisitos/03-detalle-casos-uso/<casoUso>/wireframes.puml` | `images/RUP/01-requisitos/03-detalle-casos-uso/<casoUso>/wireframe*.svg` |
| Prototipo navegable | `RUP/01-requisitos/04-prototipo-navegable/<actor>/<casoUso>.md` | Consume `wireframe*.svg` de `03-detalle-casos-uso/` |
| Acta de sesión / revisión | `docs/sesiones/sesionNN.md` · `docs/sesiones/revisionNN.md` | Fotos de pizarra en `images/pizarras/` |

### Cómo añadir trabajo nuevo sin romper enlaces

1. **Después de una reunión o revisión técnica:**
   - Copia [`docs/sesiones/transcripts/README.md`](docs/sesiones/transcripts/README.md) y guarda la transcripción en `docs/sesiones/transcripts/sesionNN.md` (o `revisionNN.md`).
   - Copia [`docs/sesiones/README.md`](docs/sesiones/README.md) como `docs/sesiones/sesionNN.md` (o `revisionNN.md`) continuando la numeración libre consultada en [`docs/README.md`](docs/README.md) (actualmente: `RF-32`, `RNF-05`, `RN-13`, `D-12`).
   - Sube nuevas fotos de pizarra a `images/pizarras/` y enlázalas en [`README.md`](README.md) y [`docs/README.md`](docs/README.md).
2. **Al actualizar un diagrama ya existente:**
   - Edita el `.puml` vigente dentro de `RUP/` **sin crear archivos paralelos con sufijos `V2`, `V3`…** (Git conserva el historial).
   - Exporta de nuevo el `.svg` en la ruta espejo de `images/RUP/` con el mismo nombre exacto.
   - Actualiza las notas de versión y decisiones en el `README.md` correspondiente.
3. **Al empezar a detallar y prototipar un caso de uso:**
   - Copia `RUP/01-requisitos/03-detalle-casos-uso/plantillaFolder/` como `RUP/01-requisitos/03-detalle-casos-uso/<nombreCasoUso>/` (`especificacion.puml`, `wireframes.puml` y `README.md`) siguiendo las reglas de [`03-detalle-casos-uso/README.md`](RUP/01-requisitos/03-detalle-casos-uso/README.md).
   - Exporta sus `.svg` a `images/RUP/01-requisitos/03-detalle-casos-uso/<nombreCasoUso>/`.
   - Actualiza el estado del caso en [`RUP/README.md`](RUP/README.md) y [`03-detalle-casos-uso/README.md`](RUP/01-requisitos/03-detalle-casos-uso/README.md).
4. **Al crear un nuevo documento `.md`:**
   - Parte de [`docs/plantilla-md.md`](docs/plantilla-md.md) (o de [`docs/sesiones/README.md`](docs/sesiones/README.md) si es un acta).
   - Ajusta las rutas relativas de la barra superior según la profundidad del archivo y enlázalo desde el `README.md` de su carpeta padre.

## Cómo redactar y estructurar archivos Markdown

Todos los documentos `.md` del repositorio siguen la misma convención visual que `26-27-IdSw1-SDR` para garantizar una navegación uniforme y un renderizado limpio en GitHub.

### Estructura obligatoria de un documento `.md`

| Orden | Bloque | Obligatorio | Cómo debe construirse |
|:-:|-|:-:|-|
| **1** | **Barra de navegación superior** | ✅ | Bloque `<div align="right">` con `<sub>` y enlaces relativos a `Inicio`, `Estructura`, `RUP` y `Documentación` separados por ` · `. La página actual va en **negrita sin enlace** (`**Nombre**`). Si pertenece a `RUP/` o `docs/`, muestra sus subpáginas entre corchetes (`[ ... ]`), incluyendo los recorridos de `04-prototipo-navegable/`. |
| **2** | **Título principal (`# H1`)** | ✅ | Un único encabezado `#` en todo el documento, claro y en español. La portada raíz [`README.md`](README.md) lo sustituye por su cabecera SVG. |
| **3** | **Índice interno** | Si hay ≥ 3 `##` | Bloque `<div align="center">` con enlaces ancla en negrita separados por `&nbsp;·&nbsp;` hacia las secciones `##` del propio archivo. |
| **4** | **Resumen introductorio** | ✅ | Párrafo breve (1–3 líneas) que explica qué contiene el documento, su alcance y su estado actual. |
| **5** | **Cuerpo estructurado (`##` / `###`)** | ✅ | Secciones lógicas con tablas, diagramas `.svg` enlazados a su `.puml`, listas o avisos, manteniendo jerarquía continua sin saltar niveles. |
| **6** | **Pie de página estándar** | ✅ | Separador `---` seguido del bloque `<div align="center">` con `<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>`. |

### Reglas de estilo y formato

1. **Un solo `# H1` y jerarquía continua de encabezados:** usa `#` únicamente para el título principal, `##` para apartados y `###` para subapartados, sin saltar niveles.
2. **Líneas en blanco obligatorias alrededor de bloques y dentro de HTML:** deja siempre una línea en blanco antes y después de encabezados, tablas, listas, citas, bloques de código y etiquetas `<div>` o `<details>`, así como dentro de `<div>` y `<details>` alrededor de contenido Markdown.
3. **Tablas para información estructurada:** prioriza tablas frente a listas largas. Usa `|-|` para izquierda, `|:-:|` para centrar iconos/IDs/estados y `|-:|` para cifras.
4. **Diagramas `.svg` con fuente `.puml` y `alt` descriptivo:** nunca incrustes un `.puml` como imagen; incrusta su `.svg` espejo desde `images/` y añade debajo `<sub>Código fuente: [archivo.puml](...)</sub>`. Para diagramas muy anchos que requieran zoom, envuelve `<img src="..." width="100%" alt="...">` dentro de `<a href="...">`.
5. **Avisos y desplegables:** usa alertas de GitHub (`> [!NOTE]`, `> [!TIP]`, `> [!IMPORTANT]`, `> [!WARNING]`) sin anidarlas ni encadenar dos consecutivas, y usa `<details>` para matrices largas o historiales.
6. **Notación técnica e iconos uniformes:** encierra entre comillas invertidas (`` ` ``) rutas, clases (`Plan`, `Actividad`), atributos (`ubicacionHabitual`), casos de uso (`crearPlan()`), estados (`PLAN_ABIERTO`) e identificadores (`RF-01`, `D-01`). Usa `✅` (completado), `🟡` (en curso), `⏳` (pendiente), `—` (no aplica), `☐` y `☑` (checklist).
7. **Rutas relativas y trazabilidad:** usa siempre rutas relativas internas (nunca URLs absolutas a GitHub), sin duplicar inventarios extensos en varios archivos, y distingue explícitamente qué procede de la propuesta inicial y qué corresponde a decisiones `D-xx` del grupo.
8. **Inserto de pizarras:** no se incrustan visualmente archivos PNG/JPG/JPEG en los `.md`; se referencian mediante hipervínculo dentro de un bloque desplegable `<details>`.

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027 · Basado en la estructura de SDR y <a href="https://github.com/mmasias/pyCeldaPublico">pyCelda</a></sub>

</div>
