@echo off
setlocal
if defined JAVA_HOME goto run
where.exe java.exe >nul 2>nul
if not errorlevel 1 goto run
if exist "%ProgramFiles%\Android\Android Studio\jbr\bin\java.exe" set "JAVA_HOME=%ProgramFiles%\Android\Android Studio\jbr"
:run
call ".\gradlew.bat" %*
exit /b %errorlevel%
