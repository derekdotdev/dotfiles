#requires -Version 7.0
$ErrorActionPreference = 'Stop'
$deploy = Join-Path $PSScriptRoot 'deploy-windows.ps1'
$fixture = Join-Path ([IO.Path]::GetTempPath()) ('devex-deploy-' + [guid]::NewGuid())
try {
    $preview = @(& $deploy -StagingRoot $fixture)
    if ($preview.Count -ne 2 -or @($preview | Where-Object Action -ne 'Create').Count) { throw 'Unexpected preview.' }
    if (Test-Path -LiteralPath $fixture) { throw 'Preview wrote to disk.' }

    & $deploy -StagingRoot $fixture -Apply -WhatIf | Out-Null
    if (Test-Path -LiteralPath $fixture) { throw 'WhatIf wrote to disk.' }

    $created = @(& $deploy -StagingRoot $fixture -Apply)
    if ($created.Count -ne 2 -or @($created | Where-Object Action -ne 'Created').Count) { throw 'Creation failed.' }
    $records = @(Get-ChildItem (Join-Path $fixture 'backups') -Recurse -Filter restore.json)
    if ($records.Count -ne 2) { throw 'Rollback records missing.' }

    $repeat = @(& $deploy -StagingRoot $fixture -Apply)
    if ($repeat.Count -ne 2 -or @($repeat | Where-Object Action -ne 'Skip').Count) { throw 'Repeat was not a no-op.' }
    foreach ($file in $created) {
        $source = if ($file.Name -eq 'PowerShell profile') {
            Join-Path $PSScriptRoot '../powershell/Microsoft.PowerShell_profile.ps1'
        } else { Join-Path $PSScriptRoot '../opencode/opencode.jsonc' }
        if ((Get-FileHash $source).Hash -ne (Get-FileHash $file.Target).Hash) { throw 'Deployed bytes differ.' }
    }

    $conflict = $created[0].Target
    Add-Content -LiteralPath $conflict -Value '# Fixture customization'
    $before = (Get-FileHash $conflict).Hash
    $blocked = $false
    try { & $deploy -StagingRoot $fixture -Apply | Out-Null } catch { $blocked = $true }
    if (-not $blocked -or (Get-FileHash $conflict).Hash -ne $before) { throw 'Conflict protection failed.' }

    # Roll back only the files created inside this disposable fixture.
    foreach ($record in $records) {
        $entry = Get-Content -LiteralPath $record.FullName -Raw | ConvertFrom-Json
        if ($entry.PreviouslyExisted -ne $false -or $entry.Target -notin $created.Target) {
            throw 'Unexpected rollback record.'
        }
        Remove-Item -LiteralPath $entry.Target
    }
    $restored = @(& $deploy -StagingRoot $fixture)
    if (@($restored | Where-Object Action -ne 'Create').Count) { throw 'Rollback did not restore absent state.' }
    'Deployment fixture passed: preview, WhatIf, create, byte equality, repeat, conflict protection and rollback.'
}
finally {
    if (Test-Path -LiteralPath $fixture) { Remove-Item -LiteralPath $fixture -Recurse -Force }
}
