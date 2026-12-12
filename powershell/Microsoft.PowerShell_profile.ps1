Set-Alias -Name ll -Value Get-ChildItem

function gs {
    git status @args
}

$promptTheme = Join-Path $HOME 'dotfiles/oh-my-posh/theme.omp.json'
if ((Test-Path -LiteralPath $promptTheme) -and (Get-Command oh-my-posh -ErrorAction SilentlyContinue)) {
    oh-my-posh init pwsh --config $promptTheme | Invoke-Expression
}

# Interactive console editing and fuzzy search
if ($Host.Name -eq 'ConsoleHost' -and -not [Console]::IsInputRedirected -and
    [Environment]::GetCommandLineArgs() -notcontains '-NonInteractive') {
    if (Get-Command zoxide -CommandType Application -ErrorAction SilentlyContinue) {
        Invoke-Expression (& { zoxide init powershell | Out-String })
    }

    if (Get-Module -ListAvailable -Name Terminal-Icons) {
        Import-Module Terminal-Icons
    }

    if (Get-Module -ListAvailable -Name PSReadLine) {
        Import-Module PSReadLine
        Set-PSReadLineOption -EditMode Emacs -PredictionSource History -PredictionViewStyle InlineView
        Set-PSReadLineKeyHandler -Chord Tab -Function MenuComplete
        Set-PSReadLineKeyHandler -Chord UpArrow -Function HistorySearchBackward
        Set-PSReadLineKeyHandler -Chord DownArrow -Function HistorySearchForward

        if ((Get-Command fzf -CommandType Application -ErrorAction SilentlyContinue) -and
            (Get-Module -ListAvailable -Name PSFzf)) {
            Import-Module PSFzf
            Set-PsFzfOption -PSReadlineChordProvider 'Ctrl+t' -PSReadlineChordReverseHistory 'Ctrl+r'
        }
    }
}
