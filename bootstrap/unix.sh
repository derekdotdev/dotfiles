#!/bin/sh
# Inventory only. Run with sh bootstrap/unix.sh from macOS or Linux.
set -eu
root=$(CDPATH= cd "$(dirname "$0")/.." && pwd)
manifest="$root/packages/Brewfile"
printf '%-12s %-10s %s\n' Formula Command 'On PATH'
while IFS= read -r line || [ -n "$line" ]; do
    line=$(printf '%s' "$line" | tr -d '\r')
    case "$line" in
        ''|'#'*) continue ;;
        'brew "'*'"') formula=${line#*\"}; formula=${formula%\"} ;;
        *) printf 'Unsupported Brewfile entry: %s\n' "$line" >&2; exit 1 ;;
    esac
    case "$formula" in
        ripgrep) cmd=rg ;;
        git-delta) cmd=delta ;;
        tealdeer) cmd=tldr ;;
        *) cmd=$formula ;;
    esac
    if ! command -v "$cmd" >/dev/null 2>&1; then
        case "$cmd" in
            fd) command -v fdfind >/dev/null 2>&1 && cmd=fdfind ;;
            bat) command -v batcat >/dev/null 2>&1 && cmd=batcat ;;
        esac
    fi
    if command -v "$cmd" >/dev/null 2>&1; then state=available; else state=missing; fi
    printf '%-12s %-10s %s\n' "$formula" "$cmd" "$state"
done < "$manifest"

if command -v brew >/dev/null 2>&1; then
    HOMEBREW_NO_AUTO_UPDATE=1 brew bundle check --verbose --file="$manifest"
else
    echo 'Homebrew unavailable on PATH; Brewfile ownership check skipped.'
fi
