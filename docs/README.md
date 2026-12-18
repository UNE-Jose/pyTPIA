<div align="right">

<sub>[Inicio](../README.md) · [Estructura](../ESTRUCTURA.md) · [RUP](../RUP/README.md) · **Documentación** [ [Propuesta inicial](propuesta/README.md) · [Revision01](sesiones/revision01.md) · [Scripts](scripts/README.md) ]</sub>

</div>

# Documentación de apoyo

Material de origen, actas, transcripciones y plantillas que acompañan a los artefactos de ingeniería de [`RUP/`](../RUP/README.md).

## Documentos de partida, revisiones y sesiones

| Documento / Sesión | Origen / Fecha | Resumen | Acta / Ficha | Transcript / Fuente |
|-|-|-|-|-|
| **Propuesta inicial** | Correo del equipo (`email.txt`) | Planteamiento del planificador inteligente de planes entre amigos con IA: criterios (disponibilidad, distancia, precio, preferencias), explicabilidad, valoraciones y aprendizaje; requisitos (`RF-01`–`RF-18`, `RNF-01`–`RNF-04`, `RN-01`–`RN-06`), decisiones (`D-01`–`D-05`) y dudas abiertas | [📄 Leer](propuesta/README.md) | [✉️ `email.txt`](propuesta/email.txt) |
| **Boceto inicial** | Pizarra (`bocetoInicial.jpeg`) | Primer modelo conceptual del dominio (6 entidades) y diagrama inicial de actores (`UsuarioNoRegistrado`, `Usuario`, `Tiempo`) con 28 casos de uso | [📐 Ver modelado](../RUP/00-modelo-del-dominio/README.md) | [🖼️ Ver boceto](../images/pizarras/bocetoInicial.jpeg) |
| **Revision01** | 16/12/2026 (`21:46`) | Revisión técnica RUP: visibilidad de grupos longitud 1, eliminación de `Día` del dominio, `promotor`, estacionalidad, `confirmarAsistencia()`, `cancelarPlan()`, `posponerPlan()`, mínimos con alerta, valoración contextual y `caracterizarUsuario()` (`RF-19`–`RF-31`, `RN-07`–`RN-12`, `D-06`–`D-11`) | [📄 Leer](sesiones/revision01.md) | [🎙️ transcript](sesiones/transcripts/revision01.md) |
| **Scripts generadores** | Utilidades de soporte | Generación automática en [`RUP/01-requisitos/04-prototipo-navegable/`](../RUP/01-requisitos/04-prototipo-navegable/README.md) desde los diagramas de contexto y Salt | [⚙️ Ver scripts](scripts/README.md) | [🧭 Ir al prototipo en RUP](../RUP/01-requisitos/04-prototipo-navegable/README.md) |

## Plantillas y convenciones

- **[Plantilla general de Markdown](plantilla-md.md)**: estructura base y barra de navegación para redactar nuevos documentos `.md` o índices `README.md` según las normas de [`ESTRUCTURA.md`](../ESTRUCTURA.md#cómo-redactar-y-estructurar-archivos-markdown).
- **[Plantilla de acta (`sesionNN.md` / `revisionNN.md`)](sesiones/README.md)**: formato unificado para actas de sesión con profesor/cliente y actas de revisión técnica de artefactos RUP. Siguiente numeración libre: `RF-32`, `RNF-05`, `RN-13` y `D-12` (etiquetas: `C`, `P`, `Q`, `X`).
- **[Plantilla de transcripción (`transcripts/`)](sesiones/transcripts/README.md)**: estructura estándar para transcripciones literales con marcas `[hh:mm:ss]`, tabla de participantes y convenciones de registro.

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
