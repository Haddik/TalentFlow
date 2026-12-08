@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo TalentFlow: запуск для установки PWA через localhost.
where py >nul 2>&1
if %ERRORLEVEL% EQU 0 (
  start "TalentFlow - local web server" cmd /k py -3 -m http.server 8000
) else (
  start "TalentFlow - local web server" cmd /k python -m http.server 8000
)
timeout /t 2 /nobreak >nul
start "" "http://localhost:8000/index.html"
echo Если браузер не открылся, перейдите на http://localhost:8000/index.html
pause
