@echo off
title SmartGrow - Automatischen Abgleich abschalten
schtasks /delete /tn "SmartGrow-AutoSync" /f
rmdir /s /q "%LOCALAPPDATA%\SmartGrowSync" 2>nul
echo.
echo Der automatische Abgleich ist abgeschaltet. Sync.bat geht weiterhin von Hand.
echo.
pause
