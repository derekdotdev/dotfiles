# Setup and rollback

## Windows

Run from the dotfiles root in PowerShell 7. Inventory requires Windows PowerShell 5.1 for the inbox AppX query. Install mode uses WinGet for applications and PowerShellGet with PSGallery for current-user modules.

```powershell
.\bootstrap\windows.ps1
.\bootstrap\windows.ps1 -Plan
```

Review the plan. To install missing packages, run `.\bootstrap\windows.ps1 -Install` and inspect each result. Review any elevation or repository prompt yourself. Open a fresh tab and repeat inventory to pick up PATH changes. Verified versions are observations. The bootstrap skips matching tools and flags version differences for review.

Keep the before-inventory and install results locally. If reverting an installation, identify the exact package or module version added in that run, review dependencies, and uninstall only after confirming the removal. For profile rollback, open `pwsh -NoProfile`, review the timestamped copy under `$HOME/devex-backups`, then copy the selected backup to `$PROFILE.CurrentUserCurrentHost`. Open a new tab to verify. Terminal settings backups can be restored separately to their original settings.json location.

## macOS and Linux (including WSL2)

From the repo root, use `brew bundle check --verbose --file=packages/Brewfile` once Homebrew is installed. Review any overlap with system packages before installing. On this WSL host, fzf, zoxide, ripgrep, fd (fdfind), bat (batcat), and jq already have system executables. With the plan approved, use `brew bundle install --no-upgrade --file=packages/Brewfile`. Native Brew validation is pending.

### Oh My Zsh

Use the existing Zsh and Git if available. The Brewfile manages CLI packages. The [Oh My Zsh framework](https://github.com/ohmyzsh/ohmyzsh#manual-installation) is a separate part of the same setup. Check the active framework location first:

```sh
test -r "${ZSH:-$HOME/.oh-my-zsh}/oh-my-zsh.sh" && echo 'Oh My Zsh already installed'
```

An existing installation needs no setup. For a new host with Git and Zsh, run the following only when the destination is absent. The revision matches the working WSL installation.

```sh
omz_dir="${ZSH:-$HOME/.oh-my-zsh}"
if [ ! -e "$omz_dir" ] && [ ! -L "$omz_dir" ]; then
    git clone --no-checkout https://github.com/ohmyzsh/ohmyzsh.git "$omz_dir" &&
        git -C "$omz_dir" checkout --detach 9112b53fa8b5ab556c7c893aa8be8a247ac512a0
fi
```

On a new host, back up any existing .zshrc and merge a single initialization block after review. The current WSL choices are:

```zsh
export ZSH="${ZSH:-$HOME/.oh-my-zsh}"
ZSH_THEME="robbyrussell"
plugins=(git fzf)
source "$ZSH/oh-my-zsh.sh"
```

Preserve other plugins on an existing host. Keep credentials outside tracked dotfiles; port reviewed settings individually. To roll back activation, restore the saved .zshrc and verify a fresh shell. Record a new pinned revision when deliberately updating the portable baseline.
