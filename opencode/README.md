# OpenCode

Native Windows CLI 2.5.1 and interactive ChatGPT authentication were verified in a disposable directory. The official standalone Windows x64 baseline archive supplied the executable. The observed local executable fingerprint is in the implementation log; upstream digest comparison remains pending.

The portable configuration is opencode.jsonc. It starts with the official schema and inherits the settings selected in the application. Add reviewed preferences as needed. Authenticate separately on each machine and keep account state outside this checkout.

For the standard user configuration directory, copy the reviewed file to ~/.config/opencode/opencode.jsonc. Honor XDG_CONFIG_HOME if set. Inspect existing opencode.json and opencode.jsonc files before deployment. Back up any file before merging existing settings.

Skills review and user-level installation are pending Phase 9. OpenCode launched successfully after deploying this configuration.
