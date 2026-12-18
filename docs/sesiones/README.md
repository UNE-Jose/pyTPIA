<!--
  PLANTILLA DE ACTA DE SESIÓN / REVISIÓN · PYTPIA
  ===============================================
  Cómo usarla:
  1. Copia este archivo en `docs/sesiones/` como:
     - `sesionNN.md` (`sesion01.md`, `sesion02.md`…) para sesiones de requisitado/validación con profesor o cliente.
     - `revisionNN.md` (`revision01.md`, `revision02.md`…) para sesiones de revisión técnica de artefactos RUP o seguimiento.
  2. Sustituye todo lo que va entre <ANGULOS>, incluidas las rutas relativas y la barra superior.
  3. Adapta los bloques opcionales según el tipo de reunión:
     - En una REVISIÓN (`revisionNN.md`): usa `3. Artefactos revisados y diagnóstico` y borra `Respuestas a las preguntas pendientes` (salvo que también se respondan dudas de una sesión previa).
     - En una SESIÓN DE REQUISITADO (`sesionNN.md`): usa `3. Respuestas a las preguntas pendientes` (si aplica) y borra lo que no aplique.
     - Mantén siempre: barra superior, `# H1`, índice, resumen, apartados 1, 2, 5, 7, 9 y 10, y pie de página.
  4. Borra estos comentarios HTML (o déjalos si prefieres conservar la guía oculta).

  Convenciones (mantenerlas en todas las sesiones y revisiones):
  - Numeración continua de requisitos y decisiones: consulta `docs/README.md` para ver los últimos IDs usados y continúa desde el siguiente libre. Nunca se reutiliza un ID; si algo se descarta, se marca `X` y se conserva.
  - Etiquetas de origen: `C` = confirmado/consolidado · `P` = propuesto · `Q` = pendiente de validar · `X` = descartado.
  - Evidencia exacta: marca temporal de la grabación (`[mm:ss–mm:ss]` o `[hh:mm:ss]`) o cita literal con referencia al transcript (`transcripts/<archivo>.md`).
  - Atribución estricta: separa explícitamente lo indicado por el profesor/revisor/cliente de las decisiones internas del grupo (`D-xx`). Nunca atribuyas al revisor/cliente una decisión propia del grupo.
  - Diagramas: fuentes `.puml` en `RUP/<fase>/<actividad>/<nombre>.puml` y SVG espejo en `images/RUP/<fase>/<actividad>/<nombre>.svg`.
  - Estilo Markdown: respeta las líneas en blanco dentro de `<div>` y alrededor de bloques (`ESTRUCTURA.md`).

  Barra de navegación superior para copiar al crear el acta (no se incluye activa en esta plantilla para que la plantilla no sea navegable):
  <div align="right">

  <sub>[Inicio](../../README.md) · [Estructura](../../ESTRUCTURA.md) · [RUP](../../RUP/README.md) · [Documentación](../README.md) [ [Propuesta inicial](../propuesta/README.md) · **<RevisionNN / SesionNN>** [ [transcript](transcripts/<archivo>.md) ] · [Scripts](../scripts/README.md) ]</sub>

  </div>
-->

# <SESIÓN / REVISIÓN> <NN> · <DD/MM/AAAA>

<div align="center">

**[1. Asistencia](#1-asistencia)** &nbsp;·&nbsp; **[2. Objetivo y material](#2-objetivo-y-material)** &nbsp;·&nbsp; **[3. Diagnóstico / Respuestas](#3-artefactos-revisados-y-diagnóstico)** &nbsp;·&nbsp; **[4. Desarrollo](#4-desarrollo-de-la-sesión-por-bloque)** &nbsp;·&nbsp; **[5. Requisitos](#5-cambios-en-los-requisitos)** &nbsp;·&nbsp; **[6. Alcance](#6-cambios-en-el-alcance)** &nbsp;·&nbsp; **[7. Modelado](#7-modelado-y-decisiones-del-grupo)** &nbsp;·&nbsp; **[8. Glosario](#8-glosario-términos-nuevos-o-corregidos)** &nbsp;·&nbsp; **[9. Dudas abiertas](#9-dudas-abiertas-y-preguntas-pendientes)** &nbsp;·&nbsp; **[10. Acuerdos y tareas](#10-acuerdos-y-tareas-del-grupo)**

</div>

<Resumen introductorio de 1 a 3 líneas: qué tipo de reunión fue, qué artefactos o temas se revisaron y cuál es su impacto principal en el repositorio.>

<div align="center">

| Campo | Detalle |
|-|-|
| **Modalidad** | <Revisión técnica RUP / Sesión de requisitado / Reunión interna> |
| **Interlocutor / Revisor** | <Nombre y rol (p. ej. Revisor / Profesor / Cliente)> |
| **Proyecto** | `pyTPIA` · Planificador inteligente de planes entre amigos |
| **Redacta el acta** | <Nombre> |
| **Duración** | <hh:mm:ss (grabación) o hh:mm – hh:mm> |
| **Grabación / Transcript** | <Sí · [`<archivo>.md`](transcripts/<archivo>.md) (fuente: `<nombre-audio>`) / No> |

</div>

## 1. Asistencia

<div align="center">

| Participante | Rol | Asiste | Observaciones |
|-|-|:-:|-|
| Alejandro de la Peña | Equipo | ☐ / ☑ | <—> |
| José Luis de la Asunción | Equipo | ☐ / ☑ | <—> |
| <Tercer integrante> | Equipo | ☐ / ☑ | <—> |
| <Nombre del revisor / profesor> | <Revisor / Profesor / Cliente> | ☐ / ☑ | <—> |
| **Total equipo** | — | **<n>/3 (<%>)** | — |

</div>

## 2. Objetivo y material

<Qué se buscaba conseguir en esta sesión o revisión en 1–3 líneas.>

**Material utilizado o revisado:**

- [<Nombre del artefacto o documento>](<ruta-relativa>) — <qué versión o bloque se presentó.>

## 3. Artefactos revisados y diagnóstico

<!--
  Usa esta sección en REVISIONES (`revisionNN.md`) para resumir el estado de cada artefacto inspeccionado.
  Si se trata de una SESIÓN Q&A (`sesionNN.md`), sustitúyela por `## 3. Respuestas a las preguntas pendientes`
  (Nº | Pregunta pendiente | Respuesta | Estado | Impacto) o mantén ambas subsecciones si aplican.
  Iconos estándar: ✅ validado · 🟡 requiere ajustes · ❌ requiere rediseño · ⏳ sin iniciar.
-->

| Artefacto / Bloque | Estado | Hallazgos principales | Impacto |
|-|:-:|-|-|
| [`<artefacto>`](<ruta-relativa>) | <✅ / 🟡 / ❌ / ⏳> | <Resumen de lo validado o errores detectados> | <RF-xx / D-xx / Ninguno> |

<!-- Subsección opcional si además se respondieron dudas pendientes de sesiones previas (borra si no aplica):
### 3.1. Respuestas a preguntas pendientes

| Nº | Pregunta pendiente | Respuesta / Resolución | Estado | Evidencia |
|:-:|-|-|:-:|-|
| <1> | <Pregunta> | <Respuesta> | <✅ / 🟡 / ⏳> | <`[mm:ss]`> |
-->

## 4. Desarrollo de la sesión por bloque

<!--
  Agrupa por bloques del dominio o temas tratados (Grupos, Planes, Actividades, Tiempo/Calendario, Perfil/IA, Priorización...).
  Distingue siempre qué propone o pregunta el equipo, qué responde o sugiere el revisor/profesor y qué decisiones quedan abiertas.
-->

### 4.1. <Bloque o tema>

<Resumen claro de lo tratado en este bloque, diferenciando aportaciones del equipo y del revisor/profesor.>

> *"<cita literal relevante>"* (`[mm:ss]`)

## 5. Cambios en los requisitos

**Leyenda:** `C` = confirmado/consolidado · `P` = propuesto · `Q` = pendiente de validar · `X` = descartado.

### 5.1. Nuevos

| ID | | Requisito | Origen / Evidencia |
|-|:-:|-|-|
| `<RF-xx>` | <C/P/Q> | <Enunciado claro del requisito funcional> | <Revisor / Equipo · `[mm:ss–mm:ss]`> |
| `<RNF-xx>` | <C/P/Q> | <Enunciado claro del requisito no funcional> | <Revisor / Equipo · `[mm:ss–mm:ss]`> |
| `<RN-xx>` | <C/P/Q> | <Enunciado claro de la regla de negocio> | <Revisor / Equipo · `[mm:ss–mm:ss]`> |

### 5.2. Modificados

| ID | Antes | Ahora | Motivo / Evidencia |
|-|-|-|-|
| `<RF-xx>` | <Estado o enunciado anterior> | <Nuevo estado o enunciado> | <`[mm:ss–mm:ss]`> |

### 5.3. Descartados

| ID | Elemento / Requisito | Motivo | Evidencia |
|-|-|-|-|
| `<RF-xx / —>` | <Elemento o funcionalidad> | <Por qué se descarta o elimina> | <`[mm:ss–mm:ss]`> |

## 6. Cambios en el alcance

| Decisión | Elemento / Funcionalidad | Motivo / Versión objetivo | Evidencia |
|:-:|-|-|-|
| <Entra / Sale / Pospuesto> | <Descripción> | <Justificación (p. ej. fuera de v1.0, ampliación futura)> | <`[mm:ss]`> |

## 7. Modelado y decisiones del grupo

### 7.1. Artefactos RUP afectados

<!-- Lista los diagramas o documentos revisados, actualizados o pendientes de actualizar tras la sesión. -->

| Artefacto | Imagen | Fuente | Estado tras la sesión |
|-|:-:|:-:|:-:|
| `<Nombre del diagrama o artefacto>` | [`Ver`](../../images/RUP/<fase>/<actividad>/<nombre>.svg) | [`.puml`](../../RUP/<fase>/<actividad>/<nombre>.puml) | <✅ Vigente / 🟡 Pendiente de actualizar> |

### 7.2. Cambios solicitados o realizados respecto a la versión anterior

| Acción | Elemento / Artefacto | Qué debe cambiar y por qué | Evidencia |
|-|:-:|-|-|
| <Añadir / Modificar / Eliminar> | `<Clase / Estado / CdU>` | <Detalle del cambio y requisito `RF-xx` o regla `RN-xx` asociada> | <`[mm:ss]`> |

### 7.3. Decisiones de modelado del grupo

<!-- Continúa la numeración `D-xx` sin reutilizar IDs. Indica quién originó la decisión y si el revisor/profesor la validó. -->

| ID | Decisión | Origen | Motivo | ¿Validada? |
|:-:|-|-|-|:-:|
| `<D-xx>` | <Criterio adoptado> | <Equipo / Consenso con revisor> | <Por qué se decide así> | <✅ Sí / 🟡 Pendiente / ❌ No> |

## 8. Glosario: términos nuevos o corregidos

| Término | Significado | Cambio |
|-|-|-|
| **`<Término>`** | <Definición precisa en el dominio `pyTPIA`> | <Nuevo / Renombrado de … / Eliminado> |

## 9. Dudas abiertas y preguntas pendientes

<!-- Incluye las preguntas previas que sigan `🟡` o `⏳` y las nuevas surgidas en esta sesión, ordenadas por impacto en el modelado. -->

**<Tema>**

1. <Pregunta abierta>

## 10. Acuerdos y tareas del grupo

| | Tarea | Responsable | Fecha límite |
|:-:|-|-|-|
| ☐ | <Actualizar el modelo del dominio y casos de uso con los cambios acordados> | <Responsable> | <DD/MM> |
| ☐ | <Validar dudas abiertas en la siguiente sesión> | <Responsable> | <DD/MM> |

**Próxima sesión:** <DD/MM/AAAA · hora · lugar / pendiente de fijar>

---

**Fuentes de esta sesión:** <grabación del DD/MM/AAAA ([transcript](transcripts/<archivo>.md)) · artefactos RUP vigentes>

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
