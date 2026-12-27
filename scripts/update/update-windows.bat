@echo off
setlocal

for /f "delims=" %%G in ('where git.exe 2^>nul') do (
    if not defined GIT_BASH if exist "%%~dpG..\bin\bash.exe" set "GIT_BASH=%%~dpG..\bin\bash.exe"
)

if not defined GIT_BASH if exist "%ProgramFiles%\Git\bin\bash.exe" set "GIT_BASH=%ProgramFiles%\Git\bin\bash.exe"
if not defined GIT_BASH if exist "%LocalAppData%\Programs\Git\bin\bash.exe" set "GIT_BASH=%LocalAppData%\Programs\Git\bin\bash.exe"

if not defined GIT_BASH (
    echo Install Git for Windows ^(https://git-scm.com/install/windows^), then try again.
    pause
    exit /b 1
)

for %%G in ("%GIT_BASH%") do set "PATH=%%~dpG;%PATH%"

"%GIT_BASH%" --noprofile --norc "%~dp0update-unix.sh"
set "RESULT=%ERRORLEVEL%"

pause
exit /b %RESULT%