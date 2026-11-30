@echo off
chcp 65001 >NUL

rem ! OUTILLAGE DELEGATION
rem !
rem ! @author RGL

rem Positionnement de la taille de la fenêtre
mode con cols=200 lines=51

rem Couleur de la police et du fond de la fenêtre
color 0A

rem Lire le fichier de properties
set FICHIERINI=%~dp0config\config.ini
for /f "usebackq tokens=1,2 delims==" %%a in ("%FICHIERINI%") do (call set %%a=%%b)
set PATH=%MYPATH%;%PATH%

rem Création du nom du fichier de traces et renommage de la fenêtre
mkdir "%LOGS%" 2> NUL 
mkdir "%TEMP%" 2> NUL 
basename %0 > "%TEMP%\nombatch.txt"
set /P NOMBATCH=<"%TEMP%\nombatch.txt"
title %NOMBATCH%
set LOGFILE=%LOGS%\%NOMBATCH:~0,-4%.txt
rm "%LOGFILE%" > NUL 2>&1 
rm "%TEMP%\nombatch.txt"
touch "%LOGFILE%"

set "PROJECT_DIR=%USERPROFILE%\Documents\GitHub\cfdt-territoires"
cd /d "%PROJECT_DIR%"

set "URL=http://127.0.0.1:8765"

echo ============================================================
echo   CFDT Territoires
echo ============================================================
echo.
echo Repertoire : %CD%
echo URL        : %URL%
echo.
echo Demarrage du serveur...
echo.

start "CFDT Territoires - Serveur" cmd /k "cd /d ""%PROJECT_DIR%"" && uv run python -m pipeline serve"

echo Attente du serveur...

:WAIT
curl --silent --fail "%URL%" >nul 2>&1

if errorlevel 1 (
    timeout /t 1 /nobreak >nul
    goto WAIT
)

echo Serveur disponible.
echo Ouverture du navigateur...

start "" "%URL%"

endlocal
exit