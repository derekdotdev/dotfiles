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
