@echo off
chcp 65001 >NUL

title Arrêt CFDT Territoires

echo ============================================================
echo   CFDT Territoires
echo ============================================================
echo.
echo Arret du serveur...
echo.

taskkill /FI "WINDOWTITLE eq CFDT Territoires - Serveur" /T /F >nul 2>&1

if errorlevel 1 (
    echo Aucun serveur CFDT Territoires en cours d'execution.
) else (
    echo Serveur CFDT Territoires arrete.
)

echo.
timeout /t 2 /nobreak >nul
exit