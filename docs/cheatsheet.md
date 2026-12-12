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

## Just recipes for LTLUV

From native PowerShell, select the dotfiles recipe file and the LTLUV working directory once per tab. Just will run Gradle against that project even if you subsequently change directory.

```powershell
z ltluv
$justArgs = @('--justfile', "$HOME/dotfiles/just/examples/android.just", '--working-directory', "$PWD")
just @justArgs --list
```

| Command | Use it to |
| --- | --- |
| `just @justArgs doctor` | Inspect Git, Gradle/JVM, SDK configuration and optional ADB availability. |
| `just @justArgs build` | Build LTLUV's debug APK. |
| `just @justArgs test` | Run the shared module's Android host tests. |
| `just @justArgs modules` | List the Gradle projects and find their module paths. |
| `just @justArgs test-module ':shared'` | Test a KMP module exposing the Gradle task `testAndroidHostTest`. Nested paths such as `:feature:music` work when that module exists. |

Preview a command with `just @justArgs --dry-run test`. Inspect a recipe definition with `just @justArgs --show test-module`. Use `--list` for the recipes available in your checkout.

For a team project with its own checked-in root justfile, run `just --list` from the project root and invoke one of its listed recipes directly.

## Lazygit: stage one hunk

Run `lazygit` from the repository. A hunk is a group of nearby changed lines.

| Focus | Key | Action |
| --- | --- | --- |
| Files panel | Enter | Open the selected file and focus its diff. Space here in the Files panel stages or unstages the whole file. |
| Diff pane | a | Toggle line and hunk selection. Highlight the hunk you want. |
| Diff pane | Left / Right | Move to the previous or next hunk. |
| Diff pane | Space | Stage the highlighted change. |
| Any panel | ? | Show the keys for the focused panel. |

Practice with two separate changes in one file: stage the first hunk, leave the second alone, then quit with `q`. In the shell, check what would go into your next commit:

```powershell
git status --short
git --no-pager diff --cached
git --no-pager diff
```

For a tracked file, `MM notes.txt` means it has both staged and unstaged modifications. The cached diff shows the staged hunk; the final diff shows the change still in the working tree.

## PowerShell shortcuts

| Shortcut | Example | What it does |
| --- | --- | --- |
| `gs` | `gs --short --branch` | Show Git status. |
| `gd` | `gd -- docs/cheatsheet.md` | Review unstaged edits, optionally for one path. |
| `gds` | `gds --stat` | Review the staged diff or its summary. |
| `glog` | `glog -8` | Show recent commits as a compact graph. |
| `lg` | `lg` | Open lazygit in the current repository. |
| `etree` | `etree docs` | Browse a two-level directory tree. |

### Git shortcuts shared with Zsh

| Shortcut | Runs |
| --- | --- |
| `gaa` | `git add --all` (stage additions, modifications and deletions) |
| `gcm 'Message here'` | `git commit -m 'Message here'` |
| `gst` / `gsp` | `git stash` / `git stash pop` |
| `gco <branch>` / `gcb <new-branch>` | `git checkout` / `git checkout -b` |
| `gcp <commit>` | `git cherry-pick <commit>` |
| `gb` / `gbd <branch>` | List branches / delete a merged branch |
| `gbforce <branch>` | Force-delete a local branch, including unmerged work; Zsh spelling is `gbD` |
| `gp` / `gpom` | `git pull` / `git push origin main` |

PowerShell shortcut names are case-insensitive. Use `gbforce` explicitly for force deletion. The Git aliases `gcm` and `gp` shadow PowerShell shorthand for `Get-Command` and `Get-ItemProperty`; use those full cmdlet names when needed.
