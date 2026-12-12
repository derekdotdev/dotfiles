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

    # Shadow both installers for this script and its children only.
    $calls = [System.Collections.Generic.List[string]]::new()
    function winget {
        $verb = $args[0]
        $calls.Add("winget $verb")
        if (($args -join ' ') -eq 'list --exact --id Fixture.Cli --source winget') {
            $code = $lookupCode
        } elseif (($args -join ' ') -eq 'install --exact --id Fixture.Cli --source winget --no-upgrade') {
            $code = $installCode
        } else {
            throw "Unexpected WinGet fixture call: $args"
        }
        & $env:ComSpec /d /c "exit /b $code"
    }
    function Install-Module {
        param($Name, $Scope, $Repository, $ErrorAction)
        if ($Name -ne 'DevexFixtureMissingModule' -or $Scope -ne 'CurrentUser' -or $Repository -ne 'PSGallery') {
            throw 'Unexpected module fixture arguments.'
        }
        $calls.Add('module install')
        if ($failModule) { throw 'Simulated module install failure.' }
    }

    foreach ($case in @(
        @{ Lookup = -1978335212; Install = 0; Cli = 'Installed'; Attempt = 1; FailModule = $false }
        @{ Lookup = 0; Install = 0; Cli = 'Review'; Attempt = 0; FailModule = $false }
        @{ Lookup = 37; Install = 0; Cli = 'Failed'; Attempt = 0; FailModule = $false }
        @{ Lookup = -1978335212; Install = 37; Cli = 'Failed'; Attempt = 1; FailModule = $true }
    )) {
        $lookupCode = $case.Lookup
        $installCode = $case.Install
        $failModule = $case.FailModule
        $calls.Clear()
        $rows = @(& (Join-Path $PSScriptRoot 'windows.ps1') -Install -ManifestPath $fixture.FullName)
        $cli = @($rows | Where-Object Command -eq 'devex-fixture-missing-cli')
        $module = @($rows | Where-Object Command -eq 'DevexFixtureMissingModule')
        $expectedModule = if ($failModule) { 'Failed' } else { 'Installed' }
        $expectedCalls = @('winget list') + (@('winget install') * $case.Attempt) + @('module install')
        if ($cli.Count -ne 1 -or $cli[0].Result -ne $case.Cli -or
            $module.Count -ne 1 -or $module[0].Result -ne $expectedModule -or
            ($calls -join ';') -ne ($expectedCalls -join ';')) {
            throw "Unexpected fixture result for lookup $lookupCode and install $installCode. Calls: $calls"
        }
    }
    'All four isolated install-mode checks passed.'
}
finally {
    Remove-Item -LiteralPath $fixture.FullName
}
