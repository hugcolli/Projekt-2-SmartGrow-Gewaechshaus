@echo off
title SmartGrow - Automatischen Abgleich abschalten
schtasks /delete /tn "SmartGrow-AutoSync" /f
echo.
echo Der automatische Abgleich ist abgeschaltet. Sync.bat geht weiterhin von Hand.
echo.
pause
