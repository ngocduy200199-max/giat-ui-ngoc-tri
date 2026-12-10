@echo off
chcp 65001 >nul
title Day ma nguon v8.0.1 len GitHub (giat-ui-ngoc-tri)
cd /d "%~dp0"
where git >nul 2>nul
if errorlevel 1 (
  echo [THONG BAO] May tinh chua cai Git. Dang mo trang tai file truc tiep len GitHub...
  start "" "https://github.com/ngocduy200199-max/giat-ui-ngoc-tri/upload/main"
  pause
  exit /b 0
)
echo Dang day Web & App v8.0.1 len https://github.com/ngocduy200199-max/giat-ui-ngoc-tri ...
git init
git branch -M main
git remote remove origin 2>nul
git remote add origin https://github.com/ngocduy200199-max/giat-ui-ngoc-tri.git
git add index.html manifest.json sw.js .nojekyll _headers vercel.json icons/
git commit -m "Deploy Tiem Giat Ui Ngoc Tri PWA v8.0.1"
git push -u origin main --force
echo.
echo [HOAN TAT] Web & App cua ban se tu cap nhat sau ~30 giay tai:
echo https://giat-ui-ngoc-tri.pages.dev/
pause
