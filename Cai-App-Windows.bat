@echo off
chcp 65001 >nul
title Cai dat App Tiem Giat Ui Ngoc Tri tren Windows
echo ============================================================
echo   CAI DAT APP TIEM GIAT UI NGOC TRI TREN WINDOWS
echo   (Mo cua so App doc lap, dong bo iPhone / iPad / Web)
echo ============================================================
echo.
set /p APP_URL=Dan link web moi cua ban (VD: https://giat-ui-ngoc-tri.pages.dev): 
if "%APP_URL%"=="" (
  echo Ban chua nhap link web! Vui long chay lai va dan link web.
  pause
  exit /b 1
)

set "BROWSER="
if exist "%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe" set "BROWSER=%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe"
if exist "%ProgramFiles%\Microsoft\Edge\Application\msedge.exe" set "BROWSER=%ProgramFiles%\Microsoft\Edge\Application\msedge.exe"
if "%BROWSER%"=="" if exist "%ProgramFiles%\Google\Chrome\Application\chrome.exe" set "BROWSER=%ProgramFiles%\Google\Chrome\Application\chrome.exe"
if "%BROWSER%"=="" if exist "%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe" set "BROWSER=%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe"

if "%BROWSER%"=="" (
  echo Khong tim thay Microsoft Edge hoac Google Chrome. Dang mo bang trinh duyet mac dinh...
  start "" "%APP_URL%"
  pause
  exit /b 0
)

set "ICON_PATH=%~dp0icons\favicon.ico"
set "DESKTOP=%USERPROFILE%\Desktop"
set "SHORTCUT=%DESKTOP%\Giat Ui Ngoc Tri.lnk"

powershell -NoProfile -Command "$ws = New-Object -ComObject WScript.Shell; $s = $ws.CreateShortcut('%SHORTCUT%'); $s.TargetPath = '%BROWSER%'; $s.Arguments = '--app=%APP_URL%'; $s.WorkingDirectory = '%~dp0'; if (Test-Path '%ICON_PATH%') { $s.IconLocation = '%ICON_PATH%' }; $s.Save()"

echo.
echo [THANH CONG] Da tao bieu tuong "Giat Ui Ngoc Tri" ngoai Desktop!
echo Dang mo ung dung...
start "" "%BROWSER%" --app=%APP_URL%
pause
