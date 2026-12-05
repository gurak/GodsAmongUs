#requires -Version 5.1
[CmdletBinding()]
param(
    [ValidateNotNullOrEmpty()]
    [string] $Root
)

if (!$PSBoundParameters.ContainsKey('Root')) {
    $Root = Split-Path -Parent $PSScriptRoot
}

try {
    $plan = Get-Content -LiteralPath (Join-Path $Root 'task_plan.md') -Encoding UTF8 -ErrorAction Stop
    $progress = Get-Content -LiteralPath (Join-Path $Root 'progress.md') -Encoding UTF8 -ErrorAction Stop
}
catch {
    Write-Error "No se pudo leer el plan o el progreso. $($_.Exception.Message)" -ErrorAction Continue
    exit 1
}

$errors = [System.Collections.Generic.List[string]]::new()
$phaseNumber = '[1-9][0-9]*'
$taskId = "F($phaseNumber)\.[1-9][0-9]*"
$headings = @{
    '## Current Phase' = $null
    '## Next Step' = $null
    '## Bloqueos activos' = $null
}
$phases = @{}
$tasks = @{}
$heading = $null
$phase = $null

foreach ($rawLine in $plan) {
    $line = $rawLine.TrimEnd()
    if ($line -cmatch '^#{1,3}\s+') {
        $heading = $null
        $phase = $null
        if ($headings.ContainsKey($line)) {
            if ($null -ne $headings[$line]) {
                $errors.Add("Encabezado duplicado en task_plan.md - $line")
            }
            $heading = $line
            $headings[$heading] = [System.Collections.Generic.List[string]]::new()
        }
        elseif ($line -cmatch "^### Phase ($phaseNumber): \S.*$") {
            $number = $Matches[1]
            if ($phases.ContainsKey($number)) {
                $errors.Add("Phase $number aparece mas de una vez.")
                continue
            }
            $phase = [pscustomobject]@{ Number = $number; Status = ''; TaskCount = 0; DoneCount = 0 }
            $phases[$number] = $phase
        }
        elseif ($line -cmatch '^### Phase(?:\s|$)') {
            $errors.Add("Encabezado de fase invalido - $line")
        }
        continue
    }

    if ($heading -and $line) {
        $headings[$heading].Add($line.Trim())
    }
    elseif ($phase -and $line -cmatch '^- \*\*Status:\*\*') {
        if ($phase.Status -or $line -cnotmatch '^- \*\*Status:\*\* (pending|in_progress|complete)$') {
            $errors.Add("Phase $($phase.Number) necesita exactamente un estado valido - $line")
        }
        else {
            $phase.Status = $Matches[1]
        }
    }
    elseif ($phase -and $line -cmatch '^- \[') {
        if ($line -cnotmatch "^- \[([ x])\] ($taskId) \S.*$") {
            $errors.Add("Tarea invalida en Phase $($phase.Number) - $line")
            continue
        }
        $id = $Matches[2]
        $checked = $Matches[1] -eq 'x'
        if ($Matches[3] -ne $phase.Number) {
            $errors.Add("El identificador $id no corresponde a Phase $($phase.Number).")
        }
        if ($tasks.ContainsKey($id)) {
            $errors.Add("Identificador de tarea duplicado - $id")
            continue
        }
        $tasks[$id] = [pscustomobject]@{ Phase = $phase.Number; Checked = $checked }
        $phase.TaskCount++
        if ($checked) { $phase.DoneCount++ }
    }
}

$current = $headings['## Current Phase'] -join [Environment]::NewLine
$next = $headings['## Next Step'] -join [Environment]::NewLine
$blockers = $headings['## Bloqueos activos']
$active = @($phases.Values | Where-Object Status -eq 'in_progress')
$phaseOrder = @($phases.Values | Sort-Object { $_.Number.Length }, Number)
if (!$phaseOrder.Count) { $errors.Add('task_plan.md necesita al menos una fase.') }
if ($active.Count -eq 1) {
    $activeNumber = $active[0].Number
    if ($current -cne "Phase $activeNumber") {
        $errors.Add("Current Phase debe indicar Phase $activeNumber.")
    }
    if ($next -cnotmatch "^($taskId) - \S.*$") {
        $errors.Add('Next Step debe indicar un ID de tarea y una accion concreta.')
    }
    else {
        $nextId = $Matches[1]
        if (!$tasks.ContainsKey($nextId) -or $tasks[$nextId].Checked -or $tasks[$nextId].Phase -ne $activeNumber) {
            $errors.Add("Next Step debe indicar una tarea abierta de Phase $activeNumber - $nextId")
        }
    }
}
elseif ($active.Count -gt 1 -or @($phaseOrder | Where-Object Status -ne 'complete').Count) {
    $errors.Add('Debe existir exactamente una fase in_progress mientras queden fases por completar.')
}
elseif ($current -cne 'Finalizado' -or $next -cne 'Finalizado') {
    $errors.Add('Current Phase y Next Step deben indicar Finalizado cuando todas las fases esten completas.')
}

$expectedStatus = 'complete'
foreach ($item in $phaseOrder) {
    if (!$item.Status) { $errors.Add("Falta el estado de Phase $($item.Number).") }
    if (!$item.TaskCount) { $errors.Add("Phase $($item.Number) necesita al menos una tarea.") }
    if ($item.Status -eq 'complete' -and $item.DoneCount -ne $item.TaskCount) {
        $errors.Add("Phase $($item.Number) figura completa y tiene tareas abiertas.")
    }
    if ($active.Count -eq 1) {
        if ($item.Number -eq $activeNumber) {
            $expectedStatus = 'pending'
        }
        elseif ($item.Status -ne $expectedStatus) {
            $errors.Add("Phase $($item.Number) debe tener el estado $expectedStatus.")
        }
    }
}

if (!$blockers) {
    $errors.Add('Bloqueos activos debe indicar Ninguno. o incluir los bloqueos.')
}
elseif ($blockers.Count -ne 1 -or $blockers[0] -cne 'Ninguno.') {
    $blockedIds = @{}
    foreach ($line in $blockers) {
        if ($line -cnotmatch "^- ($taskId) - \S.*$") {
            $errors.Add("Bloqueo invalido - $line")
            continue
        }
        $id = $Matches[1]
        if ($blockedIds.ContainsKey($id)) { $errors.Add("Bloqueo duplicado - $id") }
        $blockedIds[$id] = $true
        if ($active.Count -ne 1 -or !$tasks.ContainsKey($id) -or $tasks[$id].Checked -or $tasks[$id].Phase -ne $activeNumber) {
            $errors.Add("El bloqueo debe referirse a una tarea abierta de la fase activa - $id")
        }
    }
}

$testResults = @{}
$judgeResults = @{}
$latestTest = $null
foreach ($line in $progress) {
    if ($line -cnotmatch "^-\s+($taskId)\s*\|\s*(PRUEBA|JUEZ)\b") { continue }
    $id = $Matches[1]
    if (!$tasks.ContainsKey($id)) {
        $errors.Add("Registro de $($Matches[3]) en progress.md para una tarea que no existe en task_plan.md - $id")
        continue
    }

    if ($line -cmatch "^- ($taskId) \| PRUEBA \| (PASS|FAIL|NOT_RUN) \| (\S.*)$") {
        $testResults[$id] = $Matches[3]
        if ($Matches[3] -ne 'NOT_RUN') { $latestTest = $line.Substring(2) }
    }
    elseif ($line -cmatch "^- ($taskId) \| JUEZ \| (APROBADO|CAMBIOS REQUERIDOS|BLOQUEADO) \| (\S.*)$") {
        $judgeResults[$id] = $Matches[3]
    }
    else {
        $errors.Add("Registro de evidencia invalido en progress.md - $line")
    }
}

foreach ($id in ($tasks.Keys | Sort-Object)) {
    if ($tasks[$id].Checked) {
        if ($testResults[$id] -ne 'PASS') { $errors.Add("$id esta marcada como hecha y necesita una ultima PRUEBA con PASS.") }
        if ($judgeResults[$id] -ne 'APROBADO') { $errors.Add("$id esta marcada como hecha y necesita un ultimo JUEZ con APROBADO.") }
    }
}

if ($errors.Count) {
    foreach ($issue in $errors) { Write-Error $issue -ErrorAction Continue }
    exit 1
}

Write-Output "Fase actual - $current"
Write-Output "Siguiente paso - $next"
Write-Output 'Bloqueos activos'
$blockers | Write-Output
if ($latestTest) {
    Write-Output "Ultima prueba ejecutada - $latestTest"
}
else {
    Write-Output 'Ultima prueba ejecutada - Ninguna.'
}
foreach ($item in $phaseOrder) {
    Write-Output ("Phase {0} [{1}] - {2}/{3} tareas cerradas." -f $item.Number, $item.Status, $item.DoneCount, $item.TaskCount)
}
exit 0
