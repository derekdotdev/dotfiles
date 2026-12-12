set windows-shell := ["cmd.exe", "/D", "/C"]
set shell := ["sh", "-cu"]

gradle := if os() == "windows" { 'call "' + justfile_directory() + '/gradle-windows.cmd"' } else { "./gradlew" }

sdk_check := if os() == "windows" { 'call "' + justfile_directory() + '/doctor-sdk.cmd"' } else { 'sh "' + justfile_directory() + '/doctor-sdk.sh"' }

# Build the LTLUV debug APK.
build:
    {{gradle}} :androidApp:assembleDebug

# Run shared Android host tests.
test:
    {{gradle}} :shared:testAndroidHostTest

# List Gradle modules.
modules:
    {{gradle}} projects

# Run Android host tests for a KMP module, e.g. just test-module :shared.
test-module module:
    {{gradle}} {{ if module =~ '^(:[A-Za-z0-9_-]+)+$' { module } else { error('Expected a Gradle module path such as :shared') } }}:testAndroidHostTest

# Report build tooling and SDK configuration; ADB is optional for host tests.
doctor:
    @git --version
    @{{gradle}} --version
    @{{sdk_check}}
