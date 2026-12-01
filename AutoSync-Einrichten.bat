@echo off
setlocal
cd /d "%~dp0"
title SmartGrow - Automatischen Abgleich einrichten
echo ==============================================
echo   Automatischer Abgleich mit GitHub einrichten
echo ==============================================
echo.
echo Wo liegt dein EPLAN-Projekt auf dem USB-Stick?
echo Beispiel: F:\EPLAN
echo Leer lassen und Enter druecken = ohne USB-Stick.
echo.
set STICK=
set /p STICK=Pfad zum EPLAN-Ordner auf dem Stick: 
if not defined STICK if exist Stick.txt del Stick.txt
if defined STICK >Stick.txt echo %STICK%
echo.
schtasks /create /tn "SmartGrow-AutoSync" /tr "wscript.exe \"%~dp0SyncAutoHidden.vbs\"" /sc minute /mo 5 /f
if errorlevel 1 goto :fehler
schtasks /run /tn "SmartGrow-AutoSync" >nul 2>&1
echo.
echo FERTIG: Alle 5 Minuten wird jetzt automatisch abgeglichen.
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
