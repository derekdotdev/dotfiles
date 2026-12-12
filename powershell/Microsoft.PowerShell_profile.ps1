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

function gw {
    $wrapper = if ($IsWindows) { '.\gradlew.bat' } else { './gradlew' }
    if (-not (Test-Path -LiteralPath $wrapper -PathType Leaf)) {
        throw 'Run gw from the project directory containing the Gradle wrapper.'
    }

    $previousJavaHome = $env:JAVA_HOME
    try {
        if ($IsWindows -and -not $env:JAVA_HOME -and -not (Get-Command java -CommandType Application -ErrorAction SilentlyContinue)) {
            $studioJdk = Join-Path $env:ProgramFiles 'Android\Android Studio\jbr'
            if (Test-Path -LiteralPath "$studioJdk\bin\java.exe") {
                $env:JAVA_HOME = $studioJdk
            }
        }
        & $wrapper @args
    }
    finally {
        $env:JAVA_HOME = $previousJavaHome
    }
}
