<div align="right">

<sub>[Inicio](../../README.md) · [Estructura](../../ESTRUCTURA.md) · [RUP](../../RUP/README.md) · [Documentación](../README.md) [ [Propuesta inicial](../propuesta/README.md) · **Revision01** [ [transcript](transcripts/revision01.md) ] ]</sub>

</div>

# REVISION01 · 16/12/2026

<div align="center">

**[1. Asistencia](#1-asistencia)** &nbsp;·&nbsp; **[2. Objetivo y material](#2-objetivo-y-material)** &nbsp;·&nbsp; **[3. Artefactos revisados](#3-artefactos-revisados-y-diagnóstico)** &nbsp;·&nbsp; **[4. Desarrollo](#4-desarrollo-de-la-sesión-por-bloque)** &nbsp;·&nbsp; **[5. Requisitos](#5-cambios-en-los-requisitos)** &nbsp;·&nbsp; **[6. Alcance](#6-cambios-en-el-alcance)** &nbsp;·&nbsp; **[7. Modelado](#7-modelado-y-decisiones-del-grupo)** &nbsp;·&nbsp; **[8. Glosario](#8-glosario-términos-nuevos-o-corregidos)** &nbsp;·&nbsp; **[9. Dudas abiertas](#9-dudas-abiertas-y-preguntas-pendientes)** &nbsp;·&nbsp; **[10. Acuerdos y tareas](#10-acuerdos-y-tareas-del-grupo)**

</div>

Primera revisión técnica de los artefactos RUP iniciales de **pyTPIA** (modelo del dominio v2, máquinas de estados, casos de uso, diagrama de contexto y priorización por lotes), que recoge errores de modelado detectados, refinamientos funcionales en grupos, planes, actividades, calendario e IA, y nuevas decisiones del equipo (`D-06`–`D-11`).

<div align="center">

| Campo | Detalle |
|-|-|
| **Modalidad** | Revisión técnica RUP |
| **Interlocutor / Revisor** | Revisor externo al equipo *(nombre no mencionado en el audio; pendiente de confirmar)* |
| **Proyecto** | `pyTPIA` · Planificador inteligente de planes entre amigos |
| **Redacta el acta** | Elaboración asistida a partir de la grabación *(pendiente de revisión por el equipo)* |
| **Duración** | `00:21:46` *(grabación)* |
| **Grabación / Transcript** | Sí · [`transcripts/revision01.md`](transcripts/revision01.md) *(fuente: `AUDIO-2026-12-16-14-47-07.m4a`)* |

</div>

## 1. Asistencia

<div align="center">

| Participante | Rol | Asiste | Observaciones |
|-|-|:-:|-|
| Alejandro de la Peña | Equipo | ⏳ | Citado en tercera persona en `[03:49]` (*«Alejandro había pensado algo similar…»*); presencia sin confirmar en el audio |
| José Luis de la Asunción | Equipo | ⏳ | Su nombre no se pronuncia en el audio; pendiente confirmar si corresponde al ponente principal |
| Daniel Cotarelo | Equipo / Sala | ☑ | El ponente señala su presencia en la sala en `[14:37]` (*«este chico de aquí, Cotarelo»*) y cita su propuesta de estacionalidad en `[08:16]` |
| Tercer integrante *(«yo» en `email.txt`)* | Equipo | ⏳ | Pendiente confirmar su nombre oficial en [`README.md`](../../README.md) (y si coincide con alguno de los asistentes) |
| Revisor *(por confirmar nombre)* | Revisor | ☑ | Interlocutor externo que revisa los diagramas y orienta las decisiones de modelado |

</div>

## 2. Objetivo y material

Revisar conjuntamente los artefactos iniciales de la disciplina de Requisitos de `pyTPIA`, integrar las conclusiones obtenidas ese mismo día en una reunión previa con el profesor Masías (como la eliminación de `Día` del modelo del dominio), corregir incoherencias en los diagramas de contexto y de estados, y validar la priorización por lotes antes de iniciar el detalle de casos de uso.

**Material utilizado o revisado:**

- [Modelo del dominio v2](../../RUP/00-modelo-del-dominio/README.md) — `diagramaDeClases*.puml` y estados de `Plan` y `Actividad` (versión inicial `5c15b3a`).
- [Actores, casos de uso y diagrama de contexto de `Usuario`](../../RUP/01-requisitos/01-actores-casos-uso/README.md) — 5 bloques (`38` CdU) y `diagramaContextoUsuario.puml`.
- [Priorización de casos de uso](../../RUP/01-requisitos/02-priorizar-casos-uso/README.md) — Lotes `L0`–`L3`.
- [Propuesta inicial](../propuesta/README.md) — Requisitos `RF-01`–`RF-18`, `RNF-01`–`RNF-04`, `RN-01`–`RN-06` y decisiones `D-01`–`D-05`.

## 3. Artefactos revisados y diagnóstico

| Artefacto / Bloque | Estado | Hallazgos principales | Impacto |
|-|:-:|-|-|
| **Bloque Grupos** (`actoresCasosUsoGrupos.puml` y contexto) | 🟡 | Falta distinguir grupos propios (**longitud 0**) de grupos de amigos (**longitud 1**), añadir solicitud de unión y contemplar código/enlace de acceso | `RF-19`, `RF-20`, `RF-03` |
| **Bloque Planes y Tiempo** (`diagramaContextoUsuario.puml`) | ❌ | Sobran el estado `PLANES_ABIERTO` y `crearCalendario()`; `crearPlan()` y los cambios de fecha deben reflejarse directamente en `Calendario` | `RF-21`, `RF-24`, `D-07` |
| **Modelo del dominio** (`diagramaDeClases*.puml`) | 🟡 | Se decide eliminar `Día` como entidad del dominio; falta incorporar `promotor` (y copromotores), estacionalidad en `Actividad`, mínimo de asistentes en `Plan` y vínculo de valoración de `Actividad` al contexto del `Plan` | `RF-22`, `RF-25`, `RF-27`, `RN-10`, `D-06`, `D-09`, `D-10` |
| **Estados de `Plan`** (`estados-entidades/plan.puml`) | ❌ | En la versión revisada (`5c15b3a`) permitía eliminar desde `CONFIRMADO`, confundía `confirmarPlan()` con `confirmarAsistencia()` y faltaban acciones de cancelar y posponer | `RF-26`, `RF-28`, `RF-29`, `RN-07`, `RN-08`, `RN-09` |
| **Estados de `Actividad`** (`estados-entidades/actividad.puml` y contexto) | ❌ | Estado revisado (`5c15b3a`) considerado confuso; en `ACTIVIDAD_ABIERTO` figuraba erróneamente `seleccionarActividad()` | `RF-08`, `RF-15`, `RN-10`, `D-10` |
| **Bloque Perfil e IA** (`actoresCasosUsoPerfil.puml`) | 🟡 | Faltan `caracterizarUsuario()` (onboarding *cold start* como extensión de `registrarUsuario()`) y `resetearIntereses()` en perfil; falta notificación post-plan para valorar | `RF-23`, `RF-30`, `RF-31`, `D-11` |
| **Priorización (`L0`–`L3`)** (`02-priorizar-casos-uso/README.md`) | ✅ | Estructura de lote piloto (`L0`) + dependencias (`L1` → `L2` → `L3`) validada por el revisor; requerirá actualizarse al añadir/quitar CdU | — |
| **Detalle de casos de uso** (`03-detalle-casos-uso/`) | ⏳ | Aún no iniciado (`[20:57]`), pendiente de estabilizar los artefactos previos | — |

### 3.1. Relación con las preguntas abiertas de la propuesta inicial

Respecto a las 6 dudas abiertas recogidas en [`docs/propuesta/README.md`](../propuesta/README.md#6-preguntas-abiertas-para-validar):

| Nº | Pregunta previa (`propuesta/README.md`) | Tratamiento en `revision01` | Estado | Evidencia |
|:-:|-|-|:-:|-|
| 1 | Algoritmo de IA más adecuado en el alcance de clase | No concretado; solo se refuerza la necesidad de capturar valoraciones por `Plan` y `Actividad` para entrenar el recomendador | ⏳ | `[17:45–18:20]` |
| 2 | Orden o pesos entre criterios (fijo o configurable por `Grupo`) | No tratado | ⏳ | — |
| 3 | Fuente para recomendar nuevos planes sin historial (*cold start*) | Se define el flujo de **caracterización inicial** (`caracterizarUsuario()`, 3–5 min tras el registro) y la estacionalidad de actividades; sigue abierto el catálogo externo inicial | 🟡 | `[08:16–08:48]`, `[18:21–19:31]` |
| 4 | Cadencia semanal fija o ventana configurable por `Grupo` | No tratado | ⏳ | — |
| 5 | Formato de ubicación (coordenadas/dirección o zona/barrio) | No tratado | ⏳ | — |
| 6 | Un único `Plan` ganador semanal o varios planes activos | No tratado | ⏳ | — |

## 4. Desarrollo de la sesión por bloque

### 4.1. Bloque Grupos: visibilidad de longitud 1, solicitudes e invitaciones

El revisor propuso que al entrar en grupos el usuario pueda ver dos niveles: sus grupos actuales (**longitud 0**) y los grupos a los que pertenecen los miembros de sus grupos (**longitud 1**), de modo que resulte más sencillo descubrir grupos afines y **solicitar unirse** o pedir una invitación a un conocido (`[00:05–01:02]`). El equipo planteó además unir mediante **código de acceso o enlace directo**, a modo de invitación, en lugar de depender de un buscador abierto (`[01:03–01:11]`). Ambos coincidieron en mantener las dos vías: invitación directa (código/enlace) y solicitud de unión sobre grupos visibles de amigos (`[01:12–01:42]`).

> *"Longitud cero sería todos los grupos en los que tú estás […] y longitud uno todos los grupos [de tus amigos], para que si ellos se han entrado en un grupo nuevo y que mola […] tú puedas solicitar unirte o pedirle a tu amigo: «Oye, mándame una invitación de ese grupo»."* (`[00:29–01:41]`)

### 4.2. Diagrama de contexto: planes en grupo abierto y listado personal en inicio

El equipo expuso que, al abrir un grupo (`GRUPO_ABIERTO`), ya se muestra el listado de todos sus planes junto con la gestión propia del grupo, permitiendo `crearPlan()`, `consultarPlan()` o `recomendarPlan()`, por lo que **sobra el estado intermedio `PLANES_ABIERTO`** (`[01:43–02:17]`). Asimismo, desde `SESION_INICIADA` se podrá acceder directamente a `consultarPlan()` a través de un **listado personal de planes en los que el usuario se ha unido** (`[02:18–02:37]`).

> *"Al fin y al cabo, grupo abierto, cuando tú abres un grupo es, por así decirlo, un listado de todos los planes que tiene el grupo, más la funcionalidad propia del grupo […]. Y por eso no hay una entidad que se llame planes abiertos."* (`[01:57–02:17]`)

### 4.3. Alcance de comunicación: mensajería interna y funciones de red social

Ante la pregunta del revisor sobre si habría mensajería interna (`[03:11]`), el equipo confirmó que la descartan porque asumen que los amigos ya se coordinan por **WhatsApp**, manteniendo así la primera versión simple (`[03:15–03:36]`). El equipo comentó también que **Alejandro** había pensado en evolucionarlo hacia una red social con publicaciones en el grupo (`[03:49–03:56]`). El revisor coincidió en dejar tanto el chat como esas funciones sociales **fuera de la versión 1.0**, como posible ampliación futura (`[03:37–04:15]`).

> *"Asumimos que el usuario que se está conectando tiene WhatsApp, un grupo de WhatsApp con sus amigos, y que van a utilizar ese sistema."* (`[03:20–03:27]`)
>
> *"Para esta idea inicial no hace falta porque no sería una funcionalidad para una versión 1.0, pero podríais llegar a pensar en incluirlo de cara a futuro."* (`[03:59–04:14]`)

### 4.4. Bloque Planes y Actividades: promotor, recomendaciones y notificaciones de valoración

Al revisar los roles dentro del plan, el revisor corrigió el término *propietario* propuesto inicialmente por el equipo y recomendó llamarlo **`promotor`** (*«es el que promueve este plan»*, `[04:27–04:33]`). El equipo añadió que el promotor principal podrá designar a **más promotores** (`[04:34–04:41]`), así como `crearActividad()` o lanzar `recomendarActividad()` mediante el modelo recomendador (`[04:42–05:03]`).

En `diagramaContextoUsuario.puml`, el equipo detectó el error de incluir `seleccionarActividad()` dentro de `ACTIVIDAD_ABIERTO`, acordando eliminarlo para dejar únicamente `editarActividad()` y `valorarActividad()` (`[05:04–05:23]`). También se validó enviar una **notificación al finalizar el plan** preguntando *«¿Qué tal te ha parecido el plan?»* para capturar más valoraciones y reentrenar el recomendador (`[05:24–05:45]`).

Respecto al estado `ACTIVIDADES_ABIERTO`, el equipo señaló que **Masías** les indicó en la reunión de ese día modelar `ACTIVIDADES_ABIERTO` y `ACTIVIDAD` en singular, aunque el ponente considera que la lista de actividades podría vivir directamente dentro de `PLAN_ABIERTO` (`[05:46–06:08]`).

### 4.5. Modelo del dominio y Tiempo: eliminación de `Día`, vínculo con `Calendario` y estacionalidad

El equipo comunicó que, tras la reunión previa de ese mismo día con **Masías**, concluyeron que **`Día` no es necesario en el Modelo del Dominio** (dejando en duda si se mantiene o no en algún punto del diagrama de contexto, `[06:09–06:25]`). El revisor respaldó quitar `Día` porque `Calendario` ya cubre el registro temporal y la disponibilidad (`[06:26–06:49]`). El equipo señaló además que `crearCalendario()` tampoco debería aparecer en el contexto (`[06:50–06:57]`).

Se concretó que `crearPlan()` debe **crear directamente la entrada en `Calendario`** (sin pasar por `Día`, `[06:58–07:23]`), que `actualizarCalendario()` permite marcar días como **ocupados** para bloquear inscripciones y evitar recomendaciones incompatibles en esas fechas (`[07:24–07:46]`), y que **mover un plan o actividad de día** debe actualizar automáticamente `Calendario` (`[07:47–08:08]`).

Finalmente, el equipo incorporó una idea ideada por **Cotarelo** que aún no habían documentado: **diferenciar actividades por estaciones / temporadas** (por ejemplo, esquiar en invierno frente a ir a la playa en verano) para que la IA recomiende planes acordes a la época del año (`[08:09–08:48]`).

> *"Que se le ocurrió a Cotarelo: que hay actividades que hay que diferenciarlas por estaciones. No es lo mismo una actividad de esquiar […] que solo se puede hacer en invierno, a una actividad de ir a la playa, que se hace en verano."* (`[08:15–08:33]`)

### 4.6. Ciclo de vida de `Plan`: estados, `confirmarAsistencia()`, `cancelarPlan()`, `posponerPlan()` y mínimos

El equipo revisó su diagrama inicial de estados de `Plan` (versión `5c15b3a`) señalando que **no representaba bien el ciclo de vida** y que había pedido ya corregirlo, especialmente porque permitía `eliminarPlan()` tanto desde `PROPUESTO` como desde `CONFIRMADO`, cuando un plan confirmado no debería borrarse sin más (`[09:04–10:03]`).

A partir de ahí, el revisor propuso distinguir con precisión tres acciones distintas (`[10:04–11:30]`, `[13:51–14:16]`):

- **`cancelarPlan()`**: retira el plan del calendario y lo deja **sin planificar / en recámara** para poder reutilizarlo más adelante.
- **`eliminarPlan()`**: pensado para planes propuestos que **no generan interés** (*«no se apunta ni Perry»*, incluso tras volver a proponerse).
- **`posponerPlan()`**: cuando el plan sí gusta, pero por un imprevisto no se alcanzan los asistentes necesarios en la fecha prevista.

Al preguntar el revisor qué desencadena el paso de `PROPUESTO` a `CONFIRMADO` (`[11:36–11:47]`), el equipo detectó una confusión terminológica: habían llamado `confirmarPlan()` al acto individual de confirmar tu asistencia (`[12:10–12:37]`). El revisor explicó que un `Plan` pasa a `CONFIRMADO` cuando se alcanza el objetivo mínimo de asistentes (p. ej., 5 de 7), por lo que faltaban **dos casos de uso separados**: **`confirmarPlan()`** y **`confirmarAsistencia()`** (`[12:38–13:25]`).

Sobre bajas de última hora, el equipo puso el contraste entre un *escape room* (requiere 4 personas estrictamente → si falla alguien, se pospone) y una salida reciente a patinar sobre hielo en la que **Cotarelo** canceló a última hora pero el resto fue igualmente (`[14:17–14:55]`). El revisor propuso entonces que al crear un `Plan`, el promotor configure si tiene **número mínimo de personas (sí/no)** y cuántos: si hay mínimo y una baja rompe el umbral, **salta una alarma** para posponer o gestionar; si no hay mínimo, el plan sigue adelante (`[14:56–16:01]`).

> *"Cuando creéis el plan, en el plan pueda poner: «¿Tiene número mínimo de personas? Sí o no». […] En un escape room que te piden mínimo cuatro, si sois cuatro y por lo que sea uno se desapunta, pues saltará una alarma y dices: «Vale, posponer plan»."* (`[15:22–15:52]`)

### 4.7. Ciclo de vida de `Actividad` y valoración contextualizada dentro del `Plan`

El equipo consideró que el diagrama de estados de `Actividad` revisado (`5c15b3a`: `PROPUESTA`, `SELECCIONADA`, `DESCARTADA`) resultaba confuso y debía rehacerse (`[16:02–16:30]`). Al hablar de `valorarActividad()` tras realizarse el plan (`[16:31–16:40]`), el revisor aportó un criterio clave de diseño para el recomendador:

- Hay que recoger una **valoración global del `Plan`** y, dentro de ese mismo contexto, la **valoración individual de cada `Actividad`** incluida (`[16:41–18:20]`).
- Así se evita que una actividad excelente (p. ej., patinar) quede penalizada porque el conjunto del plan haya salido regular por culpa de otra actividad, permitiendo al recomendador conservar las actividades buenas y sustituir únicamente las que fallaron (`[16:54–18:19]`).

> *"Yo valoraría el plan de forma global, en forma conjunta, y después la valoración individual de las actividades que estaban incluidas […] para saber: «cuando he unido esta con esta pues no ha funcionado tan bien»."* (`[17:36–17:55]`)

### 4.8. Bloque Perfil e IA: `caracterizarUsuario()` (*cold start*) y `resetearIntereses()`

El equipo recordó un flujo inicial planteado por el revisor que no había quedado reflejado en los casos de uso (`[18:21–19:08]`): al registrarse un usuario por primera vez, dedicar unos **3–5 minutos** a construir su *plan perfecto* o tres planes buenos, recibir una sugerencia de la IA y **reordenarla** para ajustar sus gustos y entrenar inicialmente el modelo (*cold start*).

Acordaron modelarlo como un caso de uso independiente (extensión `<<extend>>` de `registrarUsuario()`) bajo el nombre propuesto por el revisor: **`caracterizarUsuario()`** (`[19:09–19:25]`). A propuesta del equipo y con visto bueno del revisor, también se añadirá desde el perfil la opción de **`resetearIntereses()`**, que vuelve a lanzar `caracterizarUsuario()` (`[19:26–19:54]`).

### 4.9. Estado de priorización (`L0`–`L3`), detalle de CdU y cierre

El equipo repasó el estado global de los artefactos (`[19:56–21:11]`): modelo del dominio completo pero pendiente de actualizar, actores/casos de uso y diagrama de contexto pendientes de rehacer, priorización por lotes (`L0` piloto + `L1` raíz + `L2` dependientes de `L1` + `L3` dependientes de `L2`) alineada con la rúbrica de Masías y validada por el revisor (`[20:53]`), y detalle de casos de uso todavía sin empezar. El revisor animó al equipo a consolidar bien la documentación de ingeniería porque facilitará directamente el desarrollo posterior (`[21:18–21:38]`).

## 5. Cambios en los requisitos

**Leyenda:** `C` = confirmado/acordado en la revisión · `P` = propuesto · `Q` = pendiente de validar · `X` = descartado.

> [!NOTE]
> Numeración continua respecto a [`docs/propuesta/README.md`](../propuesta/README.md) (que cerró en `RF-18`, `RNF-04`, `RN-06` y `D-05`). No se añaden requisitos no funcionales nuevos en esta sesión (siguiente libre: `RNF-05`).

### 5.1. Nuevos

**Requisitos funcionales (`RF`)**

| ID | | Requisito | Origen / Evidencia |
|-|:-:|-|-|
| `RF-19` | C | Mostrar en la vista de grupos dos niveles: los grupos a los que pertenece el usuario (**longitud 0**) y los grupos en los que participan contactos de sus grupos (**longitud 1**), permitiendo solicitar unirse a estos últimos. | Revisor y equipo · `[00:05–01:02]`, `[01:12–01:42]` |
| `RF-20` | P | Permitir unirse directamente a un `Grupo` mediante código de acceso o enlace de invitación (conviviendo con invitación y solicitud de unión). | Equipo (aprobado por revisor) · `[01:03–01:42]` |
| `RF-21` | C | Mostrar al `Usuario` tras iniciar sesión un listado directo de los planes a los que se ha unido. | Equipo · `[02:24–02:37]` |
| `RF-22` | C | Permitir al **promotor** de un `Plan` designar a otros usuarios como promotores adicionales del mismo plan. | Equipo y revisor · `[04:27–04:41]` |
| `RF-23` | C | Enviar una notificación al `Usuario` al finalizar un `Plan` solicitando su valoración para alimentar y reentrenar el motor de recomendación. | Equipo y revisor · `[05:24–05:45]` |
| `RF-24` | C | Registrar automáticamente una entrada en el `Calendario` al crear un `Plan` (`crearPlan()`) y actualizarla al reprogramarlo de fecha, además de permitir marcar días como ocupados. | Revisor y equipo · `[06:58–08:08]` |
| `RF-25` | C | Clasificar las `Actividades` según su **estacionalidad / temporada** (p. ej., invierno o verano) para filtrar y ajustar recomendaciones según la época del año. | Equipo (propuesta de Cotarelo) y revisor · `[08:09–08:48]` |
| `RF-26` | C | Permitir a cada `Usuario` **confirmar su asistencia** a un `Plan` (`confirmarAsistencia()`) de forma independiente al cambio de estado global del `Plan` (`confirmarPlan()`). | Revisor y equipo · `[12:10–13:25]` |
| `RF-27` | C | Permitir al promotor definir al crear un `Plan` si requiere un **número mínimo de asistentes** y especificar dicho mínimo. | Revisor y equipo · `[13:30–16:01]` |
| `RF-28` | C | Permitir **cancelar** (`cancelarPlan()`, retirándolo del calendario pero conservándolo reutilizable) y **posponer** (`posponerPlan()`, reubicándolo cuando falta asistencia pero hay interés) un `Plan`. | Revisor · `[10:09–10:39]`, `[13:51–14:16]` |
| `RF-29` | C | Emitir una alarma o aviso cuando una baja reduzca las asistencias confirmadas por debajo del mínimo configurado en el `Plan`. | Revisor · `[15:40–15:56]` |
| `RF-30` | C | Incorporar un flujo guiado inicial de **caracterización del usuario** (`caracterizarUsuario()`, extensión de `registrarUsuario()`) basado en selección y reordenación de planes para entrenar la IA en el alta (*cold start*). | Equipo y revisor · `[18:21–19:31]` |
| `RF-31` | C | Permitir al `Usuario` **resetear sus intereses** (`resetearIntereses()`) desde su perfil para volver a ejecutar `caracterizarUsuario()`. | Equipo y revisor · `[19:32–19:55]` |

**Reglas de negocio (`RN`)**

| ID | | Regla | Origen / Evidencia |
|-|:-:|-|-|
| `RN-07` | C | Un `Plan` propuesto o recomendado pasa a estado `CONFIRMADO` cuando se cumple su criterio de confirmación (p. ej., alcanzar el mínimo de asistentes configurado o confirmación correspondiente). | Revisor y equipo · `[11:36–12:57]` |
| `RN-08` | C | La eliminación definitiva (`eliminarPlan()`) se limita a planes propuestos (p. ej., sin asistentes ni interés tras varios intentos); los planes con recorrido o ya planificados se cancelan, posponen o archivan sin borrarse. | Equipo y revisor · `[09:48–11:30]`, `[13:55–14:16]` |
| `RN-09` | C | Si un `Plan` tiene mínimo estricto de asistentes y una baja lo incumple, se avisa para posponer o gestionar el plan; si no tiene mínimo, el plan continúa con quienes asisten. | Equipo y revisor · `[14:17–16:01]` |
| `RN-10` | C | La valoración de una `Actividad` (`valorarActividad()`) se asocia al `Plan` concreto en el que se realizó, manteniendo separadas la valoración global del `Plan` y la valoración de cada `Actividad` dentro de él. | Revisor · `[16:41–18:20]` |
| `RN-11` | C | Un día marcado como ocupado en el `Calendario` impide incluir al usuario en planes de esa fecha y excluye recomendaciones para ese día. | Equipo · `[07:24–07:46]` |
| `RN-12` | C | El motor de recomendación solo debe sugerir actividades cuya estacionalidad sea compatible con la época/temporada del plan. | Equipo y revisor · `[08:16–08:48]` |

### 5.2. Modificados

| ID | Antes | Ahora | Motivo / Evidencia |
|-|-|-|-|
| `RF-03` | Gestión básica de grupos (crear, ver, editar, eliminar, invitar, unirse, salir) | Incorpora descubrimiento por **longitud 1**, **solicitud de unión** (`RF-19`) y acceso mediante código/enlace (`RF-20`) | `[00:05–01:42]` |
| `RF-04` | Crear, ver y actualizar `Calendario` y seleccionar `Día` | Prescinde de la entidad `Día` en dominio y de `crearCalendario()`; `Calendario` registra días ocupados y entradas directas de `Plan` (`RF-24`, `RN-11`) | `[06:09–08:08]` |
| `RF-06` | Proponer `Plan` con nombre, ubicación, coste y descripción | Añade configuración de **mínimo de asistentes** (`RF-27`) y adopta la figura de **`promotor`** (y copromotores, `RF-22`) | `[04:27–04:41]`, `[15:22–15:30]` |
| `RF-07` | Consultar, editar, eliminar, unirse o salirse de un `Plan` | Distingue `confirmarPlan()` de `confirmarAsistencia()` (`RF-26`) y separa `eliminarPlan()` de `cancelarPlan()` y `posponerPlan()` (`RF-28`, `RN-08`) | `[09:48–14:16]` |
| `RF-08` | Crear, editar, eliminar y seleccionar `Actividades` | Incorpora **estacionalidad** (`RF-25`, `RN-12`) y corrige el flujo de contexto quitando `seleccionarActividad()` de `ACTIVIDAD_ABIERTO` | `[05:08–05:21]`, `[08:09–08:48]` |
| `RF-14` | Confirmar un `Plan` recomendado | Precisa la transición a `CONFIRMADO` ligada al cumplimiento del mínimo de asistentes (`RN-07`) y separada de `confirmarAsistencia()` | `[11:36–12:57]` |
| `RF-15` | Valorar `Plan` y `Actividades` tras la quedada | Se añaden notificación post-plan (`RF-23`) y valoración individual de cada `Actividad` vinculada al contexto del `Plan` (`RN-10`) | `[05:24–05:45]`, `[16:31–18:20]` |
| `RF-16` | Aprender de valoraciones posteriores (abierto cómo resolver *cold start*) | Incorpora inicialización guiada del recomendador mediante `caracterizarUsuario()` y `resetearIntereses()` (`RF-30`, `RF-31`) | `[18:21–19:55]` |

### 5.3. Descartados

| ID | Elemento / Requisito | Motivo | Evidencia |
|-|-|-|-|
| — | Servicio de mensajería interna en la app | Los usuarios ya se comunican vía WhatsApp; añade complejidad innecesaria en v1.0 | `[03:11–03:36]` |
| — | Muro / funcionalidades de red social en grupos | Descartado para v1.0 (posible ampliación futura si escala) | `[03:37–04:15]` |
| — | Entidad `Día` en el Modelo del Dominio | Redundante frente a `Calendario` tras revisión con Masías y con el revisor | `[06:09–06:50]` |
| — | Estado `PLANES_ABIERTO` en diagrama de contexto | El listado de planes del grupo forma parte de `GRUPO_ABIERTO` y los unidos aparecen en `SESION_INICIADA` | `[01:44–02:37]` |
| — | Caso de uso `crearCalendario()` en contexto y `seleccionarActividad()` dentro de `ACTIVIDAD_ABIERTO` | Innecesarios o erróneos en el diagrama de contexto actual | `[05:08–05:21]`, `[06:50–06:57]` |

## 6. Cambios en el alcance

| Decisión | Elemento / Funcionalidad | Motivo / Versión objetivo | Evidencia |
|:-:|-|-|-|
| **Entra** | Descubrimiento de grupos de amigos (**longitud 1**), solicitud de unión y código/enlace | Facilita encontrar grupos afines sin buscador abierto genérico | `[00:05–01:42]` |
| **Entra** | Roles de **promotor** / copromotores, **mínimo de asistentes** con alerta y acciones `confirmarAsistencia()`, `cancelarPlan()`, `posponerPlan()` | Completa el ciclo de vida real de un `Plan` ante bajas e imprevistos | `[04:27–04:41]`, `[10:09–16:01]` |
| **Entra** | Estacionalidad de `Actividad`, notificación de valoración post-plan y valoración de `Actividad` dentro del `Plan` | Mejora la precisión del motor de recomendación | `[05:24–05:45]`, `[08:09–08:48]`, `[16:41–18:20]` |
| **Entra** | `caracterizarUsuario()` (onboarding *cold start*) y `resetearIntereses()` | Permite entrenar inicialmente el recomendador desde el alta | `[18:21–19:55]` |
| **Sale del modelo** | Entidad `Día` en el Modelo del Dominio, `crearCalendario()`, `PLANES_ABIERTO` | Simplificación estructural sin pérdida funcional (`Calendario` y `GRUPO_ABIERTO` cubren esas responsabilidades) | `[01:44–02:17]`, `[06:09–06:57]` |
| **Pospuesto** | Mensajería interna y funciones de red social (publicaciones en grupo) | Fuera de la versión `1.0`; reservado como posible evolución futura | `[03:11–04:15]` |

## 7. Modelado y decisiones del grupo

### 7.1. Artefactos RUP afectados

> [!NOTE]
> Durante esta sesión se revisaron los diagramas iniciales del repositorio (commit `5c15b3a`). Con posterioridad inmediata a la grabación (commits `0985552` y `c3f9a79` del mismo `16/12/2026`), se aplicó un primer ajuste parcial en `plan.puml` (`PLAN PENDIENTE`, `ARCHIVADO`, restricción de `eliminarPlan()`) y `actividad.puml` (`ACTIVIDAD ACTIVA`, `ASIGNADA`); quedan pendientes el resto de cambios estructurales detallados en el apartado `7.2`.

| Artefacto | Imagen | Fuente | Estado tras la sesión |
|-|:-:|:-:|:-:|
| Diagrama de clases (sin atributos) | [`Ver`](../../images/RUP/00-modelo-del-dominio/diagramaDeClases.svg) | [`.puml`](../../RUP/00-modelo-del-dominio/diagramaDeClases.puml) | 🟡 Pendiente de actualizar |
| Diagrama de clases formal (con atributos) | [`Ver`](../../images/RUP/00-modelo-del-dominio/diagramaDeClasesFormal.svg) | [`.puml`](../../RUP/00-modelo-del-dominio/diagramaDeClasesFormal.puml) | 🟡 Pendiente de actualizar |
| Estados de `Plan` | [`Ver`](../../images/RUP/00-modelo-del-dominio/estados-entidades/plan.svg) | [`.puml`](../../RUP/00-modelo-del-dominio/estados-entidades/plan.puml) | 🟡 Ajuste parcial aplicado; pendiente cancelar/posponer/mínimo |
| Estados de `Actividad` | [`Ver`](../../images/RUP/00-modelo-del-dominio/estados-entidades/actividad.svg) | [`.puml`](../../RUP/00-modelo-del-dominio/estados-entidades/actividad.puml) | 🟡 Ajuste parcial aplicado; revisar transición/valoración |
| Casos de uso (`Perfil`, `Grupos`, `Tiempo`, `Planes`, `Actividades`) | [`Carpeta`](../../RUP/01-requisitos/01-actores-casos-uso/README.md) | [`01-actores-casos-uso/`](../../RUP/01-requisitos/01-actores-casos-uso/) | 🟡 Pendiente de actualizar |
| Diagrama de contexto de `Usuario` | [`Ver`](../../images/RUP/01-requisitos/01-actores-casos-uso/diagramaContextoUsuario.svg) | [`.puml`](../../RUP/01-requisitos/01-actores-casos-uso/diagramaContextoUsuario.puml) | 🟡 Pendiente de rehacer |
| Priorización de casos de uso (`L0`–`L3`) | — | [`README.md`](../../RUP/01-requisitos/02-priorizar-casos-uso/README.md) | ✅ Validada estructura; actualizar inventario al cambiar CdU |

### 7.2. Cambios solicitados respecto a la versión revisada

| Acción | Elemento / Artefacto | Qué debe cambiar y por qué | Evidencia |
|-|:-:|-|-|
| **Eliminar** | Entidad `Día` (`diagramaDeClases*.puml`) | Suprimir `Día` y enlazar `Plan` directamente con `Calendario` (`D-06`, `RF-24`) | `[06:09–07:23]` |
| **Añadir** | Atributos/relación de **promotor(es)** y **mínimo de asistentes** en `Plan` | Indicar quién promueve el plan (y copromotores) y si hay mínimo estricto de asistentes (`RF-22`, `RF-27`) | `[04:27–04:41]`, `[15:22–15:30]` |
| **Añadir** | Atributo de **estacionalidad / temporada** en `Actividad` | Permitir filtrar y recomendar actividades según época del año (`RF-25`, `RN-12`) | `[08:16–08:48]` |
| **Modificar** | Relación de `Valoración` con `Plan` y `Actividad` | Vincular la valoración de `Actividad` al contexto del `Plan` en que se realizó (`RN-10`, `D-10`) | `[16:41–18:20]` |
| **Modificar** | `plan.puml` (estados de `Plan`) | Restringir `eliminarPlan()` a propuestas sin tracción, añadir `cancelarPlan()` (vuelve a estado sin fecha/calendario), `posponerPlan()`, `confirmarAsistencia()` y transición automática o por umbral a `CONFIRMADO` (`RF-26`, `RF-28`, `RN-07`, `RN-08`) | `[09:04–16:01]` |
| **Modificar** | `actoresCasosUso*.puml` | Añadir `solicitarUnirseGrupo()`, `confirmarAsistencia()`, `cancelarPlan()`, `posponerPlan()`, `caracterizarUsuario()` (`<<extend>>` de `registrarUsuario()`), `resetearIntereses()`; quitar `crearCalendario()` y revisar `seleccionarDia()` / `editarDia()` tras quitar `Día` | `[00:35–01:42]`, `[06:50–06:57]`, `[12:58–14:16]`, `[18:21–19:55]` |
| **Rehacer** | `diagramaContextoUsuario.puml` | Quitar `PLANES_ABIERTO`, `crearCalendario()` y `seleccionarActividad()` dentro de `ACTIVIDAD_ABIERTO`; resolver si se mantiene `ACTIVIDADES_ABIERTO` (`D-08`) y reflejar nuevos CdU y acceso a planes propios desde `SESION_INICIADA` (`RF-21`) | `[01:43–02:37]`, `[05:04–06:08]`, `[06:50–06:57]`, `[20:10–20:18]` |
| **Actualizar** | `02-priorizar-casos-uso/README.md` y `RUP/README.md` | Reubicar en los lotes `L0`–`L3` y en la matriz de trazabilidad los casos añadidos o eliminados (manteniendo el criterio de lotes ya validado) | `[20:20–20:54]` |

### 7.3. Decisiones de modelado del grupo

| ID | Decisión | Origen | Motivo | ¿Validada? |
|:-:|-|-|-|:-:|
| `D-06` | Eliminar la entidad `Día` del Modelo del Dominio y conectar `Plan` directamente con `Calendario`. | Equipo *(tras reunión con Masías)* | Evita redundancia conceptual porque `Calendario` ya gestiona fechas, ocupación e historial. | ✅ Sí (`[06:09–07:23]`) |
| `D-07` | Eliminar el estado `PLANES_ABIERTO` del diagrama de contexto, mostrando los planes del grupo en `GRUPO_ABIERTO` y los planes unidos en `SESION_INICIADA`. | Equipo | Un grupo abierto ya contiene el listado de planes del grupo junto a su gestión propia. | ✅ Sí (`[01:43–02:37]`) |
| `D-08` | Revisar si se conserva el estado `ACTIVIDADES_ABIERTO` (recomendado por Masías) o se integra el listado de actividades dentro de `PLAN_ABIERTO`. | Equipo *(ponencia interna)* | En `revision01` quedó abierto el contraste entre mantener `ACTIVIDADES_ABIERTO` + `ACTIVIDAD_ABIERTO` o simplificarlo en `PLAN_ABIERTO`. | 🟡 Pendiente (`[05:46–06:08]`) |
| `D-09` | Adoptar **`promotor`** (en lugar de *propietario*) para quien impulsa un `Plan`, permitiendo designar copromotores. | Revisor y equipo | Representa mejor la dinámica colaborativa del grupo que una relación de propiedad. | ✅ Sí (`[04:27–04:41]`) |
| `D-10` | Modelar la valoración de `Actividad` vinculada al `Plan` concreto donde se ejecutó, además de la valoración global del `Plan`. | Revisor | Evita contaminar la nota de buenas actividades por culpa de otras actividades del mismo plan y mejora el reentrenamiento de la IA. | ✅ Sí (`[16:41–18:20]`) |
| `D-11` | Incorporar `caracterizarUsuario()` como `<<extend>>` de `registrarUsuario()` y `resetearIntereses()` desde el perfil. | Consenso equipo y revisor | Resuelve el arranque en frío del recomendador en el alta y permite recalibrar preferencias sin crear una cuenta nueva. | ✅ Sí (`[18:21–19:55]`) |

## 8. Glosario: términos nuevos o corregidos

| Término | Significado | Cambio |
|-|-|-|
| **Promotor** | Miembro que propone o impulsa un `Plan` y gestiona sus ajustes, pudiendo designar copromotores. | Nuevo *(sustituye a «propietario»)* |
| **Longitud 0 / Longitud 1 (de grupos)** | Clasificación de visibilidad de grupos: **longitud 0** son los grupos propios del usuario; **longitud 1** son los grupos a los que pertenecen miembros de sus grupos propios. | Nuevo |
| **Estacionalidad** | Propiedad de una `Actividad` que indica en qué estación o época del año es viable realizarla (p. ej., invierno o verano). | Nuevo |
| **Cancelar plan** | Acción de retirar un `Plan` del `Calendario` dejándolo sin fecha asignada, pero conservándolo para reutilizarlo en el futuro. | Nuevo |
| **Posponer plan** | Acción de aplazar un `Plan` que mantiene interés pero no alcanza las condiciones (p. ej., mínimo de asistentes) para la fecha prevista. | Nuevo |
| **Caracterizar usuario** | Flujo guiado inicial (y reactivable tras resetear intereses) para capturar preferencias mediante selección y reordenación de planes piloto. | Nuevo |
| **Día** | *Eliminado del Modelo del Dominio.* Sus responsabilidades de fechas disponibles/ocupadas pasan directamente a `Calendario`. | Eliminado del dominio |

## 9. Dudas abiertas y preguntas pendientes

**Decisiones de modelado tras la revisión**

1. **¿Se conserva `ACTIVIDADES_ABIERTO` en el diagrama de contexto** (siguiendo la indicación previa de Masías) **o se integra dentro de `PLAN_ABIERTO`** como propuso el equipo (`[05:46–06:08]`)?
2. **¿Permanece `Día` en algún punto del contexto/navegación** o desaparece por completo también de los diagramas de casos de uso y de contexto (`[06:18–06:25]`)?
3. **Transición a `CONFIRMADO`**: cuando existe un mínimo de asistentes, ¿`confirmarPlan()` ocurre de forma automática al alcanzarse el umbral (`[12:40–12:57]`) o requiere además confirmación explícita del promotor?
4. **Identidad de participantes en documentación**: confirmar el nombre completo del **Revisor**, del **tercer integrante oficial** en [`README.md`](../../README.md) y quién ejerció como ponente en `revision01`.

**Preguntas abiertas heredadas de [`docs/propuesta/README.md`](../propuesta/README.md#6-preguntas-abiertas-para-validar)**

5. ¿Qué algoritmo o familia de algoritmos de IA se empleará para combinar selección multicriterio y aprendizaje con las valoraciones?
6. ¿El orden o peso entre disponibilidad, distancia, precio y preferencias es fijo o configurable por `Grupo`?
7. ¿De qué catálogo o fuente externa inicial se nutrirán las actividades/planes nuevos más allá de `caracterizarUsuario()`?
8. ¿La ventana semanal de propuestas es fija o configurable por `Grupo`?
9. ¿Las ubicaciones se modelan como dirección/coordenadas o por zona/barrio?
10. ¿Se confirma un único `Plan` ganador por semana o pueden convivir varios planes confirmados en un mismo `Grupo`?

## 10. Acuerdos y tareas del grupo

| | Tarea | Responsable | Fecha límite |
|:-:|-|-|-|
| ☑ | Transcribir la grabación de `revision01` y redactar su acta formal | Equipo *(asistido con IA)* | 17/12 |
| ☐ | Actualizar `diagramaDeClases*.puml` eliminando `Día` y añadiendo promotor, estacionalidad, mínimo de asistentes y contexto de `Valoración` | Equipo | Por definir |
| ☐ | Completar `estados-entidades/plan.puml` y `actividad.puml` con `cancelarPlan()`, `posponerPlan()`, mínimos y valoración en contexto de `Plan` | Equipo | Por definir |
| ☐ | Actualizar `actoresCasosUso*.puml` y rehacer `diagramaContextoUsuario.puml` (quitar `PLANES_ABIERTO`, `crearCalendario()` y `seleccionarActividad()` en `ACTIVIDAD_ABIERTO`; añadir nuevos CdU) | Equipo | Por definir |
| ☐ | Actualizar `02-priorizar-casos-uso/README.md` y la matriz de `RUP/README.md` con el nuevo catálogo de CdU antes de empezar `03-detalle-casos-uso/` | Equipo | Por definir |
| ☐ | Confirmar nombre del revisor, ponente y tercer integrante en [`README.md`](../../README.md) y en esta acta | Equipo | Por definir |

**Próxima sesión:** Pendiente de programar *(tras aplicar las correcciones de modelado en `RUP/`)*.

---

**Fuentes de esta sesión:** grabación de la revisión del 16/12/2026 (`AUDIO-2026-12-16-14-47-07.m4a`, [`transcripts/revision01.md`](transcripts/revision01.md)) · [`docs/propuesta/README.md`](../propuesta/README.md) · artefactos de [`RUP/`](../../RUP/README.md) en versión `5c15b3a` (y posteriores ajustes iniciales en `0985552`).

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
