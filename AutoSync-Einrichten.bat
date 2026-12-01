@echo off
setlocal
cd /d "%~dp0"
title SmartGrow - Automatischen Abgleich einrichten
echo ==============================================
echo   Automatischer Abgleich mit GitHub einrichten
echo ==============================================
echo.
if not exist ".git" (
  echo FEHLER: Bitte zuerst einmal Sync.bat starten.
  goto :fehler
)
if not exist "%LOCALAPPDATA%\SmartGrowSync" mkdir "%LOCALAPPDATA%\SmartGrowSync"
copy /Y "%~dp0SyncAutoHidden.vbs" "%LOCALAPPDATA%\SmartGrowSync\SyncAutoHidden.vbs" >nul
if errorlevel 1 goto :fehler
schtasks /create /tn "SmartGrow-AutoSync" /tr "wscript.exe \"%LOCALAPPDATA%\SmartGrowSync\SyncAutoHidden.vbs\"" /sc minute /mo 5 /f
if errorlevel 1 goto :fehler
schtasks /run /tn "SmartGrow-AutoSync" >nul 2>&1
echo.
echo FERTIG: Alle 5 Minuten wird jetzt automatisch abgeglichen.
echo Der Stick darf auch mal fehlen. Dann wartet der Abgleich still.
echo Das Ergebnis des letzten Abgleichs steht in SyncLog.txt.
echo Abschalten: AutoSync-Entfernen.bat
echo.
pause
exit /b 0
:fehler
echo.
echo Die geplante Aufgabe konnte nicht angelegt werden.
echo Schicke Claude einen Screenshot von diesem Fenster.
echo.
pause
exit /b 1
