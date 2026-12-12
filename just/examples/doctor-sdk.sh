#!/bin/sh
set -eu
if [ -f local.properties ] && grep -Eq '^[[:space:]]*sdk[.]dir[[:space:]]*=' local.properties; then
    echo 'SDK: project sdk.dir declared; path unverified.'
fi
case $(uname -s) in
    Darwin) default_sdk="$HOME/Library/Android/sdk" ;;
    *) default_sdk="$HOME/Android/Sdk" ;;
esac
if [ -d "${ANDROID_HOME:-$default_sdk}/platforms" ]; then
    echo 'SDK: platforms directory present at environment or default location.'
else
    echo 'SDK: platforms directory missing at environment or default location.'
fi
if command -v adb >/dev/null 2>&1; then
    adb version
else
    echo 'ADB: optional, unavailable on PATH.'
fi
