<div align="right">

<sub>[Inicio](../../../README.md) · [Estructura](../../../ESTRUCTURA.md) · [RUP](../../README.md) [ [Modelo del dominio](../../00-modelo-del-dominio/README.md) · [Actores y casos de uso](../01-actores-casos-uso/README.md) · [Priorización](../02-priorizar-casos-uso/README.md) · [Detalle](../03-detalle-casos-uso/README.md) · **Prototipo navegable** [ [Usuario](usuario/iniciarSesion.md) · [Dueño de grupo](duenoGrupo/iniciarSesion.md) · [Promotor](promotor/iniciarSesion.md) ] ] · [Documentación](../../../docs/README.md)</sub>

</div>

# Prototipo navegable (`RUP/01-requisitos/04-prototipo-navegable/`)

> *Derivado automáticamente desde los diagramas de contexto y los wireframes Salt, siguiendo el enfoque puente de `pyCelda` entre Requisitos y Análisis.*

Mockup navegable por actor dentro de la disciplina de Requisitos en el que cada pantalla muestra su wireframe oficial de [`03-detalle-casos-uso/`](../03-detalle-casos-uso/README.md) junto con la tabla `| Botón / acción | Caso de uso |` que enlaza únicamente a las transiciones autorizadas en el diagrama de contexto del rol, conservando siempre visible la barra de navegación estándar del repositorio.

## Navegadores por actor

<div align="center">

| Actor | Punto de entrada | Páginas generadas | Qué puedes recorrer |
|-|-|:-:|-|
| **`Usuario`** | [Iniciar recorrido · `Usuario`](usuario/iniciarSesion.md) | **26** | Registro, calibración *cold start* (`caracterizarUsuario()`), inicio con grupos propios y planes confirmados, perfil, calendario, grupos básicos, consulta/confirmación de asistencia/preferencia y valoración de planes y actividades (`24` CUs de contexto + `registrarUsuario` + `caracterizarUsuario`). |
| **`Dueño de grupo`** | [Iniciar recorrido · `DuenoGrupo`](duenoGrupo/iniciarSesion.md) | **31** | Todo el flujo de `Usuario` + gobierno de grupo heredado de `AdminGrupo` (`actualizarGrupo()`, `invitarGrupo()`, `responderSolicitudGrupo()`) y exclusivo de `DuenoGrupo` (`asignarAdministrador()`, `retirarAdministrador()`, `eliminarGrupo()`). |
| **`Promotor`** | [Iniciar recorrido · `Promotor`](promotor/iniciarSesion.md) | **38** | Todo el flujo de `Usuario` + ciclo completo de planificación (`editarPlan()`, `designarPromotor()`, `recomendarPlan()`, `confirmarPlan()`, `cancelarPlan()`, `posponerPlan()`, `eliminarPlan()`) y gestión de actividades (`crearActividad()`, `editarActividad()`, `asignarActividad()`, `desasignarActividad()`, `eliminarActividad()`, `recomendarActividad()`). |

</div>

## Cómo funciona y cómo se regenera

- **Fuente de verdad**: lee directamente [`diagramaContextoUsuario.puml`](../01-actores-casos-uso/diagramaContextoUsuario.puml), [`diagramaContextoDuenoGrupo.puml`](../01-actores-casos-uso/diagramaContextoDuenoGrupo.puml), [`diagramaContextoPromotor.puml`](../01-actores-casos-uso/diagramaContextoPromotor.puml) y los `.svg` de [`images/RUP/01-requisitos/03-detalle-casos-uso/`](../../../images/RUP/01-requisitos/).
- **Regeneración automatizada**:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File docs/scripts/generar_mockup_navegable.ps1 -Actor all
```

```bash
python3 docs/scripts/generar_mockup_navegable.py all
```

- **Protección de overrides manuales**: cualquier página con `<!-- MANUAL OVERRIDE: el script no sobreescribe este fichero -->` se respeta al regenerar.
- **Restricciones visibles por rol**: cuando una vista compartida (`verGrupos()`, `consultarActividades()`, `seleccionarActividad()`) dibuja un botón exclusivo de `DuenoGrupo` o `Promotor`, la tabla de actores sin permiso muestra la fila **sin enlace** indicando explícitamente `(solo DuenoGrupo — sin permiso)` o `(solo Promotor — sin permiso)`.

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
