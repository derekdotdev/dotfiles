@echo off
setlocal
if exist local.properties findstr /r /b /c:" *sdk\.dir *=" local.properties >nul && echo SDK: project sdk.dir declared; path unverified.
set "sdk=%ANDROID_HOME%"
if not defined sdk set "sdk=%LOCALAPPDATA%\Android\Sdk"
if exist "%sdk%\platforms\" (echo SDK: platforms directory present at environment or default location.) else echo SDK: platforms directory missing at environment or default location.
where.exe adb.exe >nul 2>nul
if errorlevel 1 (
    echo ADB: optional, unavailable on PATH.
    exit /b 0
)
adb.exe version
exit /b %errorlevel%
