param(
    [string]$Actor = "all"
)

$Repo = (Resolve-Path (Join-Path $PSScriptRoot "..\..")).Path
$DiagramsDir = Join-Path $Repo "RUP\01-requisitos\01-actores-casos-uso"
$SvgDir = Join-Path $Repo "images\RUP\01-requisitos\03-detalle-casos-uso"
$OutBase = Join-Path $Repo "RUP\01-requisitos\04-prototipo-navegable"
$OverrideMarker = "<!-- MANUAL OVERRIDE: el script no sobreescribe este fichero -->"

$CanonicalCu = @{
    "SESION_CERRADA"      = "iniciarSesion"
    "SESION_INICIADA"     = "abrirInicio"
    "PERFIL_ABIERTO"      = "abrirPerfil"
    "GRUPOS_ABIERTO"      = "verGrupos"
    "GRUPO_ABIERTO"       = "verGrupo"
    "CALENDARIO_ABIERTO"  = "verCalendario"
    "PLAN_ABIERTO"        = "consultarPlan"
    "ACTIVIDADES_ABIERTO" = "consultarActividades"
    "ACTIVIDAD_ABIERTO"   = "seleccionarActividad"
}

$ActorTitles = @{
    "Usuario"    = "Usuario"
    "DuenoGrupo" = "Dueño de grupo"
    "Promotor"   = "Promotor"
}

$Labels = @{
    "registrarUsuario"        = "Crear cuenta"
    "caracterizarUsuario"     = "Calibrar gustos iniciales"
    "iniciarSesion"           = "Acceder al planificador"
    "cerrarSesion"            = "Cerrar sesión"
    "abrirInicio"             = "Inicio"
    "abrirPerfil"             = "Perfil"
    "actualizarPerfil"        = "Actualizar perfil"
    "resetearIntereses"       = "Resetear intereses"
    "eliminarPerfil"          = "Eliminar perfil"
    "verGrupos"               = "Grupos"
    "crearGrupo"              = "Crear grupo"
    "verGrupo"                = "Ver grupo"
    "unirseGrupo"             = "Unirse por código"
    "solicitarUnirseGrupo"    = "Solicitar unirse"
    "salirGrupo"              = "Salir del grupo"
    "actualizarGrupo"         = "Actualizar grupo"
    "invitarGrupo"            = "Invitar al grupo"
    "responderSolicitudGrupo" = "Solicitudes pendientes"
    "eliminarGrupo"           = "Eliminar grupo"
    "asignarAdministrador"    = "Asignar administrador"
    "retirarAdministrador"    = "Retirar administrador"
    "verCalendario"           = "Calendario"
    "actualizarCalendario"    = "Actualizar disponibilidad"
    "crearPlan"               = "Crear plan"
    "consultarPlan"           = "Consultar plan"
    "unirsePlan"              = "Unirse al plan"
    "salirsePlan"             = "Salirse del plan"
    "confirmarAsistencia"     = "Confirmar asistencia"
    "indicarPreferenciaPlan"  = "Indicar preferencia"
    "valorarPlan"             = "Valorar plan"
    "editarPlan"              = "Editar plan"
    "designarPromotor"        = "Designar promotor"
    "eliminarPlan"            = "Eliminar plan"
    "recomendarPlan"          = "Recomendar plan IA"
    "confirmarPlan"           = "Confirmar plan"
    "cancelarPlan"            = "Cancelar plan"
    "posponerPlan"            = "Posponer plan"
    "consultarActividades"    = "Consultar actividades"
    "seleccionarActividad"    = "Seleccionar actividad"
    "valorarActividad"        = "Valorar actividad"
    "crearActividad"          = "Crear actividad"
    "editarActividad"         = "Editar actividad"
    "eliminarActividad"       = "Eliminar actividad"
    "asignarActividad"        = "Asignar actividad"
    "desasignarActividad"     = "Desasignar actividad"
    "recomendarActividad"     = "Recomendar actividad IA"
}

$WireframeLabels = @{
    "wireframe.svg"                        = "Vista principal"
    "wireframe-error.svg"                  = "Error de validación"
    "wireframe-bloqueada.svg"              = "Bloqueado"
    "wireframe-dueno.svg"                  = "Vista Dueño de grupo"
    "wireframe-promotor.svg"               = "Vista Promotor"
    "wireframe-sin-compatibilidad.svg"     = "Sin fechas compatibles"
}

$ActorSvgFilter = @{
    "Usuario|verGrupo"         = @("wireframe.svg")
    "DuenoGrupo|verGrupo"      = @("wireframe-dueno.svg")
    "Promotor|verGrupo"        = @("wireframe.svg")
    "Usuario|consultarPlan"    = @("wireframe.svg")
    "DuenoGrupo|consultarPlan" = @("wireframe.svg")
    "Promotor|consultarPlan"   = @("wireframe.svg", "wireframe-promotor.svg")
}

$ContextualLabels = @{
    "abrirInicio|abrirPerfil"                  = "Perfil"
    "abrirInicio|verGrupos"                    = "Grupos"
    "abrirInicio|verGrupo"                     = "Ver grupo"
    "abrirInicio|verCalendario"                = "Calendario"
    "abrirInicio|consultarPlan"                = "Consultar plan"
    "abrirInicio|cerrarSesion"                 = "Cerrar sesión"
    "abrirPerfil|abrirInicio"                  = "Inicio"
    "verGrupos|abrirInicio"                    = "Inicio"
    "verGrupos|eliminarGrupo"                  = "Eliminar"
    "verGrupo|abrirInicio"                     = "Inicio"
    "verGrupo|verGrupos"                       = "Ver grupos"
    "verGrupo|consultarPlan"                   = "Consultar plan"
    "verGrupo|crearPlan"                       = "Crear plan"
    "verGrupo|recomendarPlan"                  = "Recomendar plan IA"
    "verGrupo|actualizarGrupo"                 = "Actualizar"
    "verGrupo|invitarGrupo"                    = "Invitar"
    "verGrupo|responderSolicitudGrupo"         = "Solicitudes"
    "verGrupo|asignarAdministrador"            = "+ Admin"
    "verGrupo|retirarAdministrador"            = "- Admin"
    "verGrupo|eliminarGrupo"                   = "Eliminar"
    "verCalendario|abrirInicio"                = "Inicio"
    "verCalendario|consultarPlan"              = "Consultar plan"
    "consultarPlan|abrirInicio"                = "Inicio"
    "consultarPlan|verGrupo"                   = "Volver al grupo"
    "consultarPlan|verCalendario"              = "Calendario"
    "consultarPlan|consultarActividades"       = "Consultar actividades"
    "consultarPlan|unirsePlan"                 = "Unirse"
    "consultarPlan|salirsePlan"                = "Salirse"
    "consultarActividades|consultarPlan"       = "Volver al plan"
    "consultarActividades|seleccionarActividad"= "Seleccionar"
    "seleccionarActividad|consultarActividades"= "Consultar actividades"
    "seleccionarActividad|editarActividad"     = "Editar"
    "seleccionarActividad|desasignarActividad" = "Desasignar"
    "seleccionarActividad|eliminarActividad"   = "Eliminar"
}

$ActionButtons = @{
    "registrarUsuario" = @(
        @("Confirmar registro (y calibrar gustos opcionalmente)", "caracterizarUsuario"),
        @("Iniciar sesión", "iniciarSesion"),
        @("Cancelar", "iniciarSesion")
    )
    "caracterizarUsuario" = @(
        @("Guardar caracterización", "abrirPerfil"),
        @("Omitir y volver a acceso", "iniciarSesion")
    )
    "actualizarPerfil" = @(
        @("Guardar cambios", "abrirPerfil"),
        @("Cancelar", "abrirPerfil")
    )
    "resetearIntereses" = @(
        @("Confirmar y recalibrar (caracterizarUsuario())", "caracterizarUsuario"),
        @("Cancelar", "abrirPerfil")
    )
    "eliminarPerfil" = @(
        @("Confirmar eliminación", "cerrarSesion"),
        @("Cancelar / Volver al perfil", "abrirPerfil")
    )
    "cerrarSesion" = @(
        @("Acceder de nuevo", "iniciarSesion")
    )
    "crearGrupo" = @(
        @("Crear grupo", "verGrupo"),
        @("Cancelar", "verGrupos")
    )
    "unirseGrupo" = @(
        @("Unirme al grupo", "verGrupo"),
        @("Cancelar", "verGrupos")
    )
    "solicitarUnirseGrupo" = @(
        @("Enviar solicitud", "verGrupos"),
        @("Cancelar", "verGrupos")
    )
    "salirGrupo" = @(
        @("Confirmar salida", "verGrupos"),
        @("Cancelar / Volver al grupo", "verGrupo")
    )
    "actualizarGrupo" = @(
        @("Guardar cambios", "verGrupo"),
        @("Cancelar", "verGrupo")
    )
    "invitarGrupo" = @(
        @("Enviar invitación / Cerrar", "verGrupo")
    )
    "responderSolicitudGrupo" = @(
        @("Aceptar / Rechazar y volver al grupo", "verGrupo")
    )
    "asignarAdministrador" = @(
        @("Designar administrador y volver", "verGrupo"),
        @("Cancelar", "verGrupo")
    )
    "retirarAdministrador" = @(
        @("Retirar administrador y volver", "verGrupo"),
        @("Cancelar", "verGrupo")
    )
    "eliminarGrupo" = @(
        @("Confirmar eliminación", "verGrupos"),
        @("Cancelar", "verGrupo")
    )
    "actualizarCalendario" = @(
        @("Guardar disponibilidad", "verCalendario"),
        @("Cancelar", "verCalendario")
    )
    "crearPlan" = @(
        @("Publicar plan", "consultarPlan"),
        @("Cancelar", "verGrupo")
    )
    "unirsePlan" = @(
        @("Unirme a esta quedada", "consultarPlan"),
        @("Ver calendario", "verCalendario"),
        @("Volver al grupo", "verGrupo")
    )
    "salirsePlan" = @(
        @("Confirmar baja", "consultarPlan"),
        @("Cancelar", "consultarPlan")
    )
    "confirmarAsistencia" = @(
        @("Confirmar mi asistencia definitiva", "consultarPlan")
    )
    "indicarPreferenciaPlan" = @(
        @("Guardar preferencia", "consultarPlan"),
        @("Cancelar", "consultarPlan")
    )
    "valorarPlan" = @(
        @("Guardar valoración", "consultarPlan"),
        @("Consultar actividades para valorarlas (RN-10)", "consultarActividades"),
        @("Cancelar", "consultarPlan")
    )
    "editarPlan" = @(
        @("Guardar cambios", "consultarPlan"),
        @("Cancelar", "consultarPlan")
    )
    "designarPromotor" = @(
        @("Designar promotor", "consultarPlan"),
        @("Cancelar", "consultarPlan")
    )
    "eliminarPlan" = @(
        @("Confirmar eliminación", "verGrupo"),
        @("Cancelar", "consultarPlan")
    )
    "recomendarPlan" = @(
        @("Abrir plan recomendado", "consultarPlan"),
        @("Confirmar plan recomendado", "confirmarPlan"),
        @("Volver al grupo", "verGrupo")
    )
    "confirmarPlan" = @(
        @("Confirmar plan", "consultarPlan"),
        @("Volver al plan", "consultarPlan")
    )
    "cancelarPlan" = @(
        @("Pasar a SIN PLANIFICAR", "consultarPlan"),
        @("Volver atrás", "consultarPlan")
    )
    "posponerPlan" = @(
        @("Confirmar posposición", "consultarPlan"),
        @("Cancelar", "consultarPlan")
    )
    "crearActividad" = @(
        @("Crear actividad", "seleccionarActividad"),
        @("Cancelar", "consultarActividades")
    )
    "editarActividad" = @(
        @("Guardar cambios", "seleccionarActividad"),
        @("Cancelar", "seleccionarActividad")
    )
    "eliminarActividad" = @(
        @("Confirmar eliminación (volver a listado)", "consultarActividades"),
        @("Volver al plan", "consultarPlan"),
        @("Cancelar", "seleccionarActividad")
    )
    "asignarActividad" = @(
        @("Confirmar asignación", "seleccionarActividad"),
        @("Cancelar", "consultarActividades")
    )
    "desasignarActividad" = @(
        @("Devolver a PROPUESTA", "seleccionarActividad"),
        @("Cancelar", "seleccionarActividad")
    )
    "valorarActividad" = @(
        @("Guardar valoración", "seleccionarActividad"),
        @("Cancelar", "seleccionarActividad")
    )
    "recomendarActividad" = @(
        @("Añadir al plan", "seleccionarActividad"),
        @("Cancelar", "consultarActividades")
    )
}

$RoleLockedButtons = @{
    "Usuario|verGrupos"             = @(@("Eliminar", "eliminarGrupo", "solo DuenoGrupo"))
    "Usuario|consultarActividades"  = @(
        @("Crear actividad (Promotor)", "crearActividad", "solo Promotor"),
        @("Recomendar actividad IA (Promotor)", "recomendarActividad", "solo Promotor")
    )
    "Usuario|seleccionarActividad"  = @(
        @("Editar (Promotor)", "editarActividad", "solo Promotor"),
        @("Desasignar (Promotor)", "desasignarActividad", "solo Promotor"),
        @("Eliminar (Promotor)", "eliminarActividad", "solo Promotor")
    )
    "DuenoGrupo|consultarActividades" = @(
        @("Crear actividad (Promotor)", "crearActividad", "solo Promotor"),
        @("Recomendar actividad IA (Promotor)", "recomendarActividad", "solo Promotor")
    )
    "DuenoGrupo|seleccionarActividad" = @(
        @("Editar (Promotor)", "editarActividad", "solo Promotor"),
        @("Desasignar (Promotor)", "desasignarActividad", "solo Promotor"),
        @("Eliminar (Promotor)", "eliminarActividad", "solo Promotor")
    )
    "Promotor|verGrupos"            = @(@("Eliminar", "eliminarGrupo", "solo DuenoGrupo"))
}

function Get-BtnLabel($ownerCu, $dstCu) {
    $key = "$ownerCu|$dstCu"
    if ($ContextualLabels.ContainsKey($key)) { return $ContextualLabels[$key] }
    if ($Labels.ContainsKey($dstCu)) { return $Labels[$dstCu] }
    return $dstCu
}

function Get-Wireframes($actorName, $cu) {
    $folder = Join-Path $SvgDir $cu
    if (-not (Test-Path $folder)) { return @() }
    $svgs = Get-ChildItem -Path $folder -Filter "wireframe*.svg" | Sort-Object @{Expression={$_.Name -ne "wireframe.svg"}}, Name
    $key = "$actorName|$cu"
    if ($ActorSvgFilter.ContainsKey($key)) {
        $allowed = $ActorSvgFilter[$key]
        $filtered = $svgs | Where-Object { $allowed -contains $_.Name }
        if ($filtered) { $svgs = $filtered }
    }
    $res = @()
    foreach ($s in $svgs) {
        $rel = "../../../../images/RUP/01-requisitos/03-detalle-casos-uso/$cu/$($s.Name)"
        $lbl = if ($WireframeLabels.ContainsKey($s.Name)) { $WireframeLabels[$s.Name] } else { ($s.BaseName -replace '^wireframe-', '' -replace '-', ' ') }
        $res += [PSCustomObject]@{ Path = $rel; Label = $lbl }
    }
    return $res
}

function Generate-ForActor($actorName) {
    $diagramPath = Join-Path $DiagramsDir "diagramaContexto$actorName.puml"
    if (-not (Test-Path $diagramPath)) { throw "Diagrama no encontrado: $diagramPath" }

    $actorLower = $actorName.Substring(0,1).ToLower() + $actorName.Substring(1)
    $actorTitle = if ($ActorTitles.ContainsKey($actorName)) { $ActorTitles[$actorName] } else { $actorName }
    $outDir = Join-Path $OutBase $actorLower
    if (-not (Test-Path $outDir)) { New-Item -ItemType Directory -Path $outDir -Force | Out-Null }

    foreach ($old in Get-ChildItem -Path $outDir -Filter "*.md") {
        $txt = Get-Content $old.FullName -Raw -Encoding UTF8
        if ($txt -notmatch [regex]::Escape($OverrideMarker)) {
            Remove-Item $old.FullName -Force
        }
    }

    $rawLines = Get-Content $diagramPath -Encoding UTF8
    $transitions = @()
    $stateOutgoing = @{}
    $cuToDst = @{}
    $cusInActor = New-Object System.Collections.Generic.HashSet[string]

    foreach ($line in $rawLines) {
        if ($line -match '^\s*(\w+)\s*-->\s*(\w+)\s*:\s*(.+)$') {
            $src = $Matches[1]; $dst = $Matches[2]; $rest = $Matches[3] -replace '\\n', ' '
            foreach ($cm in ([regex]::Matches($rest, '(\w+)\(\)'))) {
                $cu = $cm.Groups[1].Value
                $t = [PSCustomObject]@{ Src = $src; Dst = $dst; Cu = $cu }
                $transitions += $t
                if (-not $stateOutgoing.ContainsKey($src)) { $stateOutgoing[$src] = @() }
                $stateOutgoing[$src] += $t
                [void]$cusInActor.Add($cu)
                if (-not $cuToDst.ContainsKey($cu)) {
                    $cuToDst[$cu] = $dst
                } elseif (($src -ne $dst) -and ($cuToDst[$cu] -eq $src)) {
                    $cuToDst[$cu] = $dst
                }
            }
        }
    }

    $canonicalCus = New-Object System.Collections.Generic.HashSet[string]
    foreach ($v in $CanonicalCu.Values) { [void]$canonicalCus.Add($v) }

    $allCus = New-Object System.Collections.Generic.HashSet[string] ($cusInActor)
    [void]$allCus.Add("caracterizarUsuario")
    if ($actorName -eq "Usuario") { [void]$allCus.Add("registrarUsuario") }

    $utf8 = New-Object System.Text.UTF8Encoding($false)
    $count = 0

    foreach ($cu in ($allCus | Sort-Object)) {
        $outPath = Join-Path $outDir "$cu.md"
        if ((Test-Path $outPath) -and ((Get-Content $outPath -Raw -Encoding UTF8) -match [regex]::Escape($OverrideMarker))) {
            Write-Output "  [SKIP] $cu.md (override manual)"
            continue
        }

        $isHub = $canonicalCus.Contains($cu)
        $stateDst = if ($cuToDst.ContainsKey($cu)) { $cuToDst[$cu] } else { "SESION_INICIADA" }
        $outgoing = if ($stateOutgoing.ContainsKey($stateDst)) { $stateOutgoing[$stateDst] } else { @() }
        $wireframes = @(Get-Wireframes $actorName $cu)

        $lines = New-Object System.Collections.Generic.List[string]
        $lines.Add('<div align="right">')
        $lines.Add('')
        $lines.Add("<sub>[Inicio](../../../../README.md) · [Estructura](../../../../ESTRUCTURA.md) · [RUP](../../../README.md) [ [Modelo del dominio](../../../00-modelo-del-dominio/README.md) · [Actores y casos de uso](../../01-actores-casos-uso/README.md) · [Priorización](../../02-priorizar-casos-uso/README.md) · [Detalle](../../03-detalle-casos-uso/README.md) · [Prototipo navegable](../README.md) [ [**$actorTitle**](iniciarSesion.md) · ``$cu()`` ([Ficha](../../03-detalle-casos-uso/$cu/README.md)) ] ] · [Documentación](../../../../docs/README.md)</sub>")
        $lines.Add('')
        $lines.Add('</div>')
        $lines.Add('')
        $lines.Add("# $actorTitle · ``$cu()``")
        $lines.Add('')
        $lines.Add('<div align="center">')
        $lines.Add('')

        if ($wireframes.Count -eq 1) {
            $lines.Add("![Wireframe de ``$cu()``]($($wireframes[0].Path))")
        } elseif ($wireframes.Count -gt 1) {
            $hdr = "| " + (($wireframes | ForEach-Object { "**$($_.Label)**" }) -join " | ") + " |"
            $sep = "|" + (($wireframes | ForEach-Object { ":-:" }) -join "|") + "|"
            $row = "| " + (($wireframes | ForEach-Object { "![$($_.Label)]($($_.Path))" }) -join " | ") + " |"
            $lines.Add($hdr); $lines.Add($sep); $lines.Add($row)
        } else {
            $lines.Add("*Pendiente de wireframe: ``$cu()``*")
        }

        $lines.Add('')
        $lines.Add('| Botón / acción | Caso de uso |')
        $lines.Add('|-|-|')

        $seen = New-Object System.Collections.Generic.HashSet[string]
        $rowsAdded = 0

        if ($cu -eq "iniciarSesion") {
            $lines.Add('| [**Acceder al planificador**](abrirInicio.md) | <sub>`iniciarSesion()` → `abrirInicio()`</sub> |')
            $rowsAdded++
            if ($actorName -eq "Usuario") {
                $lines.Add('| [**Crear cuenta**](registrarUsuario.md) | <sub>`registrarUsuario()` (`UsuarioNoRegistrado`)</sub> |')
                $rowsAdded++
            }
        } elseif ((-not $isHub) -and $ActionButtons.ContainsKey($cu)) {
            foreach ($pair in $ActionButtons[$cu]) {
                $btnLbl = $pair[0]; $dstCu = $pair[1]
                if ($cusInActor.Contains($dstCu) -or @("registrarUsuario","caracterizarUsuario","iniciarSesion","cerrarSesion") -contains $dstCu) {
                    $lines.Add("| [**$btnLbl**]($dstCu.md) | <sub>``$dstCu()``</sub> |")
                    $rowsAdded++
                }
            }
        } else {
            foreach ($tr in $outgoing) {
                $cuOut = $tr.Cu
                if ($cuOut -eq $cu -or $seen.Contains($cuOut)) { continue }
                [void]$seen.Add($cuOut)
                $lbl = Get-BtnLabel $cu $cuOut
                if ($cuOut -eq "cerrarSesion") {
                    $lines.Add("| [**$lbl**](cerrarSesion.md) | <sub>``cerrarSesion()`` → vuelve a ``SESION_CERRADA``</sub> |")
                } elseif ($tr.Dst -eq "SESION_CERRADA") {
                    $lines.Add("| [**$lbl**]($cuOut.md) | <sub>``$cuOut()`` → confirma y sale a ``SESION_CERRADA``</sub> |")
                } elseif ($cusInActor.Contains($cuOut)) {
                    $lines.Add("| [**$lbl**]($cuOut.md) | <sub>``$cuOut()``</sub> |")
                }
                $rowsAdded++
            }
            $lockKey = "$actorName|$cu"
            if ($RoleLockedButtons.ContainsKey($lockKey)) {
                foreach ($lk in $RoleLockedButtons[$lockKey]) {
                    $lines.Add("| **$($lk[0])** | <sub>``$($lk[1])()`` ($($lk[2]) — sin permiso)</sub> |")
                    $rowsAdded++
                }
            }
        }

        if ($rowsAdded -eq 0) {
            $lines.Add('| [**Volver al inicio**](abrirInicio.md) | <sub>`abrirInicio()`</sub> |')
        }

        $lines.Add('')
        $lines.Add('</div>')

        [System.IO.File]::WriteAllText($outPath, (($lines -join "`n") + "`n"), $utf8)
        $count++
    }

    Write-Host "[$actorName] $count páginas generadas en $($outDir.Substring($Repo.Length + 1))"
    return $count
}

$targets = if ($Actor -eq "all") { @("Usuario", "DuenoGrupo", "Promotor") } else { @($Actor) }
$total = 0
foreach ($a in $targets) { $total += [int](Generate-ForActor $a) }
Write-Host "Total: $total páginas navegables generadas."
