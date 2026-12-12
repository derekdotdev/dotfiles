# External skills

## Matt Pocock skills

Source https://github.com/mattpocock/skills at revision `8497ce434abe59d36dc159ef47d46b4f84912c4f`, MIT license. Approved set is the 27 engineering and productivity directories listed in mattpocock.json. Approval includes wizard and its Bash requirement. Deprecated, miscellaneous and in-progress groups are excluded.

Run bootstrap/install-matt-skills.ps1 -WhatIf in native PowerShell 7, review, then run it without -WhatIf. It copies complete skill directories into the user OpenCode skills directory, honoring XDG_CONFIG_HOME, and verifies the source revision and clean checkout. Existing identical skills are skipped; differing destinations stop installation for review. Skills remain outside the dotfiles repository.

Wizard generates Bash scripts and can write .env files and GitHub secrets. Diagnosing-bugs includes an optional Bash reproduction template. Tracker workflows can publish issues/comments and need gh or glab when using hosted trackers. Local Markdown tracking is available. Implement can commit changes; implement-spec creates worktrees and merges. Several skills request subagents. Installation does not execute these workflows.

All 27 installed directories were verified byte-for-byte against the pinned checkout. OpenCode loaded setup-matt-pocock-skills and completed LTLUV configuration. Skills with disable-model-invocation: true may be omitted from the advertised list; request them explicitly by ID. If a shared server retains earlier state, use a fresh standalone session for diagnosis. LTLUV uses local Markdown tracking, default triage states and a single glossary/ADR layout. wait-what scratch invocation remains unverified.

For updates, review a fresh upstream revision, approve changes, update the pinned revision in both the installer and JSON manifest, and back up installed directories outside Git before replacing them. The installer deliberately stops on differing copies.

To remove, review the 27 installed names from mattpocock.json and remove only their corresponding directories from the user OpenCode skills directory. Leave other skills and account state intact. Restore saved copies to roll back an update.
