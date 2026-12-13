# Personal developer environment

Portable configuration for Windows PowerShell and macOS Zsh. Edit the tracked source, preview the difference, back up the live file outside Git with a timestamp, then copy the approved change. Keep device-specific overrides, history and credentials outside this checkout.

PowerShell, Zsh and terminal settings will be added as they are reviewed. macOS deployment is pending validation on a Mac.

## Bootstrap

See [setup and rollback](docs/setup.md) for the Windows package inventory, the shared macOS/Linux Brewfile, and Oh My Zsh setup.

## Android Just reference

Use `just/examples/android.just` from dotfiles with explicit `--justfile` and `--working-directory` arguments. From a project root in PowerShell:

```powershell
just --justfile "$HOME/dotfiles/just/examples/android.just" --working-directory "$PWD" test-module ':shared'
```

The module recipe targets Kotlin Multiplatform modules exposing the Gradle task `testAndroidHostTest`. A nested path such as `:feature:music` selects that module's task. Verify actual tasks before adapting the example to another project.

For team adoption, pilot an adapted project-root `justfile` in an approved repository, pin and document the tested Just version, and run harmless cross-platform smoke tests. Include the Windows launcher and adjust its path if the example moves. Gather feedback and obtain team approval before committing. The Gradle wrapper remains the normal build entry point. No CI changes are required.

When adding, renaming, or removing a public recipe in `just/examples/android.just`, update its example in [the Just cheat sheet](docs/cheatsheet.md#just-recipes-for-ltluv) in the same commit. Compare the recipe names with `just --justfile just/examples/android.just --list` during review.

## Resume and practice

Read [the current checkpoint](docs/checkpoint.md) before continuing setup. Use [the six-week practice plan](docs/practice-plan.md) alongside the cheat sheet.
