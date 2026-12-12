#requires -Version 7.0
# Inventory mode: emit one object per manifest entry. No installs or upgrades.
$manifestPath = Join-Path $PSScriptRoot '../packages/windows-packages.json'
$manifest = Get-Content -LiteralPath $manifestPath -Raw -ErrorAction Stop |
    ConvertFrom-Json -ErrorAction Stop

foreach ($package in $manifest.packages) {
    $app = Get-Command -Name $package.command -CommandType Application -ErrorAction SilentlyContinue |
        Select-Object -First 1
    $actual = $null
    $status = 'Missing from PATH'
    if ($app) {
        $status = 'Version check failed'
        $output = (& $app.Source --version 2>&1 | Out-String)
        if ($LASTEXITCODE -eq 0) {
            # Lazygit also prints a build date and Git version. Use its version field.
            $pattern = if ($package.command -eq 'lazygit') {
                '(?:^|,\s*)version=(\d+\.\d+\.\d+)(?=,|\s|$)'
            } else {
                '(?<!\d)(\d+\.\d+\.\d+)(?!\d)'
            }
            $match = [regex]::Match($output, $pattern)
            if ($match.Success) {
                $actual = $match.Groups[1].Value
                $status = if ($actual -eq $package.verifiedVersion) { 'Matches' } else { 'Version differs' }
            }
        }
    }
    [pscustomobject]@{
        Command = $package.command
        Verified = $package.verifiedVersion
        Detected = $actual
        Status = $status
    }
}
