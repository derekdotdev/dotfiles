# Current implementation checkpoint

## Verified baseline

Resume from the repository's actual git status and log. At checkpoint preparation, main was clean at 8535504.

- Native Windows PowerShell 7 setup, prompt, Nerd Font, PSReadLine/PSFzf bindings, zoxide, icons, Git shortcuts, Gradle helper and ADB were tested in fresh tabs.
- Windows inventory covered 18 matching tools/modules. Install mode skipped all 18. Isolated fixtures tested missing packages, PATH ambiguity and installer failures.
- Just reference recipes ran LTLUV's Android host tests on Windows. Windows and Unix fixtures passed argument validation and exit-code propagation. The Windows doctor passed.
- OpenCode 2.5.1 launched from the versioned user installation and completed ChatGPT sign-in and response verification.
- 27 Matt Pocock skill directories matched revision 8497ce434abe59d36dc159ef47d46b4f84912c4f byte-for-byte. LTLUV setup skill invocation succeeded.

## Remaining Windows acceptance

- [x] Repeat inventory/plan and isolated Windows bootstrap fixture checks. All 18 entries skipped; fixtures passed.
- [x] Measure final noninteractive startup. Median 442 ms after moving prompt initialization into the interactive guard; original baseline 403 ms. Interactive profile load reported 2122 ms and still needs attribution.
- [ ] Confirm PowerShell and Ubuntu open side by side and existing WSL prompt/plugins remain functional.
- [ ] Verify effective final keybindings in a fresh tab and complete missing cheat-sheet entries.
- [ ] Implement and validate repeatable profile/config/Terminal deployment with preview, backups and rollback. Current package bootstrap alone does not reproduce the full desktop.
- [ ] Review tracked content for secrets and local paths, then inspect the final staged diff. Keep the private WSL .zshrc and its GitLab credential outside tracked configuration.
- [ ] Explain and decide the line-ending follow-up before any normalization.
- [ ] Record actual versions, tested platforms, unresolved limitations and rollback in a final report.

## Deferred and unfinished portability work

Homebrew installation, Linux formula migration and WSL shell changes were explicitly deferred. Shared Brewfile and Unix preflight are committed. macOS/iTerm2 and fresh-machine package installs remain untested. The profile and OpenCode config are copied manually today. Font and Windows Terminal choices need reproducible deployment. The standalone OpenCode download has an observed local fingerprint; upstream digest comparison and a repeatable installation procedure remain pending. Git preferences are tracked for opt-in use; global activation is unverified.

## Next action

Attribute interactive startup time, then address repeatable configuration deployment in a small reviewed change. Keep this file current whenever the next action changes. Optional tools and extra recipes remain backlog items.
