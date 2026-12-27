@echo off
setlocal

for %%P in ("%~dp0..\..") do set "PROJECT=%%~fP"

set "CPU=%PROCESSOR_ARCHITEW6432%"
if not defined CPU set "CPU=%PROCESSOR_ARCHITECTURE%"

if /i "%CPU%"=="AMD64" (
    set "ARCH=amd64"
) else if /i "%CPU%"=="ARM64" (
    set "ARCH=arm64"
) else (
    echo The runtime supports only x86_64 and ARM64 processors
    pause
    exit /b 1
)

set "RUNTIME=%PROJECT%\tmt\runtime\tmt-runtime-windows-%ARCH%.exe"

if not exist "%RUNTIME%" (
    echo Make sure you clone all submodules first!
    pause
    exit /b 1
)

"%RUNTIME%" -dir "%PROJECT%"
set "RESULT=%ERRORLEVEL%"

if not "%RESULT%"=="0" pause
exit /b %RESULT%