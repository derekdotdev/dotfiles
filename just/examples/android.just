set windows-shell := ["cmd.exe", "/D", "/C"]
set shell := ["sh", "-cu"]

gradle := if os() == "windows" { 'call "' + justfile_directory() + '/gradle-windows.cmd"' } else { "./gradlew" }

# Build the LTLUV debug APK.
build:
    {{gradle}} :androidApp:assembleDebug

# Run shared Android host tests.
test:
    {{gradle}} :shared:testAndroidHostTest

# List Gradle modules.
modules:
    {{gradle}} projects
