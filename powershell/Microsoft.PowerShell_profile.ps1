Set-Alias -Name ll -Value Get-ChildItem

function gs {
    git status @args
}

$promptTheme = Join-Path $HOME 'dotfiles/oh-my-posh/theme.omp.json'
if ((Test-Path -LiteralPath $promptTheme) -and (Get-Command oh-my-posh -ErrorAction SilentlyContinue)) {
    oh-my-posh init pwsh --config $promptTheme | Invoke-Expression
}
