@echo off
setlocal
cd /d "%~dp0"
set GIT_TERMINAL_PROMPT=0
set LOG=SyncLog.txt
echo %DATE% %TIME% Start > "%LOG%"

where git >nul 2>&1
if errorlevel 1 goto :nogit
if not exist ".git" goto :noinit
if exist ".git\index.lock" goto :busy

rem --- EPLAN vom USB-Stick in den Ordner EPLAN kopieren (nur neuere Dateien, nichts wird geloescht) ---
set STICK=
if exist "Stick.txt" set /p STICK=<Stick.txt
if not defined STICK goto :nostick
if "%STICK:~-1%"=="\" set STICK=%STICK:~0,-1%
if not exist "%STICK%" goto :nostick
echo EPLAN-Stick gefunden: %STICK% >> "%LOG%"
robocopy "%STICK%" "EPLAN" /E /XO /MAX:52428800 /R:1 /W:1 /NFL /NDL /NJH /NJS /XF *.lck "~$*" >> "%LOG%" 2>&1
:nostick

rem --- Projektmappen aus dem Hauptordner in den Ordner Projektmappe verschieben ---
if not exist "Projektmappe" mkdir "Projektmappe"
for %%F in (ProjektmappeV*.docx) do move /Y "%%F" "Projektmappe\" >nul

git config user.name >nul 2>&1 || git config user.name "Hugo Collienne"
git config user.email >nul 2>&1 || git config user.email "hugcolli@users.noreply.github.com"

git add -A >> "%LOG%" 2>&1
git diff --cached --quiet
if errorlevel 1 git commit -q -m "Auto-Sync %COMPUTERNAME% %DATE% %TIME%" >> "%LOG%" 2>&1

git pull --rebase origin main >> "%LOG%" 2>&1
if errorlevel 1 goto :konflikt

git push origin main >> "%LOG%" 2>&1
if errorlevel 1 goto :pushfehler

echo %DATE% %TIME% OK: Ordner und GitHub sind gleich >> "%LOG%"
exit /b 0

:nogit
echo FEHLER: git wurde nicht gefunden >> "%LOG%"
exit /b 1
:noinit
echo FEHLER: Bitte zuerst einmal Sync.bat starten >> "%LOG%"
exit /b 1
:busy
echo Uebersprungen: git ist gerade beschaeftigt >> "%LOG%"
exit /b 0
:konflikt
git rebase --abort >> "%LOG%" 2>&1
echo KONFLIKT: Dieselbe Datei wurde hier und auf GitHub geaendert. Bitte Sync.bat starten und Claude fragen. >> "%LOG%"
exit /b 2
:pushfehler
echo FEHLER beim Hochladen. Pruefe Internet und GitHub-Anmeldung, starte Sync.bat von Hand. >> "%LOG%"
exit /b 3
