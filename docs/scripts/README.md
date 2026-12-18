<div align="right">

<sub>[Inicio](../../README.md) · [Estructura](../../ESTRUCTURA.md) · [RUP](../../RUP/README.md) · [Documentación](../README.md) [ [Propuesta inicial](../propuesta/README.md) · [Revision01](../sesiones/revision01.md) · **Scripts** ]</sub>

</div>

# Scripts de utilidad (`docs/scripts/`)

Utilidades para generar automáticamente el prototipo navegable por rol dentro de [`RUP/01-requisitos/04-prototipo-navegable/`](../../RUP/01-requisitos/04-prototipo-navegable/README.md) a partir de los diagramas de contexto y los wireframes Salt exportados.

## Generador del mockup navegable

Están disponibles dos implementaciones equivalentes (`PowerShell` sin dependencias externas en Windows y `Python 3`):

| Script | Entorno | Uso |
|-|-|-|
| [`generar_mockup_navegable.ps1`](generar_mockup_navegable.ps1) | Windows PowerShell | `powershell -NoProfile -ExecutionPolicy Bypass -File docs/scripts/generar_mockup_navegable.ps1 -Actor all` |
| [`generar_mockup_navegable.py`](generar_mockup_navegable.py) | Python 3 | `python3 docs/scripts/generar_mockup_navegable.py all` |

### Parámetros admitidos

- `Usuario` — lee `RUP/01-requisitos/01-actores-casos-uso/diagramaContextoUsuario.puml` y escribe en `RUP/01-requisitos/04-prototipo-navegable/usuario/`.
- `DuenoGrupo` — lee `diagramaContextoDuenoGrupo.puml` y escribe en `RUP/01-requisitos/04-prototipo-navegable/duenoGrupo/`.
- `Promotor` — lee `diagramaContextoPromotor.puml` y escribe en `RUP/01-requisitos/04-prototipo-navegable/promotor/`.
- `all` *(por defecto)* — regenera los tres actores.

### Tres tipos de fila en las tablas `| Botón / acción | Caso de uso |`

| Tipo | Forma | Significado |
|-|-|-|
| **Enlace activo** | `[[**Etiqueta**] -> destino.md]` | El actor tiene permiso en su diagrama de contexto y navega al caso de uso destino. |
| **Acción restringida por rol** | `**Etiqueta**` *(sin enlace)* | El wireframe compartido muestra un botón reservado a `DuenoGrupo` o `Promotor`; el actor actual no dispone de esa transición. |
| **Retorno a sesión cerrada** | `[[**Cerrar sesión**] -> cerrarSesion.md]` | El flujo regresa a `SESION_CERRADA`, desde donde puede reiniciarse sesión (`iniciarSesion.md`). |

---

<div align="center">

<sub>Proyecto pyTPIA · Universidad Europea del Atlántico · 2026–2027</sub>

</div>
