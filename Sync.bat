@echo off
setlocal
title SmartGrow - Abgleich mit GitHub
cd /d "%~dp0"
set REPO=https://github.com/hugcolli/Projekt-2-SmartGrow-Gewaechshaus.git

echo ==============================================
echo   SmartGrow: Ordner mit GitHub abgleichen
echo ==============================================
echo.

where git >nul 2>&1
if errorlevel 1 (
  echo FEHLER: git wurde auf diesem PC nicht gefunden.
  goto :fehler
)

rem --- Einmalig: Ordner mit GitHub verbinden ---
if not exist ".git" (
  echo Erster Start: Ordner wird mit GitHub verbunden ...
  git init -b main || goto :fehler
  git remote add origin %REPO% || goto :fehler
  git fetch origin || goto :fehler
  git checkout -f -B main origin/main || goto :fehler
  git branch --set-upstream-to=origin/main main
  echo.
)

rem --- Name und E-Mail fuer die Eintraege (nur falls noch nicht gesetzt) ---
git config user.name >nul 2>&1 || git config user.name "Hugo Collienne"
git config user.email >nul 2>&1 || git config user.email "hugcolli@users.noreply.github.com"

rem --- Projektmappen aus dem Hauptordner in den Ordner Projektmappe verschieben ---
if not exist "Projektmappe" mkdir "Projektmappe"
for %%F in (ProjektmappeV*.docx) do (
  echo Verschiebe %%F nach Projektmappe\
  move /Y "%%F" "Projektmappe\" >nul
)

echo [1/3] Eigene Aenderungen speichern ...
git add -A
git diff --cached --quiet
if errorlevel 1 git commit -m "Sync vom PC %COMPUTERNAME% %DATE% %TIME%"

echo [2/3] Neues von GitHub holen ...
git pull --rebase origin main
if errorlevel 1 (
  echo.
  echo KONFLIKT: Dieselbe Datei wurde hier und auf GitHub geaendert.
  git rebase --abort
  goto :fehler
)

echo [3/3] Eigene Aenderungen auf GitHub hochladen ...
git push origin main || goto :fehler

echo.
echo FERTIG: Der Ordner und GitHub sind jetzt gleich.
echo.
pause
exit /b 0

:fehler
echo.
echo Der Abgleich wurde abgebrochen. Es wurde nichts geloescht.
echo Schicke Claude einen Screenshot von diesem Fenster.
echo.
pause
exit /b 1
