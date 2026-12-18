#!/usr/bin/env python3
"""Genera el prototipo navegable por actor desde diagramaContexto<Actor>.puml y wireframes SVG.

Uso:
    python docs/scripts/generar_mockup_navegable.py [Usuario|DuenoGrupo|Promotor|all]

Salida:
    RUP/01-requisitos/04-prototipo-navegable/<actor_lower>/<cu>.md con rutas relativas.
"""
import re
import sys
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
DIAGRAMS_DIR = REPO / "RUP/01-requisitos/01-actores-casos-uso"
SVG_DIR = REPO / "images/RUP/01-requisitos/03-detalle-casos-uso"
DETAIL_DIR = REPO / "RUP/01-requisitos/03-detalle-casos-uso"
OUT_BASE = REPO / "RUP/01-requisitos/04-prototipo-navegable"

OVERRIDE_MARKER = "<!-- MANUAL OVERRIDE: el script no sobreescribe este fichero -->"

CANONICAL_CU = {
    "SESION_CERRADA": "iniciarSesion",
    "SESION_INICIADA": "abrirInicio",
    "PERFIL_ABIERTO": "abrirPerfil",
    "GRUPOS_ABIERTO": "verGrupos",
    "GRUPO_ABIERTO": "verGrupo",
    "CALENDARIO_ABIERTO": "verCalendario",
    "PLAN_ABIERTO": "consultarPlan",
    "ACTIVIDADES_ABIERTO": "consultarActividades",
    "ACTIVIDAD_ABIERTO": "seleccionarActividad",
}

ACTOR_TITLES = {
    "Usuario": "Usuario",
    "DuenoGrupo": "Dueño de grupo",
    "Promotor": "Promotor",
}

LABELS = {
    "registrarUsuario": "Crear cuenta",
    "caracterizarUsuario": "Calibrar gustos iniciales",
    "iniciarSesion": "Acceder al planificador",
    "cerrarSesion": "Cerrar sesión",
    "abrirInicio": "Inicio",
    "abrirPerfil": "Perfil",
    "actualizarPerfil": "Actualizar perfil",
    "resetearIntereses": "Resetear intereses",
    "eliminarPerfil": "Eliminar perfil",
    "verGrupos": "Grupos",
    "crearGrupo": "Crear grupo",
    "verGrupo": "Ver grupo",
    "unirseGrupo": "Unirse por código",
    "solicitarUnirseGrupo": "Solicitar unirse",
    "salirGrupo": "Salir del grupo",
    "actualizarGrupo": "Actualizar grupo",
    "invitarGrupo": "Invitar al grupo",
    "responderSolicitudGrupo": "Solicitudes pendientes",
    "eliminarGrupo": "Eliminar grupo",
    "asignarAdministrador": "Asignar administrador",
    "retirarAdministrador": "Retirar administrador",
    "verCalendario": "Calendario",
    "actualizarCalendario": "Actualizar disponibilidad",
    "crearPlan": "Crear plan",
    "consultarPlan": "Consultar plan",
    "unirsePlan": "Unirse al plan",
    "salirsePlan": "Salirse del plan",
    "confirmarAsistencia": "Confirmar asistencia",
    "indicarPreferenciaPlan": "Indicar preferencia",
    "valorarPlan": "Valorar plan",
    "editarPlan": "Editar plan",
    "designarPromotor": "Designar promotor",
    "eliminarPlan": "Eliminar plan",
    "recomendarPlan": "Recomendar plan IA",
    "confirmarPlan": "Confirmar plan",
    "cancelarPlan": "Cancelar plan",
    "posponerPlan": "Posponer plan",
    "consultarActividades": "Consultar actividades",
    "seleccionarActividad": "Seleccionar actividad",
    "valorarActividad": "Valorar actividad",
    "crearActividad": "Crear actividad",
    "editarActividad": "Editar actividad",
    "eliminarActividad": "Eliminar actividad",
    "asignarActividad": "Asignar actividad",
    "desasignarActividad": "Desasignar actividad",
    "recomendarActividad": "Recomendar actividad IA",
}

WIREFRAME_LABELS = {
    "wireframe.svg": "Vista principal",
    "wireframe-error.svg": "Error de validación",
    "wireframe-bloqueada.svg": "Bloqueado",
    "wireframe-dueno.svg": "Vista Dueño de grupo",
    "wireframe-promotor.svg": "Vista Promotor",
    "wireframe-sin-compatibilidad.svg": "Sin fechas compatibles",
}

# Reglas de selección de variantes SVG según el rol que navega
ACTOR_SVG_FILTER = {
    ("Usuario", "verGrupo"): ["wireframe.svg"],
    ("DuenoGrupo", "verGrupo"): ["wireframe-dueno.svg"],
    ("Promotor", "verGrupo"): ["wireframe.svg"],
    ("Usuario", "consultarPlan"): ["wireframe.svg"],
    ("DuenoGrupo", "consultarPlan"): ["wireframe.svg"],
    ("Promotor", "consultarPlan"): ["wireframe.svg", "wireframe-promotor.svg"],
}

# Etiquetas literales de los botones dentro de cada pantalla/formulario
CONTEXTUAL_LABELS = {
    ("abrirInicio", "abrirPerfil"): "Perfil",
    ("abrirInicio", "verGrupos"): "Grupos",
    ("abrirInicio", "verGrupo"): "Ver grupo",
    ("abrirInicio", "verCalendario"): "Calendario",
    ("abrirInicio", "consultarPlan"): "Consultar plan",
    ("abrirInicio", "cerrarSesion"): "Cerrar sesión",
    ("abrirPerfil", "abrirInicio"): "Inicio",
    ("verGrupos", "abrirInicio"): "Inicio",
    ("verGrupos", "eliminarGrupo"): "Eliminar",
    ("verGrupo", "abrirInicio"): "Inicio",
    ("verGrupo", "verGrupos"): "Ver grupos",
    ("verGrupo", "consultarPlan"): "Consultar plan",
    ("verGrupo", "crearPlan"): "Crear plan",
    ("verGrupo", "recomendarPlan"): "Recomendar plan IA",
    ("verGrupo", "actualizarGrupo"): "Actualizar",
    ("verGrupo", "invitarGrupo"): "Invitar",
    ("verGrupo", "responderSolicitudGrupo"): "Solicitudes",
    ("verGrupo", "asignarAdministrador"): "+ Admin",
    ("verGrupo", "retirarAdministrador"): "- Admin",
    ("verGrupo", "eliminarGrupo"): "Eliminar",
    ("verCalendario", "abrirInicio"): "Inicio",
    ("verCalendario", "consultarPlan"): "Consultar plan",
    ("consultarPlan", "abrirInicio"): "Inicio",
    ("consultarPlan", "verGrupo"): "Volver al grupo",
    ("consultarPlan", "verCalendario"): "Calendario",
    ("consultarPlan", "consultarActividades"): "Consultar actividades",
    ("consultarPlan", "unirsePlan"): "Unirse",
    ("consultarPlan", "salirsePlan"): "Salirse",
    ("consultarActividades", "consultarPlan"): "Volver al plan",
    ("consultarActividades", "seleccionarActividad"): "Seleccionar",
    ("seleccionarActividad", "consultarActividades"): "Consultar actividades",
    ("seleccionarActividad", "editarActividad"): "Editar",
    ("seleccionarActividad", "desasignarActividad"): "Desasignar",
    ("seleccionarActividad", "eliminarActividad"): "Eliminar",
}

# Botones propios de pantallas de transición (formularios/confirmaciones) que vuelven o avanzan
ACTION_BUTTONS = {
    "registrarUsuario": [
        ("Confirmar registro (y calibrar gustos opcionalmente)", "caracterizarUsuario"),
        ("Iniciar sesión", "iniciarSesion"),
        ("Cancelar", "iniciarSesion"),
    ],
    "caracterizarUsuario": [
        ("Guardar caracterización", "abrirPerfil"),
        ("Omitir y volver a acceso", "iniciarSesion"),
    ],
    "actualizarPerfil": [
        ("Guardar cambios", "abrirPerfil"),
        ("Cancelar", "abrirPerfil"),
    ],
    "resetearIntereses": [
        ("Confirmar y recalibrar (caracterizarUsuario())", "caracterizarUsuario"),
        ("Cancelar", "abrirPerfil"),
    ],
    "eliminarPerfil": [
        ("Confirmar eliminación", "cerrarSesion"),
        ("Cancelar / Volver al perfil", "abrirPerfil"),
    ],
    "cerrarSesion": [
        ("Acceder de nuevo", "iniciarSesion"),
    ],
    "crearGrupo": [
        ("Crear grupo", "verGrupo"),
        ("Cancelar", "verGrupos"),
    ],
    "unirseGrupo": [
        ("Unirme al grupo", "verGrupo"),
        ("Cancelar", "verGrupos"),
    ],
    "solicitarUnirseGrupo": [
        ("Enviar solicitud", "verGrupos"),
        ("Cancelar", "verGrupos"),
    ],
    "salirGrupo": [
        ("Confirmar salida", "verGrupos"),
        ("Cancelar / Volver al grupo", "verGrupo"),
    ],
    "actualizarGrupo": [
        ("Guardar cambios", "verGrupo"),
        ("Cancelar", "verGrupo"),
    ],
    "invitarGrupo": [
        ("Enviar invitación / Cerrar", "verGrupo"),
    ],
    "responderSolicitudGrupo": [
        ("Aceptar / Rechazar y volver al grupo", "verGrupo"),
    ],
    "asignarAdministrador": [
        ("Designar administrador y volver", "verGrupo"),
        ("Cancelar", "verGrupo"),
    ],
    "retirarAdministrador": [
        ("Retirar administrador y volver", "verGrupo"),
        ("Cancelar", "verGrupo"),
    ],
    "eliminarGrupo": [
        ("Confirmar eliminación", "verGrupos"),
        ("Cancelar", "verGrupo"),
    ],
    "actualizarCalendario": [
        ("Guardar disponibilidad", "verCalendario"),
        ("Cancelar", "verCalendario"),
    ],
    "crearPlan": [
        ("Publicar plan", "consultarPlan"),
        ("Cancelar", "verGrupo"),
    ],
    "unirsePlan": [
        ("Unirme a esta quedada", "consultarPlan"),
        ("Ver calendario", "verCalendario"),
        ("Volver al grupo", "verGrupo"),
    ],
    "salirsePlan": [
        ("Confirmar baja", "consultarPlan"),
        ("Cancelar", "consultarPlan"),
    ],
    "confirmarAsistencia": [
        ("Confirmar mi asistencia definitiva", "consultarPlan"),
    ],
    "indicarPreferenciaPlan": [
        ("Guardar preferencia", "consultarPlan"),
        ("Cancelar", "consultarPlan"),
    ],
    "valorarPlan": [
        ("Guardar valoración", "consultarPlan"),
        ("Consultar actividades para valorarlas (RN-10)", "consultarActividades"),
        ("Cancelar", "consultarPlan"),
    ],
    "editarPlan": [
        ("Guardar cambios", "consultarPlan"),
        ("Cancelar", "consultarPlan"),
    ],
    "designarPromotor": [
        ("Designar promotor", "consultarPlan"),
        ("Cancelar", "consultarPlan"),
    ],
    "eliminarPlan": [
        ("Confirmar eliminación", "verGrupo"),
        ("Cancelar", "consultarPlan"),
    ],
    "recomendarPlan": [
        ("Abrir plan recomendado", "consultarPlan"),
        ("Confirmar plan recomendado", "confirmarPlan"),
        ("Volver al grupo", "verGrupo"),
    ],
    "confirmarPlan": [
        ("Confirmar plan", "consultarPlan"),
        ("Volver al plan", "consultarPlan"),
    ],
    "cancelarPlan": [
        ("Pasar a SIN PLANIFICAR", "consultarPlan"),
        ("Volver atrás", "consultarPlan"),
    ],
    "posponerPlan": [
        ("Confirmar posposición", "consultarPlan"),
        ("Cancelar", "consultarPlan"),
    ],
    "crearActividad": [
        ("Crear actividad", "seleccionarActividad"),
        ("Cancelar", "consultarActividades"),
    ],
    "editarActividad": [
        ("Guardar cambios", "seleccionarActividad"),
        ("Cancelar", "seleccionarActividad"),
    ],
    "eliminarActividad": [
        ("Confirmar eliminación (volver a listado)", "consultarActividades"),
        ("Volver al plan", "consultarPlan"),
        ("Cancelar", "seleccionarActividad"),
    ],
    "asignarActividad": [
        ("Confirmar asignación", "seleccionarActividad"),
        ("Cancelar", "consultarActividades"),
    ],
    "desasignarActividad": [
        ("Devolver a PROPUESTA", "seleccionarActividad"),
        ("Cancelar", "consultarActividades"),
    ],
    "valorarActividad": [
        ("Guardar valoración", "seleccionarActividad"),
        ("Cancelar", "seleccionarActividad"),
    ],
    "recomendarActividad": [
        ("Añadir al plan", "seleccionarActividad"),
        ("Cancelar", "consultarActividades"),
    ],
}

# Restricciones visibles en wireframe compartido donde el actor no tiene permiso sobre ese botón
ROLE_LOCKED_BUTTONS = {
    ("Usuario", "verGrupos"): [("Eliminar", "eliminarGrupo", "solo DuenoGrupo")],
    ("Usuario", "consultarActividades"): [
        ("Crear actividad (Promotor)", "crearActividad", "solo Promotor"),
        ("Recomendar actividad IA (Promotor)", "recomendarActividad", "solo Promotor"),
    ],
    ("Usuario", "seleccionarActividad"): [
        ("Editar (Promotor)", "editarActividad", "solo Promotor"),
        ("Desasignar (Promotor)", "desasignarActividad", "solo Promotor"),
        ("Eliminar (Promotor)", "eliminarActividad", "solo Promotor"),
    ],
    ("DuenoGrupo", "consultarActividades"): [
        ("Crear actividad (Promotor)", "crearActividad", "solo Promotor"),
        ("Recomendar actividad IA (Promotor)", "recomendarActividad", "solo Promotor"),
    ],
    ("DuenoGrupo", "seleccionarActividad"): [
        ("Editar (Promotor)", "editarActividad", "solo Promotor"),
        ("Desasignar (Promotor)", "desasignarActividad", "solo Promotor"),
        ("Eliminar (Promotor)", "eliminarActividad", "solo Promotor"),
    ],
    ("Promotor", "verGrupos"): [("Eliminar", "eliminarGrupo", "solo DuenoGrupo")],
}


def get_label(owner_cu, dst_cu):
    if (owner_cu, dst_cu) in CONTEXTUAL_LABELS:
        return CONTEXTUAL_LABELS[(owner_cu, dst_cu)]
    return LABELS.get(dst_cu, dst_cu)


def find_wireframes(actor, cu):
    svg_folder = SVG_DIR / cu
    if not svg_folder.exists():
        return []
    svgs = sorted(svg_folder.glob("wireframe*.svg"), key=lambda s: (s.name != "wireframe.svg", s.name))
    allowed = ACTOR_SVG_FILTER.get((actor, cu))
    if allowed:
        filtered = [s for s in svgs if s.name in allowed]
        if filtered:
            svgs = filtered
    result = []
    for svg in svgs:
        rel = f"../../../../{svg.relative_to(REPO).as_posix()}"
        lbl = WIREFRAME_LABELS.get(svg.name, svg.stem.replace("wireframe-", "").replace("-", " ").capitalize())
        result.append((rel, lbl))
    return result


def parse_diagram(path):
    text = path.read_text(encoding="utf-8")
    transitions = []
    for line in text.splitlines():
        m = re.match(r"\s*(\w+)\s*-->\s*(\w+)\s*:\s*(.+)$", line)
        if m:
            src, dst, rest = m.group(1), m.group(2), m.group(3).replace("\\n", " ")
            for cu in re.findall(r"(\w+)\(\)", rest):
                transitions.append((src, dst, cu))
    return transitions


def write_page(path, content):
    if path.exists():
        existing = path.read_text(encoding="utf-8")
        if OVERRIDE_MARKER in existing:
            print(f"  [SKIP] {path.name} (override manual)")
            return False
    path.write_text(content, encoding="utf-8", newline="\n")
    return True


def render_page(actor, actor_title, cu, outgoing, cus_in_actor, is_action_page=False):
    wireframes = find_wireframes(actor, cu)
    lines = [
        '<div align="right">',
        "",
        f'<sub>[Inicio](../../../../README.md) · [Estructura](../../../../ESTRUCTURA.md) · [RUP](../../../README.md) [ [Modelo del dominio](../../../00-modelo-del-dominio/README.md) · [Actores y casos de uso](../../01-actores-casos-uso/README.md) · [Priorización](../../02-priorizar-casos-uso/README.md) · [Detalle](../../03-detalle-casos-uso/README.md) · [Prototipo navegable](../README.md) [ [**{actor_title}**](iniciarSesion.md) · `{cu}()` ([Ficha](../../03-detalle-casos-uso/{cu}/README.md)) ] ] · [Documentación](../../../../docs/README.md)</sub>',
        "",
        "</div>",
        "",
        f"# {actor_title} · `{cu}()`",
        "",
        '<div align="center">',
        "",
    ]

    if not wireframes:
        lines.append(f"*Pendiente de wireframe: `{cu}()`*")
    elif len(wireframes) == 1:
        svg_path, _ = wireframes[0]
        lines.append(f"![Wireframe de `{cu}()`]({svg_path})")
    else:
        header = "| " + " | ".join(f"**{lbl}**" for _, lbl in wireframes) + " |"
        sep = "|" + "|".join([":-:" for _ in wireframes]) + "|"
        row = "| " + " | ".join(f"![{lbl}]({svg_path})" for svg_path, lbl in wireframes) + " |"
        lines.extend([header, sep, row])

    lines.extend(["", "| Botón / acción | Caso de uso |", "|-|-|"])

    rows = []
    seen = set()

    if cu == "iniciarSesion":
        rows.append(f"| [**Acceder al planificador**](abrirInicio.md) | <sub>`iniciarSesion()` → `abrirInicio()`</sub> |")
        if actor == "Usuario":
            rows.append("| [**Crear cuenta**](registrarUsuario.md) | <sub>`registrarUsuario()` (`UsuarioNoRegistrado`)</sub> |")
    elif is_action_page and cu in ACTION_BUTTONS:
        for btn_label, dst_cu in ACTION_BUTTONS[cu]:
            if dst_cu in cus_in_actor or dst_cu in ("registrarUsuario", "caracterizarUsuario", "iniciarSesion", "cerrarSesion"):
                rows.append(f"| [**{btn_label}**]({dst_cu}.md) | <sub>`{dst_cu}()`</sub> |")
    else:
        for dst, cu_out in outgoing:
            if cu_out == cu or cu_out in seen:
                continue
            seen.add(cu_out)
            lbl = get_label(cu, cu_out)
            if cu_out == "cerrarSesion":
                rows.append(f"| [**{lbl}**](cerrarSesion.md) | <sub>`cerrarSesion()` → vuelve a `SESION_CERRADA`</sub> |")
            elif dst == "SESION_CERRADA":
                rows.append(f"| [**{lbl}**]({cu_out}.md) | <sub>`{cu_out}()` → confirma y sale a `SESION_CERRADA`</sub> |")
            elif cu_out in cus_in_actor:
                rows.append(f"| [**{lbl}**]({cu_out}.md) | <sub>`{cu_out}()`</sub> |")
        # Mostrar restricciones visibles por rol si aplica
        for btn_lbl, locked_cu, note in ROLE_LOCKED_BUTTONS.get((actor, cu), []):
            rows.append(f"| **{btn_lbl}** | <sub>`{locked_cu}()` ({note} — sin permiso)</sub> |")

    if not rows:
        rows.append("| [**Volver al inicio**](abrirInicio.md) | <sub>`abrirInicio()`</sub> |")

    lines.extend(rows)
    lines.extend(["", "</div>", ""])
    return "\n".join(lines)


def generate_for_actor(actor):
    diagram_path = DIAGRAMS_DIR / f"diagramaContexto{actor}.puml"
    if not diagram_path.exists():
        sys.exit(f"Diagrama no encontrado: {diagram_path}")

    actor_lower = actor[0].lower() + actor[1:]
    actor_title = ACTOR_TITLES.get(actor, actor)
    out_dir = OUT_BASE / actor_lower
    out_dir.mkdir(parents=True, exist_ok=True)

    # Limpiar páginas obsoletas previas salvo overrides
    for old_md in out_dir.glob("*.md"):
        if OVERRIDE_MARKER not in old_md.read_text(encoding="utf-8"):
            old_md.unlink()

    transitions = parse_diagram(diagram_path)
    state_outgoing = {}
    cu_to_dst = {}
    for src, dst, cu in transitions:
        state_outgoing.setdefault(src, []).append((dst, cu))
        if cu not in cu_to_dst:
            cu_to_dst[cu] = dst
        elif src != dst and cu_to_dst[cu] == src:
            cu_to_dst[cu] = dst

    cus_in_actor = {cu for _, _, cu in transitions}
    canonical_cus = set(CANONICAL_CU.values())

    # Páginas extra de flujo pre-sesión / subcaso incluidas en navegación desde login y perfil
    extra_cus = {"registrarUsuario", "caracterizarUsuario"}
    all_pages_cus = sorted((cus_in_actor | (extra_cus if actor == "Usuario" else {"caracterizarUsuario"})))

    count = 0
    for cu in all_pages_cus:
        is_hub = cu in canonical_cus
        state_dst = cu_to_dst.get(cu, "SESION_INICIADA")
        outgoing = state_outgoing.get(state_dst, [])
        content = render_page(actor, actor_title, cu, outgoing, cus_in_actor, is_action_page=not is_hub)
        if write_page(out_dir / f"{cu}.md", content):
            count += 1

    print(f"[{actor}] {count} páginas generadas en {out_dir.relative_to(REPO)}")
    return count


def main():
    arg = sys.argv[1] if len(sys.argv) > 1 else "all"
    actors = ["Usuario", "DuenoGrupo", "Promotor"] if arg == "all" else [arg]
    total = 0
    for a in actors:
        total += generate_for_actor(a)
    print(f"Total: {total} páginas navegables generadas.")


if __name__ == "__main__":
    main()
