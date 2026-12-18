<div align="right">

<sub>[Inicio](../../README.md) · [Estructura](../../ESTRUCTURA.md) · [RUP](../../RUP/README.md) · [Documentación](../README.md) [ **Propuesta inicial** · [Revision01](../sesiones/revision01.md) · [Scripts](../scripts/README.md) ]</sub>

</div>

# Propuesta inicial del proyecto

<div align="center">

**[Resumen del planteamiento](#1-resumen-del-planteamiento)** &nbsp;·&nbsp; **[Requisitos extraídos](#2-requisitos-extraídos)** &nbsp;·&nbsp; **[Alcance](#3-alcance-inicial)** &nbsp;·&nbsp; **[Decisiones de modelado](#4-decisiones-de-modelado-del-grupo)** &nbsp;·&nbsp; **[Glosario](#5-glosario-inicial)** &nbsp;·&nbsp; **[Preguntas abiertas](#6-preguntas-abiertas-para-validar)**

</div>

Análisis estructurado del documento de partida [`email.txt`](email.txt) (presentado por Alejandro de la Peña, José Luis de la Asunción y el tercer integrante del equipo) y su relación con el boceto inicial de dominio y casos de uso ([`bocetoInicial.jpeg`](../../images/pizarras/bocetoInicial.jpeg)).

## 1. Resumen del planteamiento

### 1.1. Objetivo del sistema

Crear un **planificador inteligente de planes entre amigos** para facilitar la organización de quedadas y encontrar el plan que mejor se adapte al conjunto del grupo mediante inteligencia artificial.

### 1.2. Flujo semanal de propuestas y perfil de cada miembro

- Todos los miembros del grupo tienen acceso a la aplicación.
- Periódicamente (por ejemplo, cada lunes), los miembros pueden proponer planes para realizar durante la semana indicando:
  - Nombre del plan.
  - Lugar donde se realizaría.
  - Coste aproximado.
- Cada miembro indica en su perfil / calendario:
  - Su ubicación habitual.
  - Su disponibilidad de días y horarios.
  - Su presupuesto máximo.
  - Sus preferencias sobre los planes propuestos.

### 1.3. Análisis multicriterio mediante IA y equidad

Una vez recogidos todos los datos, la IA analiza las distintas propuestas evaluando cuatro aspectos:

| Prioridad sugerida | Aspecto | Qué evalúa la IA |
|:-:|-|-|
| **1** | **Disponibilidad** | Buscar el día y la hora en los que pueda asistir el mayor número de personas del grupo. |
| **2** | **Distancia** | Calcular la distancia desde la ubicación habitual de cada miembro hasta el lugar de cada plan. |
| **3** | **Precio** | Comprobar qué planes se ajustan mejor al presupuesto máximo de cada persona. |
| **4** | **Preferencias** | Tener en cuenta los gustos e intereses individuales de todos los miembros. |

- El sistema debe respetar un **orden de prioridad entre criterios** (por ejemplo, priorizar un plan algo más lejano al que puedan ir seis amigos frente a uno más cercano al que solo puedan ir tres).
- La aplicación recomienda el **plan, día y hora más adecuados**, **explicando los motivos de la elección** y dando **la misma importancia a todos los miembros del grupo**.

### 1.4. Valoración posterior y aprendizaje de nuevos planes

Tras cada quedada, los asistentes pueden valorar el plan (y sus actividades) realizados, de modo que la inteligencia artificial aprenda de los gustos históricos del grupo y, con el tiempo, recomiende **nuevos planes sin necesidad de que los propios miembros los hayan propuesto**.

## 2. Requisitos extraídos

**Leyenda:** **C** = recogido y consolidado en la propuesta y boceto · **P** = propuesto en `email.txt`, pendiente de validación formal · **Q** = abierto, requiere definición con el profesor/cliente.

### 2.1. Requisitos funcionales (`RF`)

| ID | | Requisito | Fuente / Evidencia |
|-|:-:|-|-|
| `RF-01` | C | Permitir el registro, inicio de sesión, actualización y eliminación del perfil de `Usuario`. | `email.txt` (acceso de todos los miembros) · `bocetoInicial.jpeg` |
| `RF-02` | C | Permitir a cada `Usuario` configurar su ubicación habitual, su presupuesto máximo y sus preferencias generales. | `email.txt` (párrafo 3) |
| `RF-03` | C | Permitir crear, consultar, actualizar y eliminar grupos de amigos, así como invitar a otros usuarios, unirse a un `Grupo` o salir de él. | `email.txt` (conjunto del grupo) · `bocetoInicial.jpeg` |
| `RF-04` | C | Permitir a cada `Usuario` crear, ver y actualizar su `Calendario` y seleccionar días para indicar su disponibilidad de días y horarios. | `email.txt` (párrafo 3) · `bocetoInicial.jpeg` |
| `RF-05` | C | Actualizar automáticamente el estado temporal de los días y planes conforme avanza el `Tiempo`. | `bocetoInicial.jpeg` (`Tiempo --> editarDia()`) |
| `RF-06` | C | Permitir proponer planes (`crearPlan()`) indicando nombre del plan, ubicación donde se realizará, coste aproximado y descripción. | `email.txt` (párrafo 3) · `bocetoInicial.jpeg` |
| `RF-07` | C | Permitir consultar, editar y eliminar planes propuestos, así como unirse o salirse de un `Plan`. | `bocetoInicial.jpeg` |
| `RF-08` | C | Permitir asociar, crear, editar, eliminar y seleccionar actividades dentro de un `Plan`. | `bocetoInicial.jpeg` |
| `RF-09` | P | Permitir a cada miembro indicar sus preferencias sobre los planes propuestos. | `email.txt` (párrafo 3 y criterio de preferencias) |
| `RF-10` | P | Analizar automáticamente (por tiempo o bajo petición) las propuestas del `Grupo` evaluando disponibilidad, distancia, precio y preferencias. | `email.txt` (párrafos 4–6) |
| `RF-11` | P | Aplicar un orden de prioridad configurable o predefinido entre disponibilidad, distancia, precio y preferencias al comparar propuestas. | `email.txt` (párrafo 6) |
| `RF-12` | P | Recomendar el `Plan`, el `Día` y la hora más adecuados para el grupo. | `email.txt` (párrafo 7) |
| `RF-13` | P | Mostrar una explicación legible con los motivos por los que la IA ha seleccionado el plan recomendado. | `email.txt` (párrafo 7) |
| `RF-14` | C | Permitir confirmar un `Plan` recomendado para su celebración. | Derivado de `email.txt` (párrafos 7–8) |
| `RF-15` | C | Permitir a los asistentes valorar el `Plan` (`valorarPlan()`) y las `Actividades` (`valorarActividad()`) tras celebrarse la quedada. | `email.txt` (párrafo 8) · `bocetoInicial.jpeg` |
| `RF-16` | P | Aprender de los gustos históricos y valoraciones del grupo para mejorar recomendaciones futuras. | `email.txt` (párrafo 8) |
| `RF-17` | P | Recomendar nuevos planes y actividades sin necesidad de que los miembros los hayan propuesto previamente. | `email.txt` (párrafos 8–9) |
| `RF-18` | Q | Permitir proponer planes semanalmente (por ejemplo, cada lunes para la semana en curso) con ventana de cierre configurable. | `email.txt` (párrafo 3) |

### 2.2. Requisitos no funcionales (`RNF`)

| ID | | Requisito | Fuente / Evidencia |
|-|:-:|-|-|
| `RNF-01` | P | **Explicabilidad**: toda recomendación generada por la IA debe ir acompañada de los motivos de su elección en lenguaje comprensible. | `email.txt` (párrafo 7) |
| `RNF-02` | P | **Equidad grupal**: el algoritmo de evaluación debe dar exactamente el mismo peso e importancia a todos los miembros del grupo. | `email.txt` (párrafo 7) |
| `RNF-03` | P | **Acceso multiusuario**: todos los integrantes del grupo acceden directamente a la aplicación para gestionar sus datos y propuestas. | `email.txt` (párrafo 3) |
| `RNF-04` | Q | **Viabilidad académica y de cálculo**: las técnicas de IA seleccionadas deben ser implementables en el marco de la asignatura. | `email.txt` (párrafo 10) |

### 2.3. Reglas de negocio (`RN`)

| ID | | Regla | Fuente / Evidencia |
|-|:-:|-|-|
| `RN-01` | P | El cálculo de la recomendación del grupo pondera por igual a todos los miembros (sin usuarios con voto privilegiado). | `email.txt` (párrafo 7) |
| `RN-02` | P | La comparación entre planes respeta el orden de prioridad establecido entre criterios (disponibilidad > distancia > precio > preferencias, salvo ajuste validado). | `email.txt` (párrafo 6) |
| `RN-03` | P | Solo se puede emitir valoración posterior de un `Plan` o `Actividad` cuando el plan ha sido realizado. | `email.txt` (párrafo 8) |
| `RN-04` | C | Un `Plan` siempre pertenece a un `Grupo`, se ubica en un `Día` y puede contener una o más `Actividades`. | `bocetoInicial.jpeg` |
| `RN-05` | P | Todo miembro debe poder consultar su disponibilidad y restricciones personales (`ubicacionHabitual`, `presupuestoMaximo`, `preferencias`). | `email.txt` (párrafo 3) |
| `RN-06` | P | Las recomendaciones automáticas de nuevos planes se apoyan en el historial de valoraciones y gustos aprendidos del grupo. | `email.txt` (párrafo 8) |

## 3. Alcance inicial

| Cambio | Elemento / Funcionalidad | Motivo |
|-|-|-|
| **Entra** | Gestión de usuarios, grupos, calendarios/días de disponibilidad, propuestas de planes y actividades, motor de recomendación multicriterio con explicación y aprendizaje a partir de valoraciones. | Núcleo planteado en `email.txt` y `bocetoInicial.jpeg`. |
| **Por definir** | Elección de algoritmo/modelo concreto de IA, modo de cálculo de distancias geográficas y origen de datos para sugerir planes externos nuevos. | Pregunta abierta en `email.txt` (párrafo 10). |
| **Fuera de Requisitos** | Reserva real de restaurantes/entradas, pasarelas de pago entre amigos o mensajería en tiempo real completa. | No se mencionan en la propuesta; fuera del alcance actual de Requisitos. |

## 4. Decisiones de modelado del grupo

Decisiones adoptadas por el equipo al transformar [`email.txt`](email.txt) y [`bocetoInicial.jpeg`](../../images/pizarras/bocetoInicial.jpeg) en artefactos RUP formales, pendientes de validar con el profesor/cliente:

| ID | Decisión | Motivo | ¿Validada? |
|:-:|-|-|:-:|
| `D-01` | Incorporar las entidades `Valoración` y `Recomendación` en el modelo del dominio v2 manteniendo las 6 entidades originales del boceto. | El boceto v1 no recogía explícitamente dónde guardar las preferencias/valoraciones por usuario ni la puntuación y explicación de la IA descritas en `email.txt`. | Pendiente |
| `D-02` | Normalizar el nombre de clase `Actividades` del boceto a `Actividad` en singular. | Convención estándar UML y coherencia con los casos de uso (`crearActividad()`, `editarActividad()`). | Pendiente |
| `D-03` | Agrupar los casos de uso en 5 bloques (`Perfil`, `Grupos`, `Tiempo`, `Planes`, `Actividades`), integrando `Calendario` y `Día` en `Tiempo`. | Evita diagramas mínimos de 2–3 casos y alinea los bloques funcionales con el modelo del dominio (igual que en `SDR`). | Pendiente |
| `D-04` | Completar el catálogo del boceto (28 CdU) con 10 casos necesarios para navegación (`cerrarSesion()`, `abrirInicio()`, `abrirPerfil()`, `verGrupos()`, `consultarPlanes()`, `consultarActividades()`) y flujo de IA (`recomendarPlan()`, `confirmarPlan()`, `finalizarPlan()`, `recomendarActividad()`). | Garantizar un diagrama de contexto conexo y cubrir las dos funciones principales de IA de `email.txt`. | Pendiente |
| `D-05` | No modelar la IA como actor externo, sino como comportamiento interno del sistema ejecutado en `recomendarPlan()` y `recomendarActividad()`. | En UML/RUP los actores son externos al sistema (`UsuarioNoRegistrado`, `Usuario`, `Tiempo`); el motor de IA forma parte del sistema. | Pendiente |

## 5. Glosario inicial

| Término | Significado |
|-|-|
| **UsuarioNoRegistrado** | Persona que aún no tiene cuenta o sesión iniciada; únicamente puede registrarse o iniciar sesión. |
| **Usuario** | Miembro registrado que gestiona su perfil, disponibilidad, grupos, planes, actividades y valoraciones. |
| **Tiempo** | Actor temporal que representa eventos disparados automáticamente por el paso del tiempo (actualización de días, cierre semanal de propuestas, finalización de planes pasados). |
| **Grupo** | Conjunto de amigos que comparten planes y preferencias comunes para organizar quedadas. |
| **Calendario** | Agenda personal donde cada `Usuario` organiza y consulta sus días disponibles. |
| **Día** | Fecha concreta asociada tanto a la disponibilidad horaria del `Usuario` como a la celebración de un `Plan`. |
| **Plan** | Propuesta de quedada (nombre, lugar, coste aproximado y horario) dentro de un `Grupo`, evaluada o recomendada por la IA. |
| **Actividad** | Acción concreta contenida dentro de un `Plan` (p. ej., cena, bolos, senderismo), susceptible de selección y valoración. |
| **Valoración** | Preferencia previa sobre una propuesta o puntuación posterior emitida por un `Usuario` tras realizar un `Plan` o `Actividad`. |
| **Recomendación** | Resultado del motor de IA que propone el mejor `Plan`, `Día` y hora (o una nueva `Actividad`) junto con su puntuación y explicación. |

## 6. Preguntas abiertas para validar

Derivadas directamente del cierre de [`email.txt`](email.txt) y del paso de boceto a RUP:

**Inteligencia artificial y criterios**
1. ¿Qué algoritmo o familia de algoritmos de IA resulta más adecuado para combinar la selección multicriterio y el aprendizaje a partir de valoraciones en el alcance de clase?
2. ¿Cómo debe establecerse el orden de prioridad o peso entre disponibilidad, distancia, precio y preferencias (fijo en el sistema o configurable por cada `Grupo`)?
3. ¿De qué catálogo o fuente se nutrirá la recomendación automática de **nuevos planes** cuando aún haya pocas propuestas previas (*cold start*)?

**Reglas funcionales del grupo y calendario**
4. La propuesta semanal (p. ej., cada lunes), ¿es una cadencia fija obligatoria o cada `Grupo` puede fijar su propia ventana de propuestas y votación?
5. ¿La ubicación de un `Plan` y de cada `Usuario` se introduce como dirección/coordenadas o mediante zona/barrio aproximado?
6. Cuando un `Plan` propuesto se confirma, ¿se crea un único `Plan` ganador por semana o pueden mantenerse varios activos en el grupo?

---

**Fuentes de este documento:** [`docs/propuesta/email.txt`](email.txt) · [`images/pizarras/bocetoInicial.jpeg`](../../images/pizarras/bocetoInicial.jpeg)

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
