# Dotfiles cheat sheet

## PowerShell with PSFzf

| Shortcut | When to use it | Example |
| --- | --- | --- |
| **Ctrl+R** | Recall a command from history. | Press Ctrl+R, type `--short`, and press Enter to bring `gs --short --branch` back to the command line. |
| **Ctrl+T** | Insert a file or directory path at the cursor. | In the dotfiles repo, type `Get-Item ` with a trailing space, press Ctrl+T, search for `theme`, and press Enter to insert the path. |

Press Esc to dismiss either picker. Ctrl+T takes over the Emacs character-transpose shortcut.

## Directory navigation

- `z ltluv` jumps to a previously visited directory matching ltluv.
- `zi` opens a searchable directory picker. Select a directory and press Enter to jump.

## Search and inspect an Android project

Run these from the project root in PowerShell.

| Command | Purpose |
| --- | --- |
| `rg 'LiveData' -g '*.kt' -g '*.java'` | Find LiveData references in Kotlin and Java. |
| `rg 'TODO\|FIXME'` | Find outstanding code notes. |
| `fd ViewModel -e kt` | Find Kotlin files with ViewModel in the name. |
| `bat build.gradle.kts` | Read the root Gradle script with syntax highlighting. |
| `eza --tree --level=3` | Browse three levels of the project tree. |
| `tldr adb` | Look up common ADB commands. |

Search Kotlin filenames and preview the selected file before opening it:

```powershell
fd --type f -e kt | fzf --preview 'bat --color=always --style=numbers -- {}'
```
