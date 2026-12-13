Set-Alias -Name ll -Value Get-ChildItem

Set-Alias -Name lg -Value lazygit

function gd { git diff @args }
function gds { git diff --cached @args }
function glog { git log --oneline --decorate --graph @args }
function etree { eza --tree --level=2 @args }

function gaa { git add --all @args }
function Invoke-GitCommitMessage { git commit -m @args }
function Invoke-GitPull { git pull @args }
Set-Alias -Name gcm -Value Invoke-GitCommitMessage -Force
Set-Alias -Name gp -Value Invoke-GitPull -Force

function gst { git stash @args }
function gsp { git stash pop @args }
function gco { git checkout @args }
function gcb { git checkout -b @args }
function gcp { git cherry-pick @args }
function gpom { git push origin main @args }
function gb { git branch @args }
function gbd { git branch -d @args }
function gbforce { git branch -D @args }

function gs {
    git status @args
}

# Interactive console editing and fuzzy search
if ($Host.Name -eq 'ConsoleHost' -and -not [Console]::IsInputRedirected -and
    [Environment]::GetCommandLineArgs() -notcontains '-NonInteractive') {
    $promptTheme = Join-Path $HOME 'dotfiles/oh-my-posh/theme.omp.json'
    if ((Test-Path -LiteralPath $promptTheme) -and (Get-Command oh-my-posh -ErrorAction SilentlyContinue)) {
        oh-my-posh init pwsh --config $promptTheme | Invoke-Expression
    }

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

# Use the configured Android SDK or the standard Android Studio location.
if (-not (Get-Command adb -CommandType Application -ErrorAction SilentlyContinue)) {
    $androidSdk = if ($env:ANDROID_HOME) {
        $env:ANDROID_HOME
    } elseif ($IsWindows) {
        Join-Path $env:LOCALAPPDATA 'Android/Sdk'
    } elseif ($IsMacOS) {
        Join-Path $HOME 'Library/Android/sdk'
    }

    if ($androidSdk) {
        $platformTools = Join-Path $androidSdk 'platform-tools'
        $adbName = if ($IsWindows) { 'adb.exe' } else { 'adb' }
        if (Test-Path -LiteralPath (Join-Path $platformTools $adbName) -PathType Leaf) {
            $env:PATH += [IO.Path]::PathSeparator + $platformTools
        }
    }
}
