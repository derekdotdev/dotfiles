#!/bin/sh
# Run from any directory with a native Unix just executable on PATH.
set -eu
recipe=$(CDPATH= cd -- "$(dirname -- "$0")/../examples" && pwd)/android.just
fixture=$(mktemp -d)
trap 'rm -rf "$fixture"' EXIT
run() { just --justfile "$recipe" --working-directory "$fixture" "$@"; }
cat > "$fixture/gradlew" <<'WRAPPER'
#!/bin/sh
set -eu
test "$#" -eq 1
printf '%s\n' "$1" > invoked
exit "${FIXTURE_EXIT:-0}"
WRAPPER
chmod +x "$fixture/gradlew"
export FIXTURE_EXIT=0
just --version
run --list
run --dry-run test
test ! -e "$fixture/invoked"
run test-module ':feature:music'
test "$(cat "$fixture/invoked")" = ':feature:music:testAndroidHostTest'
rm "$fixture/invoked"
if run test-module ':feature music' >"$fixture/output" 2>&1; then exit 1; fi
grep -F 'Expected a Gradle module path' "$fixture/output" >/dev/null
test ! -e "$fixture/invoked"
export FIXTURE_EXIT=7
rc=0
run test || rc=$?
test "$rc" -eq 7
echo 'Unix wrapper, argument handling and exit-code checks passed.'
