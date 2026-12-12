# Implementation log

- Windows 11 Pro x64 build 26300, WinGet 1.30.320, Windows Terminal 1.25.3131.0. Default distro is Ubuntu on WSL2.
- PowerShell 7.7.1 Core verified in a new default Terminal tab. Previous default was Windows PowerShell. Timestamped Terminal settings backup confirmed outside Git.
- PowerShell noninteractive startup before customization (ms): 498, 412, 402, 403, 391. Median 403. Interactive latency unmeasured.
- Chosen deployment strategy: copy after diff and timestamped backup. Portable dotfiles foundation moved ahead of prompt customization.
- Pending: profile merge, Terminal pane acceptance check, theme selection and remaining implementation phases. No Mac tests performed.
- PowerShell 7 profile deployed. Fresh-tab tests passed for ll and gs; live profile matched the repo source.
- Windows prompt verified in a fresh PowerShell 7 tab: Oh My Posh 33.4.2, JetBrainsMono Nerd Font Mono, Git branch glyph and gs working. Median noninteractive startup rose from 403 ms to 595 ms across five launches (+192 ms).
- Follow up on line endings: explain index vs. working-tree endings, inspect Windows core.autocrlf and editor settings, and decide whether the current .gitattributes policy needs adjustment for Windows/macOS.
- Just 1.59.0 on native Windows: the Android test recipe ran :shared:testAndroidHostTest successfully in 2 seconds (exit 0). A disposable gradlew.bat returned 7, and Just propagated exit 7 to PowerShell. WSL and macOS recipe tests remain pending.

## Resume checkpoint after 051f24c

The module recipe is already committed as 051f24c. Windows Just 1.59.0 passed the nested-module single-argument fixture, rejected malformed input before invoking Gradle, and ran the real LTLUV :shared:testAndroidHostTest task with exit 0 (user verified). Personal recipes live in just/examples. No project files or shell functions are needed for this workflow.

- Phases 0–4: Windows inventory, PowerShell 7 default, prompt, keyboard shortcuts, navigation, Android helpers and core tool installations are established. The earlier pending profile/theme note is historical. Remaining acceptance items include the Terminal split-pane check, final timings and end-to-end bootstrap validation. The package inventory still needs the earlier foundational tools for reproduction. Keep existing Zsh configuration private and untouched.
- Phase 5: Ubuntu WSL2 passed just/tests/android-unix.sh with native Just 1.45.0 from a temporary extraction of Ubuntu package 1.45.0-1. Recipe discovery, dry run, nested module argument handling, malformed input rejection before wrapper invocation, and exact failure exit 7 passed. The real Android task was verified on Windows with Just 1.59.0. WSL used a fixture; macOS remains untested. Next: add a read-only doctor recipe and distinguish required build tools from optional device tools. Defer additional recipes until a concrete need arises.
- Phase 6, next: inspect only relevant Git settings, test delta and lazygit in a disposable repository, then review the proposed config before applying it.
- Phase 7: finish repeatable package/bootstrap manifests, dry-run, backup/rollback and sanitized macOS/WSL templates. The local repository and copy-with-backup strategy already exist.
- Phase 8: verify current native OpenCode installation and provider support, obtain approval for interactive ChatGPT authentication, then verify a harmless session. No credential copying.
- Phase 9: review Matt Pocock's skills at a pinned revision; obtain approval for the set, install in OpenCode user scope, record the manifest and verify discovery.
- Phase 10: finish platform-specific acceptance, cheat sheet, practice plan and final report. Backlog: optional tools, line-ending policy review and extra recipes beyond demonstrated needs.
- Phase 5 checkpoint: doctor passed on native Windows against LTLUV (exit 0). The Unix SDK helper passed a disposable fixture check. Full doctor execution on macOS remains untested. Recipe examples and the same-commit cheat-sheet rule are documented. Next: Phase 6 Git workflow validation in a disposable repository.
- Phase 6 Windows checkpoint: delta displayed both hunks side by side. Lazygit staged just the first hunk; Git confirmed the other remained unstaged. Portable Git preferences prepared for opt-in review. No global configuration applied.
- Phase 7 checkpoint after 37f984e: PowerShell Git shortcuts and cheat sheet are committed. Windows bootstrap inventory reads the eight-tool manifest and compares executable versions on PATH. Native PowerShell 7 validation passed: all eight commands were found on PATH and their detected versions matched the manifest. Next: capture foundational tools and modules before implementing install mode.
- Phase 7: native Windows PowerShell inventory returned 18 matches (14 CLI tools, Windows Terminal and three PowerShell modules). Git retained its Windows version suffix. Next: preview missing-package actions and validate the already-configured machine as a no-op before enabling installs.
- Phase 7 Windows planner verified: all 18 live entries produced Skip. The temporary-manifest fixture confirmed a missing CLI prompts an installation/PATH check and a missing PowerShell module produces a PSGallery install proposal. No packages were installed. Next: implement opt-in install mode and verify its no-op path on this machine.
- Phase 7 Windows install mode validated: all 18 real entries were skipped. Four isolated cases passed using simulated installers: missing CLI, installed CLI absent from PATH, failed WinGet lookup, and failed CLI/module installs. No live package installation was exercised. Next: document Windows bootstrap prerequisites, usage and rollback, then complete the macOS package manifest.
