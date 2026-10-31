@echo off
setlocal
cd /d "%~dp0"
set "ACADEMY_JAR=%~dp0RomanceAcademy7.jar"
if not exist "%ACADEMY_JAR%" set "ACADEMY_JAR=%~dp0dist\RomanceAcademy7.jar"
if not exist "%ACADEMY_JAR%" (
    echo Build the game first: powershell -NoProfile -ExecutionPolicy Bypass -File build.ps1
    pause
    exit /b 1
)
set "ACADEMY_JAVA=java"
if defined JAVA_HOME if exist "%JAVA_HOME%\bin\java.exe" set "ACADEMY_JAVA=%JAVA_HOME%\bin\java.exe"
"%ACADEMY_JAVA%" -Xmx512m -jar "%ACADEMY_JAR%" %*
if errorlevel 1 pause
