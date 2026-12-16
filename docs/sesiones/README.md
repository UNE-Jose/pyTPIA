<!--
  PLANTILLA DE SESIÓN DE REQUISITADO · PYTPIA
  ===========================================
  Cómo usarla:
  1. Copia este archivo como `sesionNN.md` (`sesion01.md`, `sesion02.md`…).
  2. Sustituye todo lo que va entre <ANGULOS>.
  3. Borra los apartados que no apliquen en esa sesión, salvo 1, 2, 3, 9 y 10, que van siempre.

  Convenciones (mantenerlas en todas las sesiones):
  - IDs de requisitos continuos entre sesiones: la propuesta inicial cerró en `RF-18`, `RNF-04`, `RN-06` y `D-05`.
    La sesión 01 empieza en `RF-19`, `RNF-05`, `RN-07` y `D-06`. Nunca se reutiliza un ID.
  - Etiquetas de origen: C = confirmado · P = propuesto · Q = pendiente · X = descartado.
  - Evidencia: minuto de la grabación (`mm:ss–mm:ss`) o cita literal del profesor/cliente.
  - Lo que decide el grupo (`D-xx`) nunca se presenta como si lo hubiera pedido el profesor/cliente.
  - Diagramas: fuente en `RUP/<fase>/<actividad>/<nombre>.puml` y SVG espejo en `images/RUP/<fase>/<actividad>/<nombre>.svg`.
-->

<div align="right">

<sub>[Inicio](../../README.md) · [Estructura](../../ESTRUCTURA.md) · [RUP](../../RUP/README.md) · [Documentación](../README.md) [ [Propuesta inicial](../propuesta/README.md) · **Sesión XX** [ [Transcript](transcripts/sesionXX.md) ] · [Uso de IA](../../AI-uso.md) ]</sub>

</div>

# SESIÓN <NN> · <DD/MM/AAAA>

<div align="center">

| | |
|-|-|
| **Tipo** | <Reunión oficial (horario de clase) / Reunión extra> |
| **Profesor / Cliente** | <Nombre> |
| **Proyecto** | pyTPIA |
| **Redacta el acta** | <Nombre> |
| **Duración** | <hh:mm – hh:mm> |
| **Grabación** | <Sí / No · enlace o ubicación> |

</div>

## Índice

1. [Asistencia](#1-asistencia)
2. [Objetivo de la sesión](#2-objetivo-de-la-sesión)
3. [Respuestas a las preguntas pendientes](#3-respuestas-a-las-preguntas-pendientes)
4. [Información nueva del profesor / cliente](#4-información-nueva-del-profesor--cliente)
5. [Cambios en los requisitos](#5-cambios-en-los-requisitos)
6. [Cambios en el alcance](#6-cambios-en-el-alcance)
7. [Modelado](#7-modelado)
8. [Glosario: términos nuevos o corregidos](#8-glosario-términos-nuevos-o-corregidos)
9. [Preguntas para la próxima sesión](#9-preguntas-para-la-próxima-sesión)
10. [Acuerdos y tareas del grupo](#10-acuerdos-y-tareas-del-grupo)

---

## 1. Asistencia

<div align="center">

| Integrante | Asiste |
|-|:-:|
| Alejandro de la Peña | ☐ |
| José Luis de la Asunción | ☐ |
| <Tercer integrante> | ☐ |
| **Total** | **<n>/3 (<%>)** |

</div>

## 2. Objetivo de la sesión

<Ejemplo: Validar con el profesor la propuesta inicial, el modelo del dominio v2 y las decisiones sobre el algoritmo de IA.>

**Material que llevamos:**
- [Propuesta inicial](../propuesta/README.md)
- [Modelo del dominio v2](../../RUP/00-modelo-del-dominio/README.md)
- [Actores y casos de uso](../../RUP/01-requisitos/01-actores-casos-uso/README.md)

## 3. Respuestas a las preguntas pendientes

| Nº | Pregunta pendiente | Respuesta | Estado | Impacto |
|:-:|-|-|:-:|-|
| <1> | <pregunta> | <respuesta, con cita> | ✅ | <RF-xx / D-xx / Ninguno> |

## 4. Información nueva del profesor / cliente

### 4.1. <Tema>

<Resumen en prosa de lo comentado.>

> *"<cita literal>"* (`mm:ss`)

## 5. Cambios en los requisitos

### 5.1. Nuevos

| ID | | Requisito | Evidencia |
|-|:-:|-|-|
| `RF-19` | <C/P/Q> | <enunciado> | <mm:ss> |
| `RNF-05` | <C/P/Q> | <enunciado> | <mm:ss> |
| `RN-07` | <C/P/Q> | <enunciado> | <mm:ss> |

### 5.2. Modificados

| ID | Antes | Ahora | Motivo / evidencia |
|-|-|-|-|
| `<RF-xx>` | <enunciado o etiqueta anterior> | <enunciado o etiqueta nueva> | <mm:ss> |

### 5.3. Descartados

| ID | Requisito | Motivo |
|-|-|-|
| `<RF-xx>` | <enunciado> | <motivo> |

## 6. Cambios en el alcance

| | Cambio | Motivo |
|-|-|-|
| <Entra / Sale> | <…> | <…> |

## 7. Modelado

### 7.1. Diagramas actualizados

<div align="center">

| ![<Descripción del diagrama>](../../images/RUP/<fase>/<actividad>/<nombre>.svg) |
|-|
| <sub>Código fuente: [<nombre>.puml](../../RUP/<fase>/<actividad>/<nombre>.puml)</sub> |

</div>

### 7.2. Cambios respecto a la versión anterior

| Cambio | Elemento | Motivo |
|-|-|-|
| <Añadido / Eliminado / Modificado> | <Clase / atributo / relación> | <Respuesta / requisito RF-xx> |

### 7.3. Decisiones de modelado del grupo

| ID | Decisión | Motivo | ¿Validada? |
|:-:|-|-|:-:|
| `D-06` | <…> | <…> | <Sí / No / Pendiente> |

## 8. Glosario: términos nuevos o corregidos

| Término | Significado |
|-|-|
| **<término>** | <definición> |

## 9. Preguntas para la próxima sesión

**<Tema>**
1. <pregunta>

## 10. Acuerdos y tareas del grupo

| | Tarea | Responsable | Fecha límite |
|:-:|-|-|-|
| ☐ | <Actualizar el modelo del dominio con las respuestas> | <nombre> | <DD/MM> |
| ☐ | <Detallar casos de uso prioritarios> | <nombre> | <DD/MM> |

**Próxima sesión:** <DD/MM/AAAA · hora · lugar>

---

**Fuentes de esta sesión:** <grabación de la reunión del DD/MM/AAAA · documentos de apoyo>

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
