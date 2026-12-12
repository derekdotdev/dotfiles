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
