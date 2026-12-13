# macOS deployment and GitHub publication plan

## Current checkpoint

Windows is usable. Existing dotfiles history records the validated CLI environment, PowerShell profile, Just references, OpenCode ChatGPT login and pinned skills. Practice-plan work is deferred. Homebrew adoption in WSL is deferred. Windows Terminal automation, line-ending follow-up and remaining acceptance details remain backlog.

Two repositories are intended for GitHub: personal dotfiles and LTLUV. At planning time dotfiles had local commits and no remote; LTLUV had no Git repository. User chose public dotfiles after credential review and private LTLUV. Confirm GitHub owner and repository availability before creation.

## Publish from Windows

1. Commit this plan to dotfiles. Review tracked files and history for credentials and personal configuration before pushing. Keep the private WSL .zshrc, local.properties, caches and OAuth stores outside Git.
2. Install the official GitHub CLI with WinGet if absent. Authenticate to github.com through its browser flow. Check account and authenticated host locally; never print tokens. Inspect relevant credential configuration before enabling GitHub Git authentication. Prefer repository-scoped credential configuration when an existing setup might be affected.
3. Initialize main in LTLUV, set the intended personal identity locally, review ignored files and the complete staged diff. Confirm SDK paths, signing assets, environment files, credentials and generated files are excluded. Track the Android and iOS source and Gradle wrapper. Preserve gradlew's executable bit for Unix. Review .scratch content separately if it exists.
4. Create the two approved repositories under the personal GitHub account. Existing names must be inspected rather than overwritten. Add reviewed HTTPS or SSH remotes and push main without force. Verify remote HEAD equals local HEAD for each repo. Record URLs, visibility and hashes in a machine-local log, keeping personal identifiers out of portable docs.

## Work Mac prerequisites

Use organizational approval and policy for personal tooling, personal repositories and external AI services on the managed Mac. Keep personal source in ~/src/personal, outside employer repositories. Inventory the M2 Max Mac's macOS version, Zsh/iTerm2 profile, Homebrew prefix, Git credential helpers and includeIf rules, Xcode, Android Studio, JDK and SDK before changing anything. Keep the existing GitLab identity and authentication configuration intact.

## GitHub and GitLab coexistence

GitHub and GitLab have separate authentication hosts. A GitHub credential can coexist with a GitLab credential. Git commit identity is a separate setting: set personal identity locally in the two personal clones, or later use an explicitly reviewed directory-scoped includeIf. Inspect current SSH hosts and credential helpers before adding a new one. Use GitHub CLI browser authentication or an existing host-specific SSH setup. Obtain a PAT only if the selected flow requires it; use minimum permissions, expiry and the system credential store. Keep tokens outside dotfiles and shell initialization files.

## Incremental Mac deployment

1. Clone dotfiles and LTLUV into personal directories with the approved GitHub authentication. The PowerShell profile assumes ~/dotfiles if PowerShell is used; choose that location for the dotfiles checkout or review the path references first.
2. Run the Unix preflight. On Apple silicon, inspect the existing Homebrew installation before considering /opt/homebrew. Review the Brewfile, check formula overlap, then install the approved missing tools without upgrading unrelated tools. macOS package runtime validation is pending.
3. Back up current .zshrc and iTerm2 settings outside Git. Preserve existing Oh My Zsh theme, plugins, aliases and PATH. Port reviewed individual settings and shortcuts. Never copy the Windows or private WSL profile wholesale. Check z/zi, fzf bindings and argument forwarding in a fresh tab.
4. Install or verify the Nerd Font, then choose the exact family in iTerm2. Preview the tracked prompt theme only after opting into a shared Mac prompt. Keep machine-specific iTerm2 exports local until portable settings are reviewed.
5. Install or verify Android Studio and required SDK components. The project daemon requests Azul JDK 21; inspect the wrapper and daemon criteria from the clone. Configure a compatible launcher JDK, then verify ./gradlew --version and the documented Android build and host-test tasks. ADB verification is read-only.
6. Install or verify Xcode and command-line tools. Complete license and first-run prompts interactively as needed. Use an available iOS Simulator, inspect the project's schemes and destinations, then build and run iOS and shared simulator tests. Signing, capabilities and Apple team selection require the owner's choices.
7. Install the current approved OpenCode CLI through official macOS instructions. Verify version and config paths, deploy the portable preferences after merge review, and perform supported ChatGPT authentication separately on the Mac. Review workplace rules before using any model on employer code.
8. Install the same 27 skills from pinned revision 8497ce434abe59d36dc159ef47d46b4f84912c4f into OpenCode's user skills directory with all references intact. The existing installer is PowerShell; implement a small Mac installer or use PowerShell if approved and installed. Verify file equality and explicit skill loading. LTLUV's checked-in agent setup should already supply local tracker and domain conventions.
9. Test the Just reference against the actual Mac shells and paths, including malformed arguments and failure propagation in a fixture. Record macOS versions and outcomes, then commit only reviewed portable changes.

## Acceptance and rollback

After each step, record actual versions, changed files, backup locations and verification. Use one reviewed local commit per coherent change. No automatic remote pushes from bootstrap. Restore configuration from timestamped backups if a fresh shell fails. Package removals require review of exactly what was added and who depends on it.

Mac acceptance requires fresh Zsh/iTerm2 startup, retained GitLab access, separate personal GitHub authentication/identity, Android build and host tests, iOS simulator build/tests, OpenCode login, pinned skill discovery, and Just exit-code checks. Until performed, each Mac step remains unverified.
