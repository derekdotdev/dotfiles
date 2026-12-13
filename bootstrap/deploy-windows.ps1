#requires -Version 7.0
[CmdletBinding(SupportsShouldProcess)]
param(
    [switch]$Apply,
    [string]$StagingRoot
)
$ErrorActionPreference = 'Stop'
if (-not $IsWindows -or $Host.Name -ne 'ConsoleHost') {
    throw 'Run in native Windows PowerShell 7 ConsoleHost.'
}
$repo = Split-Path $PSScriptRoot
if ([IO.Path]::GetFullPath($repo).TrimEnd('\') -ne (Join-Path $HOME 'dotfiles').TrimEnd('\')) {
    throw 'The current profile expects the checkout at HOME/dotfiles.'
}
$configRoot = if ($env:XDG_CONFIG_HOME) { $env:XDG_CONFIG_HOME } else { Join-Path $HOME '.config' }
$profileTarget = $PROFILE.CurrentUserCurrentHost
$backupRoot = Join-Path $HOME 'devex-backups'
$configDir = Join-Path $configRoot 'opencode'
if ($StagingRoot) {
    $StagingRoot = [IO.Path]::GetFullPath($StagingRoot)
    $profileTarget = Join-Path $StagingRoot 'PowerShell/Microsoft.PowerShell_profile.ps1'
    $configDir = Join-Path $StagingRoot 'opencode'
    $backupRoot = Join-Path $StagingRoot 'backups'
}
if (Test-Path (Join-Path $configDir 'opencode.json')) {
    throw 'Existing opencode.json needs merge review before deploying opencode.jsonc.'
}
$entries = @(
    @{ Source = Join-Path $repo 'powershell/Microsoft.PowerShell_profile.ps1'; Target = $profileTarget; Name = 'PowerShell profile' }
    @{ Source = Join-Path $repo 'opencode/opencode.jsonc'; Target = Join-Path $configDir 'opencode.jsonc'; Name = 'OpenCode config' }
)
# Preflight all source and target files before writing.
$plan = foreach ($entry in $entries) {
    if (-not (Test-Path -LiteralPath $entry.Source -PathType Leaf)) { throw "Missing source: $($entry.Source)" }
    $exists = Test-Path -LiteralPath $entry.Target
    if ($exists -and -not (Test-Path -LiteralPath $entry.Target -PathType Leaf)) { throw "Target is not a file: $($entry.Target)" }
    if ($exists -and (Get-Item -LiteralPath $entry.Target).LinkType) { throw "Linked target requires review: $($entry.Target)" }
    $sourceHash = (Get-FileHash -LiteralPath $entry.Source).Hash
    $targetHash = if ($exists) { (Get-FileHash -LiteralPath $entry.Target).Hash } else { $null }
    $action = if ($sourceHash -eq $targetHash) { 'Skip' } elseif ($exists) { 'Review merge' } else { 'Create' }
    [pscustomobject]@{
        Name = $entry.Name; Source = $entry.Source; Target = $entry.Target
        Action = $action; SourceHash = $sourceHash; TargetHash = $targetHash
    }
}
# Differing live files must be merged by hand into the tracked source before deployment.
if ($Apply -and @($plan | Where-Object Action -eq 'Review merge').Count) {
    $plan | Select-Object Name, Action, Target | Out-Host
    throw 'Review differing live files before applying. Preserve their settings in the tracked source.'
}
foreach ($item in $plan) {
    $result = $item.Action
    if ($Apply -and $item.Action -eq 'Create' -and $PSCmdlet.ShouldProcess($item.Target, 'Deploy tracked configuration')) {
        # Back up the deployment record, including previously absent files, outside Git.
        $backup = Join-Path $backupRoot ('deploy-' + (Get-Date -Format yyyyMMdd-HHmmss) + '-' + [guid]::NewGuid())
        New-Item -ItemType Directory -Path $backup -Force | Out-Null
        @{ Target = $item.Target; PreviouslyExisted = $false } |
            ConvertTo-Json | Set-Content -LiteralPath (Join-Path $backup 'restore.json')
        New-Item -ItemType Directory -Force (Split-Path $item.Target) | Out-Null
        if ((Get-FileHash -LiteralPath $item.Source).Hash -ne $item.SourceHash) { throw 'Source changed during deployment.' }
        [IO.File]::Copy($item.Source, $item.Target, $false)
        $result = 'Created'
    }
    [pscustomobject]@{ Name = $item.Name; Action = $result; Target = $item.Target }
}
