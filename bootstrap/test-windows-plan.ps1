#requires -Version 7.0
# Exercise missing dependencies using only a temporary manifest.
$ErrorActionPreference = 'Stop'
$fixture = New-TemporaryFile
try {
    $manifest = Get-Content (Join-Path $PSScriptRoot '../packages/windows-packages.json') -Raw | ConvertFrom-Json
    $manifest.packages = @([pscustomobject]@{ command = 'devex-fixture-missing-cli'; id = 'Fixture.Cli'; verifiedVersion = '1.0.0' })
    $manifest.modules = @([pscustomobject]@{ name = 'DevexFixtureMissingModule'; verifiedVersion = '1.0.0' })
    $manifest | ConvertTo-Json -Depth 5 | Set-Content -LiteralPath $fixture.FullName
    $rows = @(& (Join-Path $PSScriptRoot 'windows.ps1') -Plan -ManifestPath $fixture.FullName)
    $cli = @($rows | Where-Object Package -eq 'Fixture.Cli')
    $module = @($rows | Where-Object Package -eq 'DevexFixtureMissingModule')
    if ($cli.Count -ne 1 -or $cli[0].Action -ne 'Check installation and PATH') {
        throw 'Unexpected missing CLI plan.'
    }
    if ($module.Count -ne 1 -or $module[0].Action -ne 'Install' -or $module[0].Source -ne 'PSGallery') {
        throw 'Unexpected missing module plan.'
    }
    'Missing CLI and module planning checks passed.'
}
finally {
    Remove-Item -LiteralPath $fixture.FullName
}
