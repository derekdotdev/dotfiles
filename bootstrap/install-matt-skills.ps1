#requires -Version 7.0
[CmdletBinding(SupportsShouldProcess)]
param(
    [string]$Source = (Join-Path $HOME 'devex-reviews/mattpocock-skills')
)
$ErrorActionPreference = 'Stop'
$pin = '8497ce434abe59d36dc159ef47d46b4f84912c4f'
$revision = & git -C $Source rev-parse HEAD
if ($LASTEXITCODE -ne 0 -or $revision -ne $pin) { throw 'Source revision does not match the approved pin.' }
$dirty = & git -C $Source status --porcelain --untracked-files=all
if ($LASTEXITCODE -ne 0 -or $dirty) { throw 'Review checkout must be clean.' }

$repo = Split-Path $PSScriptRoot
$manifest = Get-Content (Join-Path $repo 'skills/mattpocock.json') -Raw | ConvertFrom-Json
$configRoot = if ($env:XDG_CONFIG_HOME) { $env:XDG_CONFIG_HOME } else { Join-Path $HOME '.config' }
$destination = Join-Path $configRoot 'opencode/skills'
# Check all destinations before copying. A retry skips only byte-identical copies.
$pending = @()
foreach ($relative in $manifest.directories) {
    $directory = Join-Path $Source $relative
    $name = Split-Path $directory -Leaf
    $target = Join-Path $destination $name
    if (-not (Test-Path (Join-Path $directory 'SKILL.md'))) { throw "Skill missing: $name" }
    if (Test-Path $target) {
        $sourceFiles = @(Get-ChildItem $directory -File -Recurse)
        $targetFiles = @(Get-ChildItem $target -File -Recurse)
        if ($sourceFiles.Count -ne $targetFiles.Count) { throw "Existing skill differs: $name" }
        foreach ($file in $sourceFiles) {
            $copy = Join-Path $target ([IO.Path]::GetRelativePath($directory, $file.FullName))
            if (-not (Test-Path -LiteralPath $copy -PathType Leaf) -or
                (Get-FileHash $file.FullName).Hash -ne (Get-FileHash $copy).Hash) {
                throw "Existing skill differs: $name"
            }
        }
        Write-Output "Already installed: $name"
        continue
    }
    $pending += [pscustomobject]@{ Name = $name; Directory = $directory; Target = $target }
}
foreach ($skill in $pending) {
    if ($PSCmdlet.ShouldProcess($skill.Target, 'Install pinned skill with supporting files')) {
        New-Item -ItemType Directory -Force $destination | Out-Null
        $staging = Join-Path $destination ('.staging-' + [guid]::NewGuid())
        try {
            Copy-Item -LiteralPath $skill.Directory -Destination $staging -Recurse
            Rename-Item -LiteralPath $staging -NewName $skill.Name
        } finally {
            if (Test-Path -LiteralPath $staging) { Remove-Item -LiteralPath $staging -Recurse -Force }
        }
        Write-Output "Installed: $($skill.Name)"
    }
}
