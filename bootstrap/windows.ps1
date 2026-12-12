#requires -Version 7.0
# Inventory mode: emit one object per manifest entry. No installs or upgrades.
param(
    [switch]$Plan,
    [string]$ManifestPath = (Join-Path $PSScriptRoot '../packages/windows-packages.json')
)
$manifest = Get-Content -LiteralPath $manifestPath -Raw -ErrorAction Stop |
    ConvertFrom-Json -ErrorAction Stop

function New-InventoryRow($name, $verified, $actual, $status, $source, $id) {
    if ($actual) {
        $status = if ($actual -eq $verified) { 'Matches' } else { 'Version differs' }
    }
    $row = [ordered]@{ Command = $name; Verified = $verified; Detected = $actual; Status = $status }
    if ($Plan) {
        $row['Action'] = switch ($status) {
            'Matches'                { 'Skip' }
            'Module missing'         { 'Install' }
            'Not installed for user' { 'Install' }
            'Missing from PATH'      { 'Check installation and PATH' }
            default                  { 'Review' }
        }
        $row['Source'] = $source
        $row['Package'] = $id
    }
    [pscustomobject]$row
}

foreach ($package in $manifest.packages) {
    $app = Get-Command -Name $package.command -CommandType Application -ErrorAction SilentlyContinue |
        Select-Object -First 1
    $actual = $null
    $status = 'Missing from PATH'
    if ($app) {
        $status = 'Version check failed'
        $versionArgument = $package.versionArgument ?? '--version'
        $output = (& $app.Source $versionArgument 2>&1 | Out-String)
        if ($LASTEXITCODE -eq 0) {
            # Lazygit also prints a build date and Git version. Use its version field.
            $pattern = if ($package.command -eq 'lazygit') {
                '(?:^|,\s*)version=(\d+\.\d+\.\d+)(?=,|\s|$)'
            } elseif ($package.command -eq 'git') {
                '^git version (\S+)'
            } else {
                '(?<!\d)(\d+\.\d+\.\d+)(?!\d)'
            }
            $match = [regex]::Match($output, $pattern)
            if ($match.Success) {
                $actual = $match.Groups[1].Value
            }
        }
    }
    New-InventoryRow $package.command $package.verifiedVersion $actual $status $manifest.source $package.id
}

# Query AppX in Windows PowerShell, where the inbox Appx module runs natively.
$terminalVersion = & powershell.exe -NoProfile -NonInteractive -Command {
    $ErrorActionPreference = 'Stop'
    (Get-AppxPackage -Name Microsoft.WindowsTerminal).Version
}
$terminalStatus = if ($LASTEXITCODE -eq 0) { 'Not installed for user' } else { 'Version check failed' }
New-InventoryRow 'Windows Terminal' $manifest.windowsTerminal.verifiedVersion $terminalVersion $terminalStatus $manifest.source $manifest.windowsTerminal.id

foreach ($entry in $manifest.modules) {
    $module = Get-Module -ListAvailable -Name $entry.name |
        Sort-Object Version -Descending | Select-Object -First 1
    New-InventoryRow $entry.name $entry.verifiedVersion ($module.Version -as [string]) 'Module missing' 'PSGallery' $entry.name
}
